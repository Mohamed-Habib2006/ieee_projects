import 'package:flutter/material.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Profile Card Challenge"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body:Center(
        child: Container(
          width: 260,
          height: 360,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(
                color: Colors.black12,
                blurRadius: 20,
                offset: Offset(0, 5)
            ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    width: 25,
                    height: 15,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),
              Text("Flutter Developer",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              SizedBox(height: 5),
              Text("Writing Code & Building Apps",
                style: TextStyle(fontSize: 14, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 55),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _IconCircle(icon: Icons.facebook, color: Colors.blue),
                  _IconCircle(icon: Icons.call, color: Colors.green),
                  _IconCircle(icon: Icons.email, color: Colors.red),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _IconCircle extends StatelessWidget {
    final IconData icon;
    final Color color;
    const _IconCircle({
    required this.icon,
    required this.color,
    });
    @override
    Widget build(BuildContext context) {
    return CircleAvatar(
    radius: 20,
    backgroundColor: color.withOpacity(0.15),
    child: Icon(icon, color: color),
      );
  }
}
