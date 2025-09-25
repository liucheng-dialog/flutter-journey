import 'package:flutter/material.dart';

import 'base_model.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({Key? key}) : super(key: key);

  @override
  _ContactPageState createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final JsonLogic = JsonContactsAdapter(JsonContactsApi());
  final xmlLogic = XmlContactsAdapter(XmlContactsApi());
  List<Contact> _contacts = [];
  @override
  void initState() {
    _contacts = [...JsonLogic.getContacts(), ...xmlLogic.getContacts()];
    print(_contacts);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.red,);
  }
}
