import 'package:contact_bloc_go_router/models/contact.dart';

class ContactState {
  final List<Contact> contacts;
  final List<Contact> searchResult;
  final   String query;

  ContactState(
      {required this.contacts,
      required this.searchResult,
      required this.query});

  factory ContactState.initial() {
    return ContactState(contacts: [], searchResult: [], query: '');
  }

  ContactState copyWith(
      {List<Contact>? contacts, List<Contact>? searchResult, String? query}) {
    return ContactState(
        contacts: contacts ?? this.contacts,
        searchResult: searchResult ?? this.searchResult,
        query: query ?? this.query);
  }
}
