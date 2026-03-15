import 'package:custom_bottom_navbar/nav_clipper.dart';
import 'package:flutter/material.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  final List<Widget> _pages = [
    Center(child: Text("Home", style: TextStyle(fontSize: 40))),
    Center(child: Text("Pagina de Contato", style: TextStyle(fontSize: 40))),
    Center(child: Text("Configuração", style: TextStyle(fontSize: 40))),
    Center(child: Text("Perfil do Usuário", style: TextStyle(fontSize: 40))),
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: _pages),
      backgroundColor: Colors.grey.shade300,
      bottomNavigationBar: Stack(
        alignment: Alignment.center,
        children: [
          ClipPath(
            clipper: NavClipper(),
            child: Container(
              width: double.infinity,
              height: 100,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.only(top: 25, left: 15, right: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 0;
                        });
                      },
                      child: Icon(
                        Icons.home,
                        size: 35,
                        color: selectedIndex == 0
                            ? Colors.blue
                            : Colors.grey.shade700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 1;
                        });
                      },
                      child: Icon(
                        Icons.contact_page,
                        size: 35,
                        color: selectedIndex == 1
                            ? Colors.blue
                            : Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(width: 30),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 2;
                        });
                      },
                      child: Icon(
                        Icons.settings,
                        size: 35,
                        color: selectedIndex == 2
                            ? Colors.blue
                            : Colors.grey.shade700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 3;
                        });
                      },
                      child: Icon(
                        Icons.person,
                        size: 35,
                        color: selectedIndex == 3
                            ? Colors.blue
                            : Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: 30,
            child: Container(
              width: 120,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(100),
                  bottomRight: Radius.circular(100),
                ),
                color: Colors.grey.shade300,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Transform.translate(
        offset: Offset(0, 20),
        child: SizedBox(
          width: 74,
          height: 74,
          child: FloatingActionButton(
            backgroundColor: Colors.blue,
            elevation: 7,
            shape: CircleBorder(),
            onPressed: () {},
            child: Icon(Icons.add, size: 40, color: Colors.white),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
