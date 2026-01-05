
abstract class ContactEvent {}

class AddContactEvent extends ContactEvent{
  final String name;
  final String phone;
  final String description;
  AddContactEvent({required this.name, required this.phone, required this.description});
}
class DeleteContactEvent extends ContactEvent{
  final String id;
  DeleteContactEvent({required this.id});
}
class SearchContactEvent extends ContactEvent{
  final String query;
  SearchContactEvent(this.query);
}