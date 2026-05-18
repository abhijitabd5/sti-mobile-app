import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/student.dart';
import '../../data/repositories/student_repository_impl.dart';

part 'student_list_provider.g.dart';

class StudentListState {
  final List<Student> students;
  final bool isLoading;
  final String? errorMessage;
  final String searchQuery;
  final DateTime? fromDate;
  final DateTime? toDate;
  final int limit;
  final int offset;

  const StudentListState({
    required this.students,
    this.isLoading = false,
    this.errorMessage,
    this.searchQuery = '',
    this.fromDate,
    this.toDate,
    this.limit = 25,
    this.offset = 0,
  });

  StudentListState copyWith({
    List<Student>? students,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    String? searchQuery,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    int? offset,
  }) {
    return StudentListState(
      students: students ?? this.students,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      searchQuery: searchQuery ?? this.searchQuery,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
    );
  }
}

@riverpod
class StudentListNotifier extends _$StudentListNotifier {
  @override
  StudentListState build() {
    // Initial fetch
    Future.microtask(() => fetchStudents());
    
    return const StudentListState(students: []);
  }

  Future<void> fetchStudents({bool refresh = false}) async {
    if (state.isLoading && !refresh) return;

    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      offset: refresh ? 0 : state.offset,
    );

    try {
      final repository = ref.read(studentRepositoryProvider);
      final students = await repository.getStudents(
        query: state.searchQuery,
        fromDate: state.fromDate,
        toDate: state.toDate,
        limit: state.limit,
        offset: state.offset,
      );

      state = state.copyWith(
        students: refresh ? students : [...state.students, ...students],
        isLoading: false,
        offset: state.offset + students.length,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  void updateSearch(String query) {
    state = state.copyWith(searchQuery: query);
    fetchStudents(refresh: true);
  }

  void updateDateRange(DateTime? from, DateTime? to) {
    state = state.copyWith(fromDate: from, toDate: to);
    fetchStudents(refresh: true);
  }

  void clearFilters() {
    state = state.copyWith(
      searchQuery: '',
      fromDate: null,
      toDate: null,
    );
    fetchStudents(refresh: true);
  }

  Future<void> toggleLogin(int id, bool allow) async {
    try {
      await ref.read(studentRepositoryProvider).toggleStudentLogin(id, allow);
      
      // Update local state
      final updatedStudents = state.students.map((s) {
        if (s.id == id) return s.copyWith(allowLogin: allow);
        return s;
      }).toList();
      
      state = state.copyWith(students: updatedStudents);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to update login status');
    }
  }

  Future<void> deleteStudent(int id) async {
    try {
      await ref.read(studentRepositoryProvider).deleteStudent(id);
      
      // Update local state
      final updatedStudents = state.students.where((s) => s.id != id).toList();
      state = state.copyWith(students: updatedStudents);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to delete student');
    }
  }
}
