import AVFoundation
import AudioToolbox
import CryptoKit
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate, AVSpeechSynthesizerDelegate, AVAudioPlayerDelegate {
  private let synthesizer = AVSpeechSynthesizer()
  private var ttsPlayer: AVAudioPlayer?
  private var sfxPlayer: AVAudioPlayer?
  private var speakGeneration: Int = 0
  private var pendingSpeakResult: FlutterResult?
  private var pendingSpeakGen: Int = -1

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    synthesizer.delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    synthesizer.delegate = self

    let messenger = engineBridge.applicationRegistrar.messenger()
    let channel = FlutterMethodChannel(name: "vocab_bank/tts", binaryMessenger: messenger)

    channel.setMethodCallHandler { [weak self] (call, result) in
      guard let self = self else {
        result(nil)
        return
      }
      let args = call.arguments as? [String: Any]
      switch call.method {
      case "speak":
        let word = (args?["word"] as? String) ?? ""
        let awaitCompletion = (args?["awaitCompletion"] as? Bool) ?? false
        self.speakNatural(text: word, awaitCompletion: awaitCompletion, result: result)
      case "stop":
        self.stopAllSpeechAndAudio()
        result(true)
      case "playCelebration":
        let phrase = (args?["phrase"] as? String) ?? "Yay! Congratulations!"
        AudioServicesPlaySystemSound(1025)
        self.speakNatural(text: phrase, awaitCompletion: false, result: result)
      case "playEffect":
        let effect = (args?["effect"] as? String) ?? ""
        self.playSoundEffect(effect: effect, path: "")
        result(true)
      case "playSound":
        let effect = (args?["effect"] as? String) ?? ""
        let path = (args?["path"] as? String) ?? ""
        self.playSoundEffect(effect: effect, path: path)
        result(true)
      case "vibrate":
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        result(true)
      case "openBrowserUrl":
        let rawUrl = ((args?["url"] as? String) ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        if let url = URL(string: rawUrl) {
          DispatchQueue.main.async {
            UIApplication.shared.open(url, options: [:]) { success in
              result(success)
            }
          }
        } else {
          result(false)
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  override func applicationWillResignActive(_ application: UIApplication) {
    stopAllSpeechAndAudio()
    super.applicationWillResignActive(application)
  }

  private func finishPendingSpeakResult(_ completedNormally: Bool) {
    if let res = pendingSpeakResult {
      pendingSpeakResult = nil
      pendingSpeakGen = -1
      res(completedNormally)
    }
  }

  private func stopAllSpeechAndAudio() {
    speakGeneration += 1
    if synthesizer.isSpeaking {
      synthesizer.stopSpeaking(at: .immediate)
    }
    if let player = ttsPlayer {
      player.stop()
      player.delegate = nil
      ttsPlayer = nil
    }
    finishPendingSpeakResult(false)
  }

  private func sha256Short(_ text: String) -> String {
    let digest = SHA256.hash(data: Data(text.utf8))
    return digest.prefix(8).map { String(format: "%02x", $0) }.joined()
  }

  private func splitIntoTtsChunks(_ text: String) -> [String] {
    let cleaned = text.trimmingCharacters(in: .whitespacesAndNewlines)
    if cleaned.isEmpty { return [] }
    if cleaned.count <= 150 { return [cleaned] }
    var chunks: [String] = []
    var current = ""
    for word in cleaned.split(whereSeparator: { $0.isWhitespace }) {
      let piece = String(word)
      if current.isEmpty {
        current = piece
      } else if current.count + 1 + piece.count <= 150 {
        current += " " + piece
      } else {
        chunks.append(current)
        current = piece
      }
    }
    if !current.isEmpty {
      chunks.append(current)
    }
    return chunks
  }

  private func selectBestNaturalEnglishVoice() -> AVSpeechSynthesisVoice? {
    let blockedNames: Set<String> = [
      "albert", "bad news", "bahh", "bells", "boing", "bubbles", "cellos",
      "eddy", "flo", "good news", "grandma", "grandpa", "jester", "junior",
      "kathy", "organ", "ralph", "reed", "rocko", "sandy", "shelley",
      "superstar", "trinoids", "whisper", "wobble", "zarvox", "fred"
    ]
    let preferredNames: [String] = [
      "ava", "zoe", "samantha", "nicky", "evan", "allison", "tom", "alex",
      "aaron", "daniel", "serena", "karen", "moira", "tessa"
    ]

    let naturalVoices = AVSpeechSynthesisVoice.speechVoices().filter { voice in
      let lang = voice.language.lowercased()
      guard lang == "en-us" || lang == "en-gb" || lang == "en-au" else {
        return false
      }
      let lowerName = voice.name.lowercased()
      let lowerId = voice.identifier.lowercased()
      if lowerId.contains("eloquence") || lowerId.contains("novelty") {
        return false
      }
      for blocked in blockedNames {
        if lowerName.contains(blocked) || lowerId.contains(".\(blocked)") {
          return false
        }
      }
      return true
    }

    func scoreVoice(_ voice: AVSpeechSynthesisVoice) -> Int {
      var score = 0
      if #available(iOS 16.0, *) {
        if voice.quality == .premium {
          score += 300
        } else if voice.quality == .enhanced {
          score += 200
        } else {
          score += 50
        }
      } else {
        score += (voice.quality == .enhanced ? 200 : 50)
      }
      if voice.language.lowercased() == "en-gb" {
        score += 60
      } else if voice.language.lowercased() == "en-us" {
        score += 55
      }
      let lowerName = voice.name.lowercased()
      if let idx = preferredNames.firstIndex(where: { lowerName.contains($0) }) {
        score += (40 - idx * 2)
      }
      return score
    }

    if let best = naturalVoices.max(by: { scoreVoice($0) < scoreVoice($1) }) {
      return best
    }
    return AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
      ?? AVSpeechSynthesisVoice(language: "en-US")
  }

  private func speakNatural(text: String, awaitCompletion: Bool, result: @escaping FlutterResult) {
    let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
    if trimmed.isEmpty {
      result(true)
      return
    }

    stopAllSpeechAndAudio()
    let myGen = speakGeneration

    if awaitCompletion {
      pendingSpeakResult = result
      pendingSpeakGen = myGen
    } else {
      result(true)
    }

    do {
      try AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
      try AVAudioSession.sharedInstance().setActive(true)
    } catch {}

    let chunks = splitIntoTtsChunks(trimmed)
    playNeuralChunks(chunks: chunks, index: 0, generation: myGen)
  }

  private func playNeuralChunks(chunks: [String], index: Int, generation: Int) {
    if generation != speakGeneration {
      return
    }
    if index >= chunks.count {
      if pendingSpeakGen == generation {
        finishPendingSpeakResult(true)
      }
      return
    }

    let chunk = chunks[index]
    let cacheDir = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
      .appendingPathComponent("vocab_tts_gb", isDirectory: true)
    try? FileManager.default.createDirectory(at: cacheDir, withIntermediateDirectories: true)
    let cachedFile = cacheDir.appendingPathComponent("gb_\(sha256Short(chunk)).mp3")

    if FileManager.default.fileExists(atPath: cachedFile.path),
       let attrs = try? FileManager.default.attributesOfItem(atPath: cachedFile.path),
       let size = attrs[.size] as? Int, size >= 200 {
      playCachedMp3(url: cachedFile, chunks: chunks, index: index, generation: generation)
      return
    }

    // Fetch natural British English neural TTS MP3 when online, with clean offline fallback
    var comps = URLComponents(string: "https://translate.google.com/translate_tts")
    comps?.queryItems = [
      URLQueryItem(name: "ie", value: "UTF-8"),
      URLQueryItem(name: "client", value: "tw-ob"),
      URLQueryItem(name: "tl", value: "en-GB"),
      URLQueryItem(name: "q", value: chunk)
    ]

    guard let url = comps?.url else {
      speakOfflineFallback(text: chunks[index...].joined(separator: " "), generation: generation)
      return
    }

    var request = URLRequest(url: url, timeoutInterval: 3.5)
    request.setValue(
      "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148",
      forHTTPHeaderField: "User-Agent"
    )

    URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
      DispatchQueue.main.async {
        guard let self = self, generation == self.speakGeneration else { return }
        if error == nil,
           let http = response as? HTTPURLResponse, http.statusCode == 200,
           let audioData = data, audioData.count >= 200 {
          try? audioData.write(to: cachedFile, options: .atomic)
          self.playCachedMp3(url: cachedFile, chunks: chunks, index: index, generation: generation)
        } else {
          self.speakOfflineFallback(text: chunks[index...].joined(separator: " "), generation: generation)
        }
      }
    }.resume()
  }

  private var queuedChunks: [String] = []
  private var queuedIndex: Int = 0
  private var queuedGen: Int = -1

  private func playCachedMp3(url: URL, chunks: [String], index: Int, generation: Int) {
    guard generation == speakGeneration else { return }
    do {
      let player = try AVAudioPlayer(contentsOf: url)
      player.delegate = self
      queuedChunks = chunks
      queuedIndex = index
      queuedGen = generation
      ttsPlayer = player
      player.prepareToPlay()
      if !player.play() {
        speakOfflineFallback(text: chunks[index...].joined(separator: " "), generation: generation)
      }
    } catch {
      try? FileManager.default.removeItem(at: url)
      speakOfflineFallback(text: chunks[index...].joined(separator: " "), generation: generation)
    }
  }

  private func speakOfflineFallback(text: String, generation: Int) {
    guard generation == speakGeneration else { return }
    let utterance = AVSpeechUtterance(string: text)
    utterance.voice = selectBestNaturalEnglishVoice()
    utterance.rate = 0.47
    utterance.pitchMultiplier = 1.0
    utterance.volume = 1.0
    synthesizer.speak(utterance)
  }

  func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
    guard player === ttsPlayer else { return }
    ttsPlayer = nil
    let gen = queuedGen
    let nextIndex = queuedIndex + 1
    let chunks = queuedChunks
    if gen == speakGeneration {
      playNeuralChunks(chunks: chunks, index: nextIndex, generation: gen)
    }
  }

  func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
    if pendingSpeakGen == speakGeneration {
      finishPendingSpeakResult(true)
    }
  }

  func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
    if pendingSpeakGen == speakGeneration {
      finishPendingSpeakResult(false)
    }
  }

  private func playSoundEffect(effect: String, path: String) {
    do {
      try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
      try AVAudioSession.sharedInstance().setActive(true)
    } catch {}

    if !path.isEmpty, FileManager.default.fileExists(atPath: path) {
      do {
        let url = URL(fileURLWithPath: path)
        sfxPlayer = try AVAudioPlayer(contentsOf: url)
        sfxPlayer?.prepareToPlay()
        sfxPlayer?.play()
      } catch {
        AudioServicesPlaySystemSound(effect == "wrong" || effect == "warning" ? 1053 : 1057)
      }
    } else {
      AudioServicesPlaySystemSound(effect == "wrong" || effect == "warning" ? 1053 : 1057)
    }

    if effect == "wrong" || effect == "warning" {
      let notif = UINotificationFeedbackGenerator()
      notif.notificationOccurred(effect == "warning" ? .warning : .error)
    }
  }
}
