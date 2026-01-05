import 'package:contact_bloc_go_router/models/contact.dart';
import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  final Contact contact;

  const ContactCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.male),
        title: Text(contact.name),
        subtitle: Text(contact.phone),
      ),
    );
  }
}
