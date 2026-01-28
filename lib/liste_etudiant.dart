import 'package:_9503477_examen_flutter/etudiant.dart';
import 'package:flutter/material.dart';
import 'package:_9503477_examen_flutter/detail_etudiant.dart';
import 'package:_9503477_examen_flutter/login.dart';

class ListeEtudiant extends StatefulWidget {
  const ListeEtudiant({super.key});

  @override
  State<ListeEtudiant> createState() => _ListeEtudiantState();
}

class _ListeEtudiantState extends State<ListeEtudiant> {
  final matricule = TextEditingController();
  final name = TextEditingController();
  final lastname = TextEditingController();
  final classe = TextEditingController();
  final grade = TextEditingController();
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
  
  
  var variable = true;
  @override
  Widget build(BuildContext context) {
    // debugShowCheckedModeBanner: false,
    return Scaffold(
        appBar: AppBar(
        title: Text("Liste des étudiants"),
        //Bouton pour ajouter des livres
        actions: [
          InkWell(
            onTap: () {
              variable = false;
              print("affichage formulaire $variable");
              setState(() {});
            },
            child: Icon(Icons.add),
          ),

          SizedBox(width: 20),

          // Pour se deconnecer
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
      ),
    

     body: variable
          ? showlistcontact()
          : Column(
              children: [
                TextField(
                  controller: matricule,
                  decoration: InputDecoration(
                    label: Text("Matricule"),
                    hintText: "Entrez votre matricule",
                  ),
                ),
                SizedBox(height: 10),

                TextField(
                  controller: name,
                  decoration: InputDecoration(
                    label: Text("Nom"),
                    hintText: "Entrez votre nom",
                  ),
                ),
                SizedBox(height: 10),
              
                TextField(
                  controller: lastname,
                  decoration: InputDecoration(
                    label: Text("Prénom"),
                    hintText: "Renseignez votre prénom",
                  ),
                ),
                SizedBox(height: 10),

                TextField(
                  controller: classe,
                  decoration: InputDecoration(
                    label: Text("Classe"),
                    hintText: "Renseignez votre classe",
                  ),
                ),
                SizedBox(height: 10),

                TextField(
                  controller: grade,
                  decoration: InputDecoration(
                    label: Text("Note"),
                    hintText: "Renseignez votre note",
                  ),
                ),
                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    print("Enregistrement en cours");

                    if (
                        matricule.text.isEmpty ||
                        name.text.isEmpty ||
                        lastname.text.isEmpty ||
                        classe.text.isEmpty ||
                        grade.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Veuillez renseignez tous les champs'),
                        ),
                      );
                    } else {
                      Etudiant c = Etudiant(
                        matricule.text,
                        name.text,
                        lastname.text,
                        classe.text,
                        grade.text,
                      );
                      etudiant.add(c);
                      variable = true;
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('Enregistrer')));
                      setState(() {});
                    }
                  },
                  child: Text("Sauvegarder"),
                ),
              ],
            ),
    );}

  Widget showlistcontact() {
    return ListView.builder(
      itemCount: etudiant.length,
      itemBuilder: (context,index){

      return
      InkWell(
        onDoubleTap: () {
            etudiant.remove(etudiant[index]);
            setState(() {});
          },
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
            builder: (context) => DetailEtudiant( etudiant : etudiant[index]),
      ),
  );
        },
        child: SizedBox(
          child: Card(
            elevation: 10,
            child: ListTile(
            title: Text("${etudiant[index].name} ${etudiant[index].lastname}"),
            subtitle: Text("Matricule : ${etudiant[index].matricule}"),
            trailing : Text(etudiant[index].grade)
                ),
                
          ),
        ),
      );
    });

  }
}