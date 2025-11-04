import 'package:flutter/material.dart';
import 'package:flutter_application_14_addgoals/HiveServices.dart';
import 'package:flutter_application_14_addgoals/goal_modle.dart';
import 'package:uuid/uuid.dart';

class Goaldialog extends StatefulWidget {
  final bool isEdtingMode;
  final GoalModle? goal;
  final VoidCallback onGoalSaved;
  const Goaldialog({
    super.key,
    required this.isEdtingMode,
    this.goal,
    required this.onGoalSaved,
  });

  @override
  State<Goaldialog> createState() => _GoaldialogState();
}

class _GoaldialogState extends State<Goaldialog> {
  final Hiveservices _goalservices = Hiveservices();
  final TextEditingController _titlecontroller = TextEditingController();
  final TextEditingController _descriptioncontroller = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  bool isloading = false;
  @override
  void initState() {
    super.initState();
    if (widget.isEdtingMode && widget.goal != null) {
      _titlecontroller.text = widget.goal!.title;
      _descriptioncontroller.text = widget.goal!.description;
    }
  }
  @override

  void dispose() {
    _titlecontroller.dispose();
    _descriptioncontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _globalKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDialogHeader(),
                const SizedBox(height: 16),
                _buildFormFields(), //

                const SizedBox(height: 20),
                _buildActionButtons(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDialogHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color:
            widget.isEdtingMode
                ? const Color.fromARGB(255, 198, 213, 216)
                : const Color(0xFFE8EAF6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 114, 181, 212),
                  Color.fromARGB(255, 23, 100, 136),

                  Color.fromARGB(255, 63, 99, 116),

                  Color.fromARGB(255, 8, 41, 92),
                ],
              ),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Icon(
              widget.isEdtingMode ? Icons.edit : Icons.add_task,
              color:
                  widget.isEdtingMode
                      ? const Color.fromARGB(255, 255, 255, 255)
                      : const Color.fromARGB(255, 255, 255, 255),
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.isEdtingMode ? 'Edit Goals ' : 'Add New Goal',
                style: TextStyle(
                  color:
                      widget.isEdtingMode
                          ? const Color.fromARGB(255, 19, 51, 99)
                          : const Color.fromARGB(255, 50, 67, 94),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                widget.isEdtingMode
                    ? 'Update your goal details'
                    : 'What do you want to achieve?',
                style: const TextStyle(color: Color(0xFF757575), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        TextFormField(
          controller: _titlecontroller,
          maxLines: 1,
          decoration: InputDecoration(
            labelText: 'Goal Title',
            labelStyle: TextStyle(color: Colors.blueAccent),
            hintText: 'Enter Your Goal Title',
            hintStyle: TextStyle(
              color: Color.fromARGB(255, 115, 141, 175),
              fontSize: 14,
            ),
            prefixIcon: Icon(
              Icons.title,
              color: Color.fromARGB(255, 10, 53, 78),
              size: 20,
            ),
            filled: true,
            fillColor: Color(0xFFF5F5F5),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Color(0xFFE0E0E0), width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(
                color: Color.fromARGB(255, 119, 157, 187),
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a goal title';
            }
            return null;
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _descriptioncontroller,
          maxLines: 2,
          decoration: const InputDecoration(
            labelText: 'Description',
            labelStyle: TextStyle(color: Colors.blueAccent),
            hintText: 'Describe your goal in detail',
            hintStyle: TextStyle(
              color: Color.fromARGB(255, 115, 141, 175),
              fontSize: 14,
            ),
            prefixIcon: Icon(
              Icons.description,
              color: Color.fromARGB(255, 10, 53, 78),
              size: 20,
            ),
            filled: true,
            fillColor: Color(0xFFF5F5F5),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Color(0xFFE0E0E0), width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Color(0xFF5E35B1), width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a description';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    if (widget.isEdtingMode) {
      return Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isloading ? null : _updateGoals,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 40, 94, 145),
                foregroundColor: Colors.white,
                elevation: 2,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon:
                  isloading
                      ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                      : const Icon(Icons.save, size: 20),
              label: const Text(
                'Update Goal',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Cancel and Delete Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed:
                      isloading ? null : () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 64, 86, 119),
                    foregroundColor: const Color(0xFF616161),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Color.fromARGB(255, 239, 242, 248),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: isloading ? null : deleteGoal,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 64, 86, 119),
                    foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                    elevation: 2,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text(
                    'Delete',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    } else {
      // Add Mode Buttons
      return Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: isloading ? null : () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF616161),
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: isloading ? null : _addgoals,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5E35B1),
                foregroundColor: Colors.white,
                elevation: 2,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon:
                  isloading
                      ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                      : const Icon(Icons.add, size: 18),
              label: const Text(
                'Add Goal',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
          ),
        ],
      );
    }
  }

  Future<void> _addgoals() async {
    if (_globalKey.currentState!.validate()) {
      setState(() => isloading = true);

      try {
        final newgoal = GoalModle(
          id: const Uuid().v4(),
          title: _titlecontroller.text.trim(),
          description: _descriptioncontroller.text.trim(),
          createdAT: DateTime.now(),
        );
        await _goalservices.creategoal(newgoal);
        if (mounted) {
          Navigator.of(context).pop();
          widget.onGoalSaved();
          _showSuccessSnackBar('Goal added successfully!');
        }
      } catch (e) {
        if (mounted) {
          setState(() => isloading = false);
          _showErrorSnackBar('Failed to add goal: $e');
        }
      }
    }
  }

  Future<void> _updateGoals() async {
    if (_globalKey.currentState!.validate() && widget.goal != null) {
      setState(() => isloading = true);

      try {
        final updatedGoal = GoalModle(
          id: widget.goal!.id,
          title: _titlecontroller.text.trim(),
          description: _descriptioncontroller.text.trim(),
          createdAT: widget.goal!.createdAT,
        );

        await _goalservices.upgateGoals(updatedGoal);

        if (mounted) {
          Navigator.of(context).pop();
          widget.onGoalSaved();
          _showSuccessSnackBar('Goal updated successfully!');
        }
      } catch (e) {
        if (mounted) {
          setState(() => isloading = false);
          _showErrorSnackBar('Failed to update goal: $e');
        }
      }
    }
  }

  Future<void> deleteGoal() async {
    // Show confirmation dialog
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 177, 188, 197),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(6),
              child: const Text(
                'Delete Goal',
                style: TextStyle(color: Colors.white),
              ),
            ),
            content: const Text(
              'Are you sure you want to delete this goal? This action cannot be undone.',
              style: TextStyle(color: Color.fromARGB(255, 122, 169, 175)),
            ),
            actions: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 122, 169, 175),
                ),
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE91E63),
                ),
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );

    if (confirm == true && widget.goal != null) {
      setState(() => isloading = true);

      try {
        await _goalservices.deleteGoal(widget.goal!.id);

        if (mounted) {
          Navigator.of(context).pop();
          widget.onGoalSaved();
          _showSuccessSnackBar('Goal deleted successfully!');
        }
      } catch (e) {
        if (mounted) {
          setState(() => isloading = false);
          _showErrorSnackBar('Failed to delete goal: $e');
        }
      }
    }
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
