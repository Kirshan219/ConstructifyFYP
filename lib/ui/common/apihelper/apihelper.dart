// ignore_for_file: depend_on_referenced_packages, use_build_context_synchronously

import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../customwidget/snakbar_helper.dart';

// const url = 'http://192.168.0.102:3000/';
const url = 'http://10.0.2.2:3000/';
const registrationlink = "${url}register";
const loginlink = "${url}login";
const updatestatuslink = "${url}updatestatus";
const alluserslink = "${url}allusers";
const findonelink = "${url}findone";

// services
const registerservicelink = "${url}registerservice";
const getservicelink = "${url}getservice";
const updatedgrapherlink = "${url}updatedservice";
const deleteservicelink = "${url}deleteservice";
const getoneservicelink = "${url}getoneservice";
const getserviceslink = "${url}getservices";
const changeservicestatuslink = "${url}changeservicestatus";

// chat
const registerchatlink = "${url}registerchat";
const allchatbyidlink = "${url}allchatbyid";
const addchatlink = "${url}addchat";
const allchatbydidlink = "${url}allchatbydid";

class ApiHelper {
  static Future<bool> registration(
      String name,
      String number,
      String email,
      String pass,
      String cat,
      String img,
      String deviceid,
      String status,
      BuildContext context) async {
    try {
      var response = await http.post(Uri.parse(registrationlink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "name": name,
            "number": number,
            "cat": cat,
            "email": email,
            "img": img,
            "pass": pass,
            "deviceid": deviceid,
            "status": status,
          }));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      show_snackbar(context, data['message']);
      return data['status'] as bool;
    } catch (e) {
      hideprogress(context);
      return false;
    }
  }

  static Future<Map> login(
      String email, String pass, String deviceid, BuildContext context) async {
    try {
      var response = await http.post(Uri.parse(loginlink),
          headers: {"Content-Type": "application/json"},
          body:
              jsonEncode({"email": email, "pass": pass, "deviceid": deviceid}));
      var data = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      if (data['status']) {
        return data['token'];
      } else {
        show_snackbar(context, data['message']);
        return {};
      }
    } catch (e) {
      hideprogress(context);
      return {};
    }
  }

  static Future<bool> updatestatus(
      String id, String status, BuildContext context) async {
    try {
      var response = await http.post(
        Uri.parse(updatestatuslink),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"id": id, "status": status}),
      );
      var data = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      return data['status'];
    } catch (e) {
      return false;
    }
  }

  static Future<List> allusers() async {
    try {
      var response = await http.post(Uri.parse(alluserslink),
          headers: {"Content-Type": "application/json"});
      var data = jsonDecode(utf8.decode(response.bodyBytes))['data'];
      return data;
    } catch (e) {
      return [];
    }
  }

  static Future<Map> findone(String number) async {
    try {
      var response = await http.post(Uri.parse(findonelink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({"email": number}));
      var data = jsonDecode(utf8.decode(response.bodyBytes))['data'] as Map;
      return data;
    } catch (e) {
      return {};
    }
  }

  // services
  static Future<bool> registerservice(String number, String title, String des,
      String price, String type, BuildContext context) async {
    try {
      var response = await http.post(Uri.parse(registerservicelink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "number": number,
            "title": title,
            "des": des,
            "price": price,
            "status": "true",
            "type": type
          }));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      show_snackbar(context, data['message']);
      return data['status'] as bool;
    } catch (e) {
      hideprogress(context);
      return false;
    }
  }

  static Future<List> getservice() async {
    try {
      var response = await http.post(Uri.parse(getservicelink),
          headers: {"Content-Type": "application/json"});
      return jsonDecode(utf8.decode(response.bodyBytes))['data'] as List;
    } catch (e) {
      return [];
    }
  }

  static Future<List> getservices(String number) async {
    try {
      var response = await http.post(Uri.parse(getserviceslink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({'number': number}));
      return jsonDecode(utf8.decode(response.bodyBytes))['data'] as List;
    } catch (e) {
      return [];
    }
  }

  static Future<bool> updatedgrapher(String number, String title, String des,
      String price, BuildContext context) async {
    try {
      var response = await http.post(Uri.parse(updatedgrapherlink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "title": title,
            "des": des,
            "number": number,
            "price": price,
          }));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      show_snackbar(context, data['sucess']);
      return data['status'] as bool;
    } catch (e) {
      hideprogress(context);
      return false;
    }
  }

  static Future<bool> changeservicestatus(
      String id, BuildContext context) async {
    try {
      var response = await http.post(Uri.parse(changeservicestatuslink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "id": id,
            "status": "true",
          }));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      show_snackbar(context, data['sucess']);
      return data['status'] as bool;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> deleteservice(String id, BuildContext context) async {
    try {
      var response = await http.post(Uri.parse(deleteservicelink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "id": id,
          }));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      show_snackbar(context, data['sucess']);
      return data['status'] as bool;
    } catch (e) {
      hideprogress(context);
      return false;
    }
  }

  // chat
  static Future<Map> registerchat(String uid, String did) async {
    try {
      var response = await http.post(Uri.parse(registerchatlink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "uid": uid,
            "did": did,
            "c": [],
            "date": DateTime.now().toString(),
          }));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      return data;
    } catch (e) {
      return {};
    }
  }

  static Future<Map> allchatbyid(String id) async {
    try {
      var response = await http.post(Uri.parse(allchatbyidlink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({"id": id}));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      print(data['data']);
      return data['data'];
    } catch (e) {
      return {};
    }
  }

  static Future<List> allchatbydid(String did) async {
    try {
      var response = await http.post(Uri.parse(allchatbydidlink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({"did": did}));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      print(data['data']);
      return data['data'];
    } catch (e) {
      return [];
    }
  }

  static Future<bool> addchat(String id, Map dataa, String sendto) async {
    try {
      var response = await http.post(Uri.parse(addchatlink),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({"id": id, "data": dataa}));
      var data = jsonDecode(utf8.decode(response.bodyBytes));
      // Map d = await findone(sendto);
      // await FirebaseHelper.sendnotificationto(
      //     d['deviceid'], "New Message", dataa['mess']);
      return data['status'] as bool;
    } catch (e) {
      return false;
    }
  }
}
