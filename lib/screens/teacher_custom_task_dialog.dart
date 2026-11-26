import 'package:flutter/material.dart';
import '../models/vocab_models.dart';
import '../widgets/liquid_glass_ui.dart';
import 'early_exit_penalty_guard.dart';

/// Dialog allowing teachers to manually add or edit a custom task for any lesson/unit.
class TeacherCustomTaskEditorDialog extends StatefulWidget {
  final String unitId;
  final CustomLessonTask? initialTask;
  final ValueChanged<CustomLessonTask> onSave;
  final VoidCallback? onDelete;

  const TeacherCustomTaskEditorDialog({
    super.key,
    required this.unitId,
    this.initialTask,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<TeacherCustomTaskEditorDialog> createState() =>
      _TeacherCustomTaskEditorDialogState();
}

class _TeacherCustomTaskEditorDialogState
    extends State<TeacherCustomTaskEditorDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _pointsCtrl;
  late final TextEditingController _instructionsCtrl;
  late final TextEditingController _characterNameCtrl;
  late final TextEditingController _passageTextCtrl;

  late String _taskType;
  late List<TestQuestionItem> _questions;

  @override
  void initState() {
    super.initState();
    final task = widget.initialTask;
    _titleCtrl = TextEditingController(
      text: task?.title ?? 'Lesson ${widget.unitId}: Practice Task',
    );
    _descCtrl = TextEditingController(
      text: task?.description ?? 'Complete this custom lesson activity.',
    );
    _pointsCtrl = TextEditingController(
      text: (task?.maxPoints ?? 20).toString(),
    );
    _instructionsCtrl = TextEditingController(
      text: task?.instructions ?? 'Read the task carefully and answer each question.',
    );
    _characterNameCtrl = TextEditingController(
      text: task?.characterName ?? 'Narrator',
    );
    _passageTextCtrl = TextEditingController(
      text: task?.passageText ?? '',
    );
    _taskType = task?.taskType ?? 'quiz';
    _questions = task != null
        ? List<TestQuestionItem>.from(task.questions)
        : [
            TestQuestionItem(
              id: 'q1_${DateTime.now().millisecondsSinceEpoch}',
              prompt: 'What is the correct answer for this lesson task?',
              options: ['Option A', 'Option B', 'Option C', 'Option D'],
              correctAnswer: 'Option A',
              explanation: 'Option A is correct according to the lesson.',
            ),
          ];
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _pointsCtrl.dispose();
    _instructionsCtrl.dispose();
    _characterNameCtrl.dispose();
    _passageTextCtrl.dispose();
    super.dispose();
  }

  void _addQuestion() {
    setState(() {
      final idx = _questions.length + 1;
      _questions.add(
        TestQuestionItem(
          id: 'q${idx}_${DateTime.now().millisecondsSinceEpoch}',
          prompt: 'Question $idx',
          options: ['Option A', 'Option B', 'Option C', 'Option D'],
          correctAnswer: 'Option A',
          explanation: '',
        ),
      );
    });
  }

  void _removeQuestion(int index) {
    if (_questions.length <= 1) return;
    setState(() {
      _questions.removeAt(index);
    });
  }

  void _save() {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) return;
    final maxPts = int.tryParse(_pointsCtrl.text.trim()) ?? 20;

    final task = CustomLessonTask(
      id: widget.initialTask?.id ??
          'task_${widget.unitId}_${DateTime.now().millisecondsSinceEpoch}',
      unitId: widget.unitId,
      title: title,
      description: _descCtrl.text.trim(),
      taskType: _taskType,
      questions: _taskType == 'quiz' ? _questions : [],
      passageText: _taskType == 'reading' ? _passageTextCtrl.text.trim() : '',
      characterName:
          _taskType == 'reading' ? _characterNameCtrl.text.trim() : '',
      maxPoints: maxPts > 0 ? maxPts : 20,
      instructions: _instructionsCtrl.text.trim(),
      createdAt: widget.initialTask?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );

    widget.onSave(task);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialTask != null;
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      actionsPadding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF4F46E5).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.add_task_rounded,
              color: Color(0xFF4F46E5),
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isEditing
                      ? 'Edit Lesson ${widget.unitId} Task'
                      : 'Add New Task to Lesson ${widget.unitId}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Teacher can manually add quiz, reading, or assignment tasks to this lesson.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: 640,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1. Task Type Selector
              const Text(
                'Task Type',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
              ),
              const SizedBox(height: 6),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'quiz',
                    icon: Icon(Icons.quiz_rounded, size: 18),
                    label: Text('Quiz'),
                  ),
                  ButtonSegment(
                    value: 'reading',
                    icon: Icon(Icons.record_voice_over_rounded, size: 18),
                    label: Text('Reading'),
                  ),
                  ButtonSegment(
                    value: 'assignment',
                    icon: Icon(Icons.assignment_rounded, size: 18),
                    label: Text('Assignment'),
                  ),
                ],
                selected: {_taskType},
                onSelectionChanged: (val) {
                  setState(() {
                    _taskType = val.first;
                  });
                },
              ),
              const SizedBox(height: 14),

              // 2. Title & Max Points
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: TextField(
                      key: const Key('custom_task_title_field'),
                      controller: _titleCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Task Title',
                        hintText: 'e.g. Vocabulary & Grammar Quiz',
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 1,
                    child: TextField(
                      key: const Key('custom_task_points_field'),
                      controller: _pointsCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Max Points',
                        hintText: '20',
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 3. Description
              TextField(
                key: const Key('custom_task_desc_field'),
                controller: _descCtrl,
                decoration: const InputDecoration(
                  labelText: 'Short Description',
                  hintText: 'Instructions summary for students',
                  isDense: true,
                ),
              ),
              const SizedBox(height: 12),

              // 4. Type Specific Content
              if (_taskType == 'quiz') ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quiz Questions (${_questions.length})',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    TextButton.icon(
                      key: const Key('add_task_question_btn'),
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add Question'),
                      onPressed: _addQuestion,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                for (int i = 0; i < _questions.length; i++)
                  _buildQuestionEditor(i),
              ] else if (_taskType == 'reading') ...[
                TextField(
                  controller: _characterNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Speaker / Character Name',
                    hintText: 'e.g. Kosal, Lynn, or Narrator',
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passageTextCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Reading Passage Text',
                    hintText: 'Enter passage for the student to read aloud...',
                  ),
                ),
              ] else ...[
                TextField(
                  controller: _instructionsCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Assignment Instructions',
                    hintText: 'Enter detailed assignment instructions or questions...',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        if (isEditing && widget.onDelete != null)
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            icon: const Icon(Icons.delete_outline, size: 18),
            label: const Text('Delete Task'),
            onPressed: () {
              widget.onDelete?.call();
              Navigator.of(context).pop();
            },
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          key: const Key('save_custom_task_btn'),
          icon: const Icon(Icons.save_rounded, size: 18),
          label: Text(isEditing ? 'Save Changes' : 'Add Task'),
          onPressed: _save,
        ),
      ],
    );
  }

  Widget _buildQuestionEditor(int index) {
    final q = _questions[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Question ${index + 1}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              if (_questions.length > 1)
                IconButton(
                  icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                  onPressed: () => _removeQuestion(index),
                ),
            ],
          ),
          const SizedBox(height: 6),
          TextFormField(
            initialValue: q.prompt,
            decoration: const InputDecoration(
              labelText: 'Prompt / Question',
              isDense: true,
            ),
            onChanged: (val) => q.prompt = val,
          ),
          const SizedBox(height: 8),
          const Text(
            'Options (select the radio of the correct answer):',
            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          for (int optIdx = 0; optIdx < q.options.length; optIdx++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Radio<String>(
                    value: q.options[optIdx],
                    groupValue: q.correctAnswer,
                    onChanged: (val) {
                      setState(() {
                        q.correctAnswer = val ?? '';
                      });
                    },
                  ),
                  Expanded(
                    child: TextFormField(
                      initialValue: q.options[optIdx],
                      decoration: InputDecoration(
                        labelText: 'Option ${String.fromCharCode(65 + optIdx)}',
                        isDense: true,
                      ),
                      onChanged: (val) {
                        final wasCorrect = q.correctAnswer == q.options[optIdx];
                        q.options[optIdx] = val;
                        if (wasCorrect) q.correctAnswer = val;
                      },
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 4),
          TextFormField(
            initialValue: q.explanation,
            decoration: const InputDecoration(
              labelText: 'Explanation (shown after answering)',
              isDense: true,
            ),
            onChanged: (val) => q.explanation = val,
          ),
        ],
      ),
    );
  }
}

/// Interactive screen where a student (or teacher previewing) completes a [CustomLessonTask].
class CustomTaskRunnerScreen extends StatefulWidget {
  final CustomLessonTask task;
  final String studentName;
  final Color backgroundColor;
  final bool hasPriorAttempt;
  final Function(int score, int maxScore) onCompleted;
  final VoidCallback? onAbandonedWithPenalty;

  const CustomTaskRunnerScreen({
    super.key,
    required this.task,
    required this.studentName,
    required this.backgroundColor,
    this.hasPriorAttempt = false,
    required this.onCompleted,
    this.onAbandonedWithPenalty,
  });

  @override
  State<CustomTaskRunnerScreen> createState() => _CustomTaskRunnerScreenState();
}

class _CustomTaskRunnerScreenState extends State<CustomTaskRunnerScreen> {
  final EarlyExitCompletionController _exitController =
      EarlyExitCompletionController();

  final Map<int, String> _selectedAnswers = {};
  bool _submitted = false;
  int _score = 0;
  final TextEditingController _studentNotesCtrl = TextEditingController();

  @override
  void dispose() {
    _studentNotesCtrl.dispose();
    _exitController.dispose();
    super.dispose();
  }

  void _submitTask() {
    if (_submitted) return;
    _exitController.markCompleted();

    int earned = widget.task.maxPoints;
    if (widget.task.taskType == 'quiz') {
      final total = widget.task.questions.length;
      if (total > 0) {
        int correct = 0;
        for (int i = 0; i < total; i++) {
          final q = widget.task.questions[i];
          if (_selectedAnswers[i] == q.correctAnswer) {
            correct++;
          }
        }
        earned = ((correct / total) * widget.task.maxPoints).round();
      }
    }

    setState(() {
      _submitted = true;
      _score = earned;
    });

    widget.onCompleted(earned, widget.task.maxPoints);
  }

  @override
  Widget build(BuildContext context) {
    // If the student has already played this task/game before, no early exit penalty!
    final hasPenalty = !widget.hasPriorAttempt && widget.onAbandonedWithPenalty != null;

    return EarlyExitPenaltyGuard(
      controller: _exitController,
      disposeController: false,
      dialogTitle: 'Leave Task?',
      dialogMessage: hasPenalty
          ? 'If you leave "${widget.task.title}" before finishing, you will lose 5 points and 2 stars.\n\nDo you want to leave anyway?'
          : 'Are you sure you want to leave "${widget.task.title}"?',
      onAbandonedWithPenalty: hasPenalty ? widget.onAbandonedWithPenalty : null,
      child: Scaffold(
        backgroundColor: widget.backgroundColor,
        appBar: AppBar(
          title: Text(widget.task.title),
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LiquidGlassContainer(
                    padding: const EdgeInsets.all(16),
                    borderRadius: 20,
                    blurSigma: 20,
                    opacity: 0.5,
                    tintColor: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF4F46E5)
                                    .withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                widget.task.taskType == 'quiz'
                                    ? Icons.quiz_rounded
                                    : widget.task.taskType == 'reading'
                                        ? Icons.record_voice_over_rounded
                                        : Icons.assignment_rounded,
                                color: const Color(0xFF4F46E5),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.task.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 17,
                                    ),
                                  ),
                                  if (widget.task.description.isNotEmpty) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      widget.task.description,
                                      style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '⭐ ${widget.task.maxPoints} pts',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  color: Colors.amber.shade900,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  if (widget.task.taskType == 'quiz')
                    _buildQuizBody()
                  else if (widget.task.taskType == 'reading')
                    _buildReadingBody()
                  else
                    _buildAssignmentBody(),

                  const SizedBox(height: 20),
                  if (!_submitted)
                    FilledButton.icon(
                      key: const Key('submit_custom_task_btn'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: const Color(0xFF4F46E5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.check_circle_rounded),
                      label: const Text(
                        'Complete & Submit Task',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      onPressed: _submitTask,
                    )
                  else
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        border: Border.all(color: Colors.green.shade300),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.emoji_events_rounded,
                            color: Colors.green,
                            size: 40,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Task Completed! Score: $_score / ${widget.task.maxPoints} pts',
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Back to Lesson'),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuizBody() {
    return Column(
      children: [
        for (int i = 0; i < widget.task.questions.length; i++) ...[
          _buildQuizQuestionCard(i, widget.task.questions[i]),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildQuizQuestionCard(int index, TestQuestionItem q) {
    final selected = _selectedAnswers[index];
    final isAnswered = selected != null;
    final isCorrect = selected == q.correctAnswer;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: const Color(0xFF4F46E5),
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    q.prompt,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final opt in q.options) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: _submitted
                      ? null
                      : () {
                          setState(() {
                            _selectedAnswers[index] = opt;
                          });
                        },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selected == opt
                            ? const Color(0xFF4F46E5)
                            : Colors.grey.shade300,
                        width: selected == opt ? 2 : 1,
                      ),
                      color: selected == opt
                          ? const Color(0xFF4F46E5).withValues(alpha: 0.08)
                          : Colors.white,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          selected == opt
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          color: selected == opt
                              ? const Color(0xFF4F46E5)
                              : Colors.grey,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            opt,
                            style: TextStyle(
                              fontWeight: selected == opt
                                  ? FontWeight.w700
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            if (_submitted && q.explanation.isNotEmpty) ...[
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isCorrect ? Colors.green.shade50 : Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(
                      isCorrect ? Icons.check_circle : Icons.info_outline,
                      color: isCorrect ? Colors.green : Colors.amber.shade900,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        q.explanation,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isCorrect
                              ? Colors.green.shade900
                              : Colors.amber.shade900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildReadingBody() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.menu_book_rounded,
                  color: Color(0xFF4F46E5),
                ),
                const SizedBox(width: 8),
                Text(
                  widget.task.characterName.isNotEmpty
                      ? 'Reading: ${widget.task.characterName}'
                      : 'Reading Passage',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            Text(
              widget.task.passageText,
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.mic_none_rounded, color: Color(0xFF3B82F6)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Read this passage aloud clearly to practice fluency and pronunciation.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF1E3A8A),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssignmentBody() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Instructions:',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            ),
            const SizedBox(height: 8),
            Text(
              widget.task.instructions.isNotEmpty
                  ? widget.task.instructions
                  : 'Complete this lesson assignment and submit your work.',
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _studentNotesCtrl,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Student Notes / Work (Optional)',
                hintText: 'Type your response, thoughts, or answers here...',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
