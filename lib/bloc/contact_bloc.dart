import 'package:contact_bloc_go_router/bloc/contact_event.dart';
import 'package:contact_bloc_go_router/bloc/contact_state.dart';
import 'package:contact_bloc_go_router/models/contact.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  ContactBloc() : super(ContactState.initial()) {
    on<AddContactEvent>((event, emit) {
      final newContact = Contact(
          id: DateTime.now().toString(),
          name: event.name,
          phone: event.phone,
          description: event.description);
      final newContactList = [...state.contacts, newContact];
      emit(state.copyWith(contacts: newContactList));
    });
    on<DeleteContactEvent>((event, emit) {
      final newContactList =
          state.contacts.where((contact) => contact.id != event.id).toList();
      emit(state.copyWith(contacts: newContactList));
    });
    on<SearchContactEvent>((event, emit) {
      final query = event.query;
      final searchList = state.contacts
          .where((contact) =>
              contact.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
      emit(state.copyWith(searchResult: searchList, query: query));
    });
  }
}
