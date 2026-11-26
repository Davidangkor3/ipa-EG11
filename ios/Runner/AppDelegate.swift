import AVFoundation
import AudioToolbox
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let synthesizer = AVSpeechSynthesizer()
  private var sfxPlayer: AVAudioPlayer?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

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
        self.speakNatural(text: word)
        result(true)
      case "playCelebration":
        let phrase = (args?["phrase"] as? String) ?? "Yay! Congratulations!"
        AudioServicesPlaySystemSound(1025)
        self.speakNatural(text: phrase)
        result(true)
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
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private func speakNatural(text: String) {
    let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
    if trimmed.isEmpty { return }

    do {
      try AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
      try AVAudioSession.sharedInstance().setActive(true)
    } catch {}

    if synthesizer.isSpeaking {
      synthesizer.stopSpeaking(at: .immediate)
    }

    let utterance = AVSpeechUtterance(string: trimmed)
    let voices = AVSpeechSynthesisVoice.speechVoices().filter { $0.language.hasPrefix("en") }
    if let bestVoice = voices.sorted(by: { $0.quality.rawValue > $1.quality.rawValue }).first {
      utterance.voice = bestVoice
    } else {
      utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
    }
    utterance.rate = 0.49
    utterance.pitchMultiplier = 1.04
    synthesizer.speak(utterance)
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
