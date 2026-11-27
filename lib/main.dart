import 'package:flutter/material.dart';
import 'package:mercadita_4b/estilo.dart';
import 'package:mercadita_4b/modelo/categoria.dart';
import 'package:mercadita_4b/vista/appbar.dart';
import 'package:mercadita_4b/vista/view_acerca_de.dart';
import 'package:mercadita_4b/vista/view_categoria.dart';
import 'package:mercadita_4b/vista/view_login.dart';
import 'package:mercadita_4b/modelo/sesion.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'La Mercadita',
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(title: 'La Mercadita'),
        '/acerca': (context) => const ViewAcercaDe(),
        '/login': (context) => const ViewLogin(),
      },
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
  // Lista predeterminada de categorías para invitados
  List<Categoria> categoriasGuest = Categoria.all();

  // Parte 2: Categorías que se muestran al iniciar sesión
  List<Categoria> get _categoriasActuales {
    if (Sesion.logueado) {
      return [
        Categoria(id: 1, nombre: "Medicina", color: 0xFFF2AE2E, descripcion: "Medicina tradicional"),
        Categoria(id: 2, nombre: "Artesanias", color: 0xFFF2AE2E, descripcion: "Artesanias hechas a mano"),
        Categoria(id: 3, nombre: "Textiles", color: 0xFFF2AE2E, descripcion: "Bordados"),
      ];
    } else {
      return categoriasGuest;
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Categoria> listaCategorias = _categoriasActuales;

    return DefaultTabController(
      key: ValueKey(Sesion.logueado), // Fuerza el rediseño del TabController al cambiar la sesión
      length: listaCategorias.length,
      child: Scaffold(
        backgroundColor: Estilo.colorMarronRojizo,
        appBar: appbar(context, widget.title),
        drawer: _drawer(),
        body: _tabview(listaCategorias),
        bottomNavigationBar: _tabs(listaCategorias),
      ),
    );
  }

  TabBarView _tabview(List<Categoria> lista) {
    List<Widget> views = List.empty(growable: true);
    for (Categoria c in lista) {
      views.add(ViewCategoria(c: c));
    }

    return TabBarView(children: views);
  }

  TabBar _tabs(List<Categoria> lista) {
    List<Tab> tabs = List.empty(growable: true);
    for (Categoria c in lista) {
      tabs.add(
        Tab(
          child: Text(
            c.nombre,
            style: TextStyle(
              color: Color(c.color),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }
    bool esLogueado = Sesion.logueado;
    return TabBar(
      isScrollable: !esLogueado,
      tabAlignment: esLogueado ? TabAlignment.fill : TabAlignment.start,
      indicatorColor: Estilo.colorAmarilloMostaza,
      indicatorSize: TabBarIndicatorSize.label,
      indicatorPadding: const EdgeInsets.symmetric(horizontal: 4.0),
      dividerColor: Colors.transparent,
      tabs: tabs,
    );
  }

  Drawer _drawer() {
    return Drawer(
      backgroundColor: Estilo.colorBlancoSuave,
      child: Column(
        children: [
          _drawerHeader(),
          _opcionAcercaDe(),
          _opcionSesion(),
        ],
      ),
    );
  }

  DrawerHeader _drawerHeader() {
    return DrawerHeader(
      child: ListTile(
        leading: SizedBox(
          width: 40,
          height: 40,
          child: Image.asset(
            'assets/icon.png',
            fit: BoxFit.contain,
          ),
        ),
        title: Text("La Mercadita", style: Estilo.textoNormal),
      ),
    );
  }

  Widget _opcionAcercaDe() {
    return ListTile(
      leading: const Icon(Icons.info),
      title: const Text('Acerca de'),
      onTap: () {
        Navigator.pushNamed(context, '/acerca');
      },
    );
  }

  Widget _opcionSesion() {
    return ListTile(
      leading: Icon(Sesion.logueado ? Icons.logout : Icons.person),
      title: Text(Sesion.logueado ? 'Cerrar sesión' : 'Iniciar sesión'),
      onTap: () async {
        if (Sesion.logueado) {
          setState(() {
            Sesion.cambiarEstado(false);
          });
          Navigator.pop(context);
        } else {
          Navigator.pop(context);
          await Navigator.pushNamed(context, '/login');
          setState(() {}); // Actualiza las 3 pestañas al regresar del login
        }
      },
    );
  }
}