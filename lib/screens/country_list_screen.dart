import 'package:country_list_app/bloc/country_event.dart';
import 'package:country_list_app/bloc/county_bloc.dart';
import 'package:country_list_app/repositories/repositories_list.dart';
import 'package:country_list_app/widgets/searchable_countryList.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryListScreen extends StatelessWidget {
  const CountryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {
        return CountryBloc(countryRepository: CountryRepository())..add(FetchCountries());
      },
      child: Scaffold(
        backgroundColor: Colors.grey[34],
        appBar: AppBar(
          title: Text("Country in the world",style: TextStyle(fontWeight: FontWeight.w400),

          ),
          centerTitle: true,
          backgroundColor: Colors.green,
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh, color: Colors.white),
              onPressed: () {
                 context.read<CountryBloc>().add(const FetchCountries());
              },
              tooltip: 'Refresh countries',
            ),
          ],
        ),
        body: Center(child: SearchableCountrylist(),),
      ),
    );
  }
}


