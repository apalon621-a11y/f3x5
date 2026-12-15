import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lessons3month/model/note_model.dart';
import 'package:lessons3month/view/main/cubit/note_state.dart';
import 'package:lessons3month/viewmodel/repo/note_repository.dart';

class NoteCubit extends Cubit<NoteState> {
  final NoteRepository _noteRepo;
  StreamSubscription<List<NoteModelData>>? _subscription;

  NoteCubit(this._noteRepo) : super(NoteInitial());

  void loadNotes() {
    emit(NoteLoading());
    _subscription?.cancel();
    _subscription = _noteRepo.watchAllData().listen(
      (notes) => emit(NoteLoaded(notes)),
      onError: (error) => emit(NoteError(error.toString())),
    );
  }

  Future<void> addNote(String title, String desc) async {
    try {
      await _noteRepo.addNote(title, desc);
    } catch (e) {
      emit(NoteError(e.toString()));
      rethrow;
    }
  }

  Future<void> updateNote(NoteModelData note) async {
    try {
      await _noteRepo.updateNote(note);
    } catch (e) {
      emit(NoteError(e.toString()));
      rethrow;
    }
  }

  Future<void> deleteNote(NoteModelData note) async {
    try {
      await _noteRepo.deleteNote(note);
    } catch (e) {
      emit(NoteError(e.toString()));
      rethrow;
    }
  }

  String? getPrefsData() {
    try {
      final prefsData = _noteRepo.getPrefsData();
      return prefsData;
    } catch (e) {
      emit(NoteError(e.toString()));
      return null;
    }
  }

  Future<void> savePrefsData(String data) async {
    try {
      await _noteRepo.savePrefsData(data);
    } catch (e) {
      emit(NoteError(e.toString()));
      rethrow;
    }
  }
}
