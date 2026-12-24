import 'package:flutter/material.dart';

void main() {
runApp(MaterialApp(
debugShowCheckedModeBanner: false,
home: Scaffold(
appBar: AppBar(
backgroundColor: Color(0xff2196f3),
title: Text("test edit"),
),
body: Center(
child: Text("my first app"),
),
),
));
}

