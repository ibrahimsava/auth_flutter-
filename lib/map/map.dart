import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

// 1. Création d'un modèle d'objet simple (Évite tous les conflits avec le nom de ta classe "Map")
class PointInteret {
  final String id;
  final String nom;
  final String description;
  final double lat;
  final double lng;
  final String type;

  PointInteret({
    required this.id,
    required this.nom,
    required this.description,
    required this.lat,
    required this.lng,
    required this.type,
  });
}

class Maps extends StatefulWidget {
  const Maps({super.key});

  @override
  State<Maps> createState() => _MapState();
}

class _MapState extends State<Maps> {
  // Liste des marqueurs réels affichés sur Google Map
  Set<Marker> _markers = {};

  // Variable pour savoir quel filtre est actif
  String _categorieActuelle = "Tous";

  // 2. Ta liste de données propre utilisant notre nouveau modèle de classe
  final List<PointInteret> _mesPointsInteret = [
    PointInteret(
      id: "1",
      nom: "Restaurant Le Délices",
      description: "Spécialités ivoiriennes",
      lat: 5.3599517,
      lng: -4.0082563,
      type: "Food",
    ),
    PointInteret(
      id: "2",
      nom: "Supermarché Horizon",
      description: "Ouvert 24h/24",
      lat: 5.3610000,
      lng: -4.0090000,
      type: "Shop",
    ),
    PointInteret(
      id: "3",
      nom: "Café Cacao",
      description: "Meilleur café de la zone",
      lat: 5.3590000,
      lng: -4.0075000,
      type: "Food",
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Charger la liste complète dès l'ouverture de l'écran
    _filtrerLesLieux("Tous");
  }

  // 3. Fonction de filtrage dynamique et gratuite
  void _filtrerLesLieux(String categorie) {
    Set<Marker> temporaires = {};

    for (var point in _mesPointsInteret) {
      if (categorie == "Tous" || point.type == categorie) {
        // Définition de la couleur selon le type de commerce
        double couleur = point.type == "Food"
            ? BitmapDescriptor.hueOrange
            : BitmapDescriptor.hueAzure;

        temporaires.add(
          Marker(
            markerId: MarkerId(point.id),
            position: LatLng(point.lat, point.lng),
            icon: BitmapDescriptor.defaultMarkerWithHue(couleur),
            infoWindow: InfoWindow(
              title: point.nom,
              snippet: point.description,
            ),
          ),
        );
      }
    }

    // On force l'interface et la carte à se redessiner proprement
    setState(() {
      _markers = temporaires;
      _categorieActuelle = categorie;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Map"),
        elevation: 2,
        backgroundColor: Colors.green,
      ),


      body: Stack(
        children: [
          // Ta Google Map d'origine connectée aux marqueurs
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(5.3599517, -4.0082563), // Abidjan
              zoom: 22, // Zoom à 16 pour englober confortablement nos 3 marqueurs
            ),
            markers: _markers,
            onMapCreated: (GoogleMapController controller) {},
          ),

          // Les boutons de filtres posés au-dessus de la carte
          Positioned(
            top: 15,
            left: 10,
            right: 10,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(padding: EdgeInsets.only(top: 20),
                child:
              Row(
                children: [
                  _boutonFiltre("Tous"),
                  const SizedBox(width: 8),
                  _boutonFiltre("Food"),
                  const SizedBox(width: 8),
                  _boutonFiltre("Shop"),
                ],
              ),)
            ),
          ),
        ],
      ),
    );
  }

  // Bouton de filtre personnalisé
  Widget _boutonFiltre(String categorie) {
    bool estSelectionne = _categorieActuelle == categorie;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: estSelectionne ? Colors.green : Colors.white,
        foregroundColor: estSelectionne ? Colors.white : Colors.black87,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      onPressed: () => _filtrerLesLieux(categorie),
      child: Text(categorie),
    );
  }
}
