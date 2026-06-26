import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../services/dio_client.dart';
import '../../data/datasources/student_remote_datasource.dart';
import '../../data/repositories/student_repository_impl.dart';
import '../../domain/repositories/student_repository.dart';

part 'student_providers.g.dart';

@riverpod
StudentRemoteDataSource studentRemoteDataSource(
  StudentRemoteDataSourceRef ref,
) {
  return StudentRemoteDataSourceImpl(DioClient.instance);
}

@riverpod
StudentRepository studentRepository(StudentRepositoryRef ref) {
  final remoteDataSource = ref.watch(studentRemoteDataSourceProvider);
  return StudentRepositoryImpl(remoteDataSource);
}
