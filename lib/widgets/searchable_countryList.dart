import 'package:country_list_app/bloc/country_state.dart';
import 'package:country_list_app/bloc/county_bloc.dart';
import 'package:country_list_app/widgets/countryList_Item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/country_event.dart';
import '../models/country.dart';

class SearchableCountrylist extends StatelessWidget {
  const SearchableCountrylist({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: BlocBuilder<CountryBloc,CountryState>(builder: (context,state){
          if(state is CountryLoading){
            return const Center(child: CircularProgressIndicator(),);
          }else if(state is CountrySuccess){
            return _buildCountryList(state.Countries,context);
          }else if(state is CountryError){
            return _buildErrorWidget(state.message,context);
          }else{
            return const Center(child: Text("NO Countries loaded!"),);
          }
        }))
      ],
    );
  }
  Widget _buildCountryList (List<Country> countries, BuildContext context){

    return RefreshIndicator(
      onRefresh: ()async{
        context.read<CountryBloc>().add(const FetchCountries());
      },
      child: ListView.builder(
          itemCount: countries.length,
          itemBuilder: (context,index){
            final country= countries[index];
            return CountryListItem(country: country, countries: [],);
          }),
    );


  }
  Widget _buildErrorWidget(String message, BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
          const SizedBox(height: 16),
          Text(
            'Error loading countries',
            style: TextStyle(fontSize: 18, color: Colors.red[600]),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<CountryBloc>().add(const FetchCountries());
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }



}







