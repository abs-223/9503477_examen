import 'package:flutter/material.dart';
import 'package:_9503477_examen_flutter/etudiant.dart';

class Traitements extends StatefulWidget {
  const Traitements({super.key});

  @override
  State<Traitements> createState() => _TraitementsState();
}

class _TraitementsState extends State<Traitements> {
  var somme = 0;
  

List <Etudiant> etudiant= [ 
  Etudiant("9500004", "Oumar", "Damba", "3ii", "15"),
  Etudiant("9500003", "Amadou", "Sidibé", "3ii", "19.5"),
  Etudiant("9500005", "Bakary", "Kamaté", "3ii", "19"),
  Etudiant("95000011", "Jean", "Touré", "3ii", "17"),
  Etudiant("9500006", "Aicha", "Tounkara", "3ii", "13"),
  Etudiant("9500001", "Hamidou", "Diarra", "3ii", "12"),
  Etudiant("9500002", "Lamine", "Coulibaly", "3ii", "16"),
  Etudiant("95000012", "Rokia", "Sidibé", "3ii", "15.5"),
  Etudiant("9500007", "Karim", "Traoré", "3ii", "19"),
  Etudiant("9500008", "Adama", "Keïta", "3ii", "10"),
  Etudiant("9500009", "Mohamed", "Coulibaly", "3ii", "13"),
  Etudiant("95000015", "Roger", "Samaté", "3ii", "12"),
  Etudiant("95000013", "Aissata", "Togola", "3ii", "19"),
  Etudiant("95000014", "Fatou", "Diarra", "3ii", "15"),
  Etudiant("95000010", "Issa", "DeLaFontaine", "3ii", "14"),
  ];
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(



    );
  }
}