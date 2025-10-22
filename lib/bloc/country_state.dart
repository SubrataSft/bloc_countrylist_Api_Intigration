import 'package:country_list_app/models/country.dart';
import 'package:equatable/equatable.dart';

abstract class CountryState extends Equatable{
  const CountryState();
  @override
  List<Object?> get props => [];
}

class CountryInitial extends CountryState{}
class CountryLoading extends CountryState{}
class CountrySuccess extends CountryState{

  final List<Country> Countries;
  CountrySuccess(this.Countries);

  @override
  List<Object?> get props => [Countries];

}
class CountryError extends CountryState{

  final String message;
  const CountryError(this.message);

  @override

  List<Object?> get props => [message];
}