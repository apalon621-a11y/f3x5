import 'package:auto_route/auto_route.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/view/main/cubit/note_cubit.dart';

@RoutePage()
class DetailPage extends StatefulWidget {
  const new({super.key, this.note});

  final NoteModelData? note;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleContr = TextEditingController();
  final TextEditingController _descContr = TextEditingController();

  @override
  void initState() {
    super.initState();
    _titleContr.text = widget.note?.title ?? '';
    _descContr.text = widget.note?.description ?? '';
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final title = _titleContr.text.trim();
    final description = _descContr.text.trim();
    final cubit = context.read<NoteCubit>();

    try {
      if (widget.note == null) {
        await cubit.addNote(title, description);
      } else {
        await cubit.updateNote(
          widget.note!.copyWith(title: title, description: Value(description)),
        );
      }
      await cubit.savePrefsData(title);
      if (mounted) context.router.maybePop();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Не удалось сохранить заметку: $error')),
        );
      }
    }
  }

  @override
  void dispose() {
    _titleContr.dispose();
    _descContr.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.note == null
              ? 'Добавление новой заметки'
              : 'Редактирование заметки',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleContr,
                decoration: const InputDecoration(labelText: 'Название'),
                maxLength: 100,
                validator: (value) {
                  final title = value?.trim() ?? '';
                  if (title.length < 10) {
                    return 'Название должно содержать не менее 10 символов';
                  }
                  if (title.length > 100) {
                    return 'Название не должно превышать 100 символов';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descContr,
                decoration: const InputDecoration(labelText: 'Описание'),
                minLines: 3,
                maxLines: 6,
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _save, child: const Text('Сохранить')),
            ],
          ),
        ),
      ),
    );
  }
}
