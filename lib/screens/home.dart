import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/colors.dart';
import '../model/todo.dart';
import '../widgets/todo_item.dart';
import 'menu_page.dart';
import 'calendar_page.dart';
import 'profile_page.dart';

class Home extends StatefulWidget {
  final String username;

  const Home({super.key, required this.username});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  late Box<ToDo> todoBox;
  List<ToDo> _foundToDo = [];

  final TextEditingController _todoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    todoBox = Hive.box<ToDo>('todoBox');
    _foundToDo = todoBox.values.toList();
  }

  @override
  void dispose() {
    _todoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tdBGColor,
      appBar: AppBar(
        backgroundColor: tdBGColor,
        elevation: 0,
        title: Text(
          _getTitle(),
          style: const TextStyle(
            color: tdBlack,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _buildBody(),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton(
              onPressed: _showAddTodoDialog,
              backgroundColor: tdBlue,
              child: const Icon(Icons.add, size: 30),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: tdBlue,
        unselectedItemColor: tdGrey,
        showUnselectedLabels: true,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Tugas'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month), label: 'Kalender'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  // =================== APP BAR TITLE ===================
  String _getTitle() {
    switch (_selectedIndex) {
      case 0:
        return 'Menu';
      case 1:
        return 'Daftar Tugas';
      case 2:
        return 'Kalender';
      case 3:
        return 'Profil';
      default:
        return 'ToDo App';
    }
  }

  // =================== BODY SWITCH ===================
  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return MenuPage();
      case 1:
        return _buildToDoPage();
      case 2:
        return const CalendarPage();
      case 3:
        return ProfilePage(username: widget.username);
      default:
        return const SizedBox();
    }
  }

  // =================== TODO PAGE ===================
  Widget _buildToDoPage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          searchBox(),
          const SizedBox(height: 20),
          const Text(
            'Daftar ToDo',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: todoBox.listenable(),
              builder: (context, Box<ToDo> box, _) {
                final todos = _foundToDo.isNotEmpty
                    ? _foundToDo
                    : box.values.toList();

                if (todos.isEmpty) {
                  return const Center(child: Text('Belum ada ToDo'));
                }

                return ListView(
                  children: todos.reversed.map((todo) {
                    return ToDoItem(
                      todo: todo,
                      onToDoChanged: _handleToDoChange,
                      onDeleteItem: _deleteToDoItem,
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // =================== ADD TODO ===================
  void _showAddTodoDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Tambah ToDo Baru'),
          content: TextField(
            controller: _todoController,
            decoration: const InputDecoration(
              hintText: 'Tulis sesuatu...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _todoController.clear();
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                _addToDoItem(_todoController.text);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: tdBlue),
              child: const Text('Tambah'),
            ),
          ],
        );
      },
    );
  }

  // =================== CRUD ===================
  void _addToDoItem(String todoText) {
    if (todoText.isEmpty) return;

    todoBox.add(
      ToDo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        todoText: todoText,
      ),
    );

    _todoController.clear();
  }

  void _handleToDoChange(ToDo todo) {
    todo.isDone = !todo.isDone;
    todo.save();
  }

  void _deleteToDoItem(String id) {
    final key = todoBox.keys.firstWhere(
      (k) => todoBox.get(k)!.id == id,
    );
    todoBox.delete(key);
  }

  // =================== SEARCH ===================
  void _runFilter(String enteredKeyword) {
    final todos = todoBox.values.toList();

    setState(() {
      _foundToDo = enteredKeyword.isEmpty
          ? []
          : todos
              .where((item) => item.todoText!
                  .toLowerCase()
                  .contains(enteredKeyword.toLowerCase()))
              .toList();
    });
  }

  Widget searchBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextField(
        onChanged: _runFilter,
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search, color: tdBlack, size: 20),
          border: InputBorder.none,
          hintText: 'Cari ToDo...',
          hintStyle: TextStyle(color: tdGrey),
        ),
      ),
    );
  }
}
