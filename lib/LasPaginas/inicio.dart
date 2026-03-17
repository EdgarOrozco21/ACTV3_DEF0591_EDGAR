import 'package:flutter/material.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FinanTrack'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0A7E6C),
        foregroundColor: Colors.white,
      ),
      drawer: const MenuLateral(),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_balance, size: 80, color: Color(0xFF0A7E6C)),
            SizedBox(height: 20),
            Text(
              'Bienvenido a FinanTrack',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text('Tu aliado en libertad financiera'),
          ],
        ),
      ),
    );
  }
}

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50, bottom: 20, left: 16, right: 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0A7E6C), Color(0xFF1ABC9C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.insights, size: 40, color: Color(0xFF0A7E6C)),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'FinanTrack',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Av. Finanzas 123, Ciudad Juárez',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '6561234567',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  Text(
                    'contacto@finantrack.com',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          _itemMenu(context, 'Portafolio', Icons.account_balance_wallet, '/portafolio'),
          _itemMenu(context, 'Inversiones', Icons.trending_up, '/inversiones'),
          _itemMenu(context, 'Gastos', Icons.money_off, '/gastos'),
          const Divider(),
          _itemMenu(context, 'Perfil', Icons.person, '/perfil'),
        ],
      ),
    );
  }

  Widget _itemMenu(BuildContext context, String titulo, IconData icono, String ruta) {
    return ListTile(
      leading: Icon(icono, color: const Color(0xFF0A7E6C)),
      title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context); // Cierra el Drawer
        Navigator.pushNamed(context, ruta);
      },
    );
  }
}