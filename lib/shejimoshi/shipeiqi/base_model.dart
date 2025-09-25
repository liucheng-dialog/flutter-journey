import 'dart:convert';
import 'package:xml2json/xml2json.dart';

/// 适配器模式
/// 例子： 比如有多个查询接口，返回的格式不同，但是我们需要一个统一的格式来处理
/// 比如 一个json  一个xml （字段相同 不相同都可以 只要字段代表的意思是相同的）
/// 我们可以分别实现一个适配器类，来适配不同的格式
/// 单个子类里面去实现 查询的方法 但是返回的model 是统一的
class Contact {
  final String fullName;
  final String email;
  final bool favourite;

  const Contact({
    required this.fullName,
    required this.email,
    required this.favourite,
  });
}



class JsonContactsApi {
  static const _contactsJson = '''
  {
    "contacts": [
      {
        "fullName": "John Doe (JSON)",
        "email": "johndoe@json.com",
        "favourite": true
      },
      {
        "fullName": "Emma Doe (JSON)",
        "email": "emmadoe@json.com",
        "favourite": false
      },
      {
        "fullName": "Michael Roe (JSON)",
        "email": "michaelroe@json.com",
        "favourite": false
      }
    ]
  }
  ''';

  const JsonContactsApi();

  String getContactsJson() => _contactsJson;
}


class XmlContactsApi {
  static const _contactsXml = '''
  <?xml version="1.0"?>
  <contacts>
    <contact>
      <fullname>John Doe (XML)</fullname>
      <email>johndoe@xml.com</email>
      <favourite>false</favourite>
    </contact>
    <contact>
      <fullname>Emma Doe (XML)</fullname>
      <email>emmadoe@xml.com</email>
      <favourite>true</favourite>
    </contact>
    <contact>
      <fullname>Michael Roe (XML)</fullname>
      <email>michaelroe@xml.com</email>
      <favourite>true</favourite>
    </contact>
  </contacts>
  ''';

  const XmlContactsApi();

  String getContactsXml() => _contactsXml;
}


/// 抽象基类
abstract interface class IContactsAdapter {
  List<Contact> getContacts();
}

class JsonContactsAdapter implements IContactsAdapter{
  JsonContactsAdapter(this.api);

  final JsonContactsApi api;

  @override
  List<Contact> getContacts() {
    final result = api.getContactsJson();
    return _parseContactsJson(result);
  }

  List<Contact> _parseContactsJson(String json){
    final contactsMap = jsonDecode(json) as Map<String, dynamic>;
    print(contactsMap);
    final contactsJson = contactsMap['contacts'] as List<dynamic>;
    return contactsJson.map((e) => Contact(
      fullName: e['fullName'],
      email: e['email'],
      favourite: e['favourite'],
    )).toList();
  }
}
class XmlContactsAdapter implements IContactsAdapter{
  XmlContactsAdapter(this.api);

  final XmlContactsApi api;

  @override
  List<Contact> getContacts() {
     final result = api.getContactsXml();
     return _parseContactsXml(result);
  }

  List<Contact> _parseContactsXml(String xml){
    final xml2Json = Xml2Json();
    xml2Json.parse(xml);
    final json = xml2Json.toOpenRally();
    final contactsMap = jsonDecode(json) as Map<String, dynamic>;
    print(contactsMap);
    final result = contactsMap['contacts'];
    if(result == null){
      return [];
    }
    print(result);
    if(result['contact'] == null){
      return [];
    }
    final contactsJson = contactsMap['contacts']['contact'] as List<dynamic>;
    print(contactsJson);
    return contactsJson.map((e) => Contact(
      fullName: e['fullname'],
      email: e['email'],
      favourite: e['favourite'] == 'true' ? true : false,
    )).toList();
  }
}
