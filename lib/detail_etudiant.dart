import 'package:_9503477_examen_flutter/etudiant.dart';
import 'package:flutter/material.dart';
import 'package:_9503477_examen_flutter/login.dart';

class DetailEtudiant extends StatelessWidget {
  const DetailEtudiant({super.key, required this.etudiant});
  final Etudiant etudiant; 


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
    home:Scaffold(
      appBar: AppBar(

      actions: [
          
          InkWell(
            onTap: () {
          ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text('Available soon !!!!!')));
            
            },
            child: Icon(Icons.edit),
          
          
          ),
          SizedBox(width: 20),

          InkWell(
            onTap: () {
            Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
            builder: (context) => Login(),
    ),
  );
            },
            child: Icon(Icons.logout),
          
          
          ),
        ],
        centerTitle: true,
        title: Text(etudiant.name+etudiant.lastname),

        ),
        

body:Center(
        child: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          
          Text("Vous êtes dans la classe suivante : ${etudiant.classe}",
          style: TextStyle(fontSize: 15)
          ),
          Text("Vous avez la note de ${etudiant.grade}/20",
          style: TextStyle(fontSize: 15)
          ),

        ]
        
)
    ),


    )
    
    );
  }
}