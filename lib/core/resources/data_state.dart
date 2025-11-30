/*
abstract class DataState<T>{
  final T? data;
  final String? error;

  DataState(this.data, this.error);
}
class DataSuccess<T> extends DataState{
  DataSuccess(T? data):super(data,null);
}
class DataFailed<T> extends DataState{
  DataFailed(String? error):super(null,error);
}*/
// Generic abstract class DataState
abstract class DataState<T> {
  final T? data;
  final String? error;

  DataState(this.data, this.error);
}

// DataSuccess correctly extends DataState<T>
class DataSuccess<T> extends DataState<T> {
  DataSuccess(T? data) : super(data, null);
}

// DataFailed correctly extends DataState<T>
class DataFailed<T> extends DataState<T> {
  DataFailed(String? error) : super(null, error);
}
