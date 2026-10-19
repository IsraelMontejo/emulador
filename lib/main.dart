import 'package:flutter/material.dart';
import "package:emulador/modelo/categoria.dart";
import 'package:emulador/vista/view_categoria.dart';
import 'package:emulador/vista/view_categorias.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        //###############

      ),
      //home: const MyHomePage(title: 'La Mercadita'),
      initialRoute: '/',
      routes: {
        '/': (context) => MyHomePage(title: 'La Mercadita'),
        '/categorias': (context) => view_categorias(title: "Mercadita"), 
      }
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Categoria> categorias = Categoria.all();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categorias.length,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.title),
        ),
        drawer: _drawer(),
        body: _tabview(),
        bottomNavigationBar: _tabs(),
      ),
    );
  }

  TabBarView _tabview() {
    List<Widget> views = List.empty(growable: true);
    for (Categoria c in categorias) {
      views.add(ViewCategoria(c: c));
    }

    return TabBarView(children: views);
  }

  TabBar _tabs() {
    List<Tab> tabs = List.empty(growable: true);
    for (Categoria c in categorias) {
      tabs.add(
        Tab(
          child: Text(c.nombre, style: TextStyle(color: Color(c.color))),
        ),
      );
    }

    return TabBar(tabs: tabs);
  }

  Drawer _drawer(){
    /*
      el drawer es una menu que se desliza para ver mas opcciones 
      y se pone en blanco antes de agregarle mas cosas
     */
    return Drawer(
      //backgroundColor: Color(RedoTextIntent), color del fondo
      child: Column(children: [_drawerHeader(), _opcion1()],),);
  }

/*
 * para insatalar las fuentes que no sean predeterminadas se debe de 
 * descargar desde google fonts,
 *  se debe de guardar dentro de la carpeta assets y 
 * el unico archivo que importa es el archivo ttf(la fuente que se va a isntalar)
 * 
 * 
 * para ponerlo en el proyecto se debe de ir al archivo pubspec 
 * y descomentar el ejemplo de las fuentes que tiene el archivo 
 * se hace igual que el icono 
 */

  /*
    este drawerheader sirve para hacer una linea de separacion entre el cuerpo y el contenido 
   */
  DrawerHeader _drawerHeader(){
    return DrawerHeader(
      child: ListTile(
        leading: Image.asset('assets/icon.png'),
        title: Text("xd"),
      )
        );
  }

  Widget _opcion1(){
    return ListTile(leading: Icon(Icons.settings), title: Text('amateur'));
  }
}

//#####################################
//docs.flutter.dev navegar por rutas
