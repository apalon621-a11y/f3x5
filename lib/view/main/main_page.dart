import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/route/auto_router.dart';
import 'package:lessons3month/view/calculator/calculator_page.dart';
import 'package:lessons3month/view/main/cubit/note_cubit.dart';
import 'package:lessons3month/view/main/cubit/note_state.dart';
import 'package:lessons3month/view/main/cubit/theme_cubit.dart';

@RoutePage()
class MainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  // Функция для перехода на другую страницу
  Future<void> _openNote([NoteModelData? note]) async {
    await context.router.push<void>(DetailRoute(note: note));
  }

  Future<void> _deleteNote(NoteModelData note) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Удалить заметку?'),
        content: const Text('Это действие нельзя отменить.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );
    if (shouldDelete != true || !mounted) return;

    try {
      await context.read<NoteCubit>().deleteNote(note);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Не удалось удалить заметку: $error')),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    context.read<NoteCubit>().loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.select<ThemeCubit, bool>(
      (cubit) => cubit.state == ThemeMode.dark,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Заметки' : 'Калькулятор'),
        actions: [
          if (_selectedIndex == 1)
            IconButton(
              tooltip: 'История вычислений',
              icon: const Icon(Icons.history),
              onPressed: () {
                context.router.push<void>(const CalculationHistoryRoute());
              },
            ),
          IconButton(
            tooltip: isDarkMode
                ? 'Включить светлую тему'
                : 'Включить тёмную тему',
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () async {
              try {
                await context.read<ThemeCubit>().toggleTheme();
              } catch (error) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Не удалось сохранить тему: $error'),
                    ),
                  );
                }
              }
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [_buildNotesList(), const CalculatorPage()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.note_alt_outlined),
            activeIcon: Icon(Icons.note_alt),
            label: 'Заметки',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            activeIcon: Icon(Icons.calculate),
            label: 'Калькулятор',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: _openNote,
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildNotesList() {
    return BlocBuilder<NoteCubit, NoteState>(
      builder: (context, state) {
        if (state is NoteLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is NoteLoaded) {
          return ListView.builder(
            itemCount: state.notes.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(state.notes[index].title),
                subtitle: Text(
                  state.notes[index].description ?? 'Нет описания',
                ),
                onTap: () => _openNote(state.notes[index]),
                trailing: IconButton(
                  tooltip: 'Удалить заметку',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _deleteNote(state.notes[index]),
                ),
              );
            },
          );
        } else if (state is NoteError) {
          return Center(child: Text('Ошибка: ${state.message}'));
        } else {
          return const Center(child: Text('Нет данных'));
        }
      },
    );
  }
}
