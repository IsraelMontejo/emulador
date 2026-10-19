 import 'package:flutter/material.dart';

AppBar appBar(String){
  return AppBar(title: Text(widget.title),
        ),
        drawer: _drawer(),
        body: _tabview(),
        bottomNavigationBar: _tabs();
}