import 'package:flutter/material.dart';
import '../../../../comments/presentation/widgets/widgets.dart';

class FullScreenUnityWidget extends StatefulWidget {
  @override
  _FullScreenUnityWidgetState createState() => _FullScreenUnityWidgetState();
}

class _FullScreenUnityWidgetState extends State<FullScreenUnityWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        title: Text(
          'introventa',
          style: TextStyle(fontSize: 18),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 20),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: PageView(
        children: [
          // Primera página: Contenedor placeholder y texto
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Container(
                      width: 385,
                      height: 820,
                      color: Colors.grey[300], // Color de placeholder
                      child: Center(
                        child: Text(
                          'Contenido Principal',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: 385,
                  child: Text(
                    'Lorem ipsum dolor sit amet consectetur adipisicing elit. Illum quisquam deserunt earum facere dignissimos deleniti eaque distinctio expedita, consectetur similique perferendis mollitia illo quam odit et adipisci in! Corrupti, similique!',
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
          // Segunda página: Tabla de posiciones
          positionsTable(),
          ComentariosWidget(),
        ],
      ),
    );
  }
}

class positionsTable extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.emoji_events,
                color: Colors.white,
                size: 48,
              ),
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.greenAccent,
                    child: Text(
                      '--',
                      style: TextStyle(color: Colors.black, fontSize: 24),
                    ),
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '--  --  --',
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                      Text(
                        '--  TIEMPO  PUNTOS',
                        style: TextStyle(color: Colors.black, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Container(
              width: MediaQuery.of(context).size.width * 0.8,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Los 10 primeros',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}