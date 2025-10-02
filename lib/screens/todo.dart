import 'package:flutter/material.dart';
class Todo {
  final String id;
  final String title;
  final String? description;
  final bool isCompleted;
  final DateTime createdAt;
  final String priority;
  final String category;

  Todo({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    required this.createdAt,
    this.priority = 'medium',
    this.category = 'general',
  });
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
    final List<Todo> todoList = [
    Todo(
      id: '1',
      title: 'Fix critical bugs in authentication',
      description: 'Resolve login issues and improve error handling',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Todo(
      id: '2',
      title: 'Complete Flutter UI/UX course',
      description: 'Finish modules 8-12 on advanced animations',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    Todo(
      id: '3',
      title: 'Prepare for data structures quiz',
      description: 'Review trees, graphs, and dynamic programming',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Todo(
      id: '4',
      title: 'Design new app icon',
      description: 'Create modern, minimalist icon for the todo app',
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    Todo(
      id: '5',
      title: 'Implement dark mode',
      description: 'Add theme switching functionality',
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    Todo(
      id: '6',
      title: 'Write technical documentation',
      description: 'Document API endpoints and component usage',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Todo(
      id: '7',
      title: 'Schedule dentist appointment',
      description: 'Book cleaning and checkup for next month',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    Todo(
      id: '8',
      title: 'Optimize database queries',
      description: 'Improve performance for large datasets',
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    Todo(
      id: '9',
      title: 'Plan weekend hiking trip',
      description: 'Research trails and pack camping gear',
      createdAt: DateTime.now().subtract(const Duration(hours: 10)),
    ),
    Todo(
      id: '10',
      title: 'Update portfolio website',
      description: 'Add new projects and refresh design',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),

    ),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 80),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color.fromARGB(255, 255, 255, 255),
            Colors.white,
            Colors.purple.shade50,
          ],
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20,),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 228, 228, 228),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: SingleChildScrollView( 
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      ...todoList.asMap().entries.map((entry) {
                        int index = entry.key;
                        Todo todo = entry.value;
                        return _buildTodoCard(todo, index);
                      }).toList(),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color bgColor, Color textColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: textColor.withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodoCard(Todo todo, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Tapped on: ${todo.title}')),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              width: 1.5,
              color: const Color.fromARGB(31, 0, 0, 0)
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                todo.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              if (todo.description != null) ...[
                const SizedBox(height: 8),
                Text(
                  todo.description!,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}