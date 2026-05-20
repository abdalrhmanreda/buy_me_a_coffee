import 'package:equatable/equatable.dart';

class HomeResponse extends Equatable {
  final Map<String, dynamic> data;

  const HomeResponse({required this.data});

  factory HomeResponse.fromJson(Map<String, dynamic> json) {
    return HomeResponse(data: json);
  }

  @override
  List<Object?> get props => [data];
}
