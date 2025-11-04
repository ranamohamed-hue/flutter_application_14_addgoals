import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_14_addgoals/GoalDialog.dart';
import 'package:flutter_application_14_addgoals/HiveServices.dart';
import 'package:flutter_application_14_addgoals/goal_modle.dart';

class GoalspageNew extends StatefulWidget {
  const GoalspageNew({super.key});

  @override
  State<GoalspageNew> createState() => GoalspageNewState();
}

class GoalspageNewState extends State<GoalspageNew> {
  final Hiveservices goalservices = Hiveservices();
  List<GoalModle> _goals = [];
  bool isloading = false;
  String? _errormessage;

  @override
  void initState() {
    super.initState();
    _loadgools();
  }

  Future<void> _loadgools() async {
    setState(() {
      isloading = true;
      _errormessage = null;
    });
    try {
      final goals = goalservices.getAllGoals();
      setState(() {
        _goals = goals;
        isloading = false;
      });
    } catch (e) {
      setState(() {
        _errormessage = 'Failed to load goals:$e';
        isloading = false;
      });
    }
  }

  Future<void> refresh() async {
    await _loadgools();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 60,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(50),
              bottomRight: Radius.circular(50),
            ),
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 114, 181, 212),
                Color.fromARGB(255, 23, 100, 136),

                Color.fromARGB(255, 63, 99, 116),

                Color.fromARGB(255, 8, 41, 92),
              ],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'My Goals',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Track Your Progress',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: 8),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _buildbody(),
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildbody() {
    if (isloading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF5E35B1)),
      );
    }
    if (_errormessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.red),
            const SizedBox(height: 20),
            Text(
              _errormessage!,
              style: TextStyle(color: Colors.red, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _loadgools, child: const Text('retry')),
          ],
        ),
      );
    }
    return Container(
      color: const Color(0xFFF5F5F5),
      child: _goals.isEmpty ? _buildNoGoalsView() : _buildGoalsListView(),
    );
  }

  Widget _buildNoGoalsView() {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          GoalsSummaryCarg(goalscount: _goals.length),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE1E1E1),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.flag_outlined,
                      size: 50,
                      color: Color(0xFF9E9E9E),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'No Goals Yet',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF757575),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tap the + button to add your first goal',
                    style: TextStyle(fontSize: 16, color: Color(0xFF9E9E9E)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //////////////////////////////////////////////////////////////////////
  Widget _buildGoalsListView() {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          GoalsSummaryCarg(goalscount: _goals.length),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: _goals.length,
              itemBuilder: (context, index) {
                final goal = _goals[index];
                return Padding(
                  padding: EdgeInsets.all(16),
                  child: GoalCard(
                    goal: goal,
                    onTap: () => _showEditGoalDialog(goal),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////////
  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 114, 181, 212),
            Color.fromARGB(255, 23, 100, 136),

            Color.fromARGB(255, 63, 99, 116),

            Color.fromARGB(255, 8, 41, 92),
          ],
        ),
      ),
      child: FloatingActionButton.extended(
        onPressed: isloading ? null : _showAddGoalDialog,
        backgroundColor: const Color.fromARGB(
          255,
          196,
          214,
          226,
        ).withOpacity(0),
        elevation: 12,
        icon:
            isloading
                ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                : const Icon(Icons.add, size: 24, color: Colors.white),

        label: Text(
          isloading ? 'Loading' : 'Add Goal',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  /////////////////////////////////////////////////////////////
  void _showAddGoalDialog() {
    showDialog(
      context: context,
      builder:
          (context) => Goaldialog(isEdtingMode: false, onGoalSaved: refresh),
    );
  }

  void _showEditGoalDialog(GoalModle goal) {
    showDialog(
      context: context,
      builder:
          (context) => Goaldialog(isEdtingMode: true, onGoalSaved: refresh),
    );
  }
}

////////////////////////////////////
//GOALSCARD
class GoalCard extends StatelessWidget {
  final GoalModle goal;
  final VoidCallback onTap;
  GoalCard({super.key, required this.goal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 213, 221, 224),
            Color.fromARGB(255, 107, 132, 138),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 114, 181, 212),
                      Color.fromARGB(255, 23, 100, 136),

                      Color.fromARGB(255, 63, 99, 116),

                      Color.fromARGB(255, 8, 41, 92),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.check_circle_outline,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.title,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 19, 61, 88),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      goal.description,
                      style: const TextStyle(
                        color: Color.fromARGB(255, 9, 49, 75),
                        fontSize: 15,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: Color.fromARGB(255, 194, 197, 199),
                size: 40,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//GoalsSummaryCarg
class GoalsSummaryCarg extends StatelessWidget {
  final int goalscount;
  GoalsSummaryCarg({super.key, required this.goalscount});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 70,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 228, 229, 235),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 114, 181, 212),
                  Color.fromARGB(255, 23, 100, 136),

                  Color.fromARGB(255, 63, 99, 116),

                  Color.fromARGB(255, 8, 41, 92),
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),

              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.track_changes,
              color: Colors.white,
              size: 24,
            ),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$goalscount Goals',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 8, 41, 92),
                ),
              ),
              const Text(
                'Keep pushing forward!',
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromARGB(255, 8, 41, 92),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
