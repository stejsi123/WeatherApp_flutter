import 'package:geolocator/geolocator.dart';
//OVA E NASHIOT GPS SERVICE, KOJ KE SE GRIZI ZA DOBIVANJE NA TEKOVNATA LOKACIJA NA KORISNIKOT. KORISTIME PAKETOT GEOLocator, KOJ NI OTVARA NIZI OD FUNKCII ZA RABOTA SO LOKACIJA. NAJPRVO PROVERUVAME DALI LOKACIJATA E VKLUCENA NA UREDOT, A POTOM PROVERUVAME DALI IMAME DOZVOLA ZA PRISTAP DO LOKACIJATA. AKO NEMA DOZVOLA, GO ZAMOLUVAME KORISNIKOT DA JA DODIELI. AKO SITE USLOVI SE ZADOVOLENI, GO DOBIVAME TEKOVNIOT POZICION NA KORISNIKOT SO ZADADENA PRECIZNOST I VREMENSKI LIMIT. AKO NE MOZEME DA GO DOBIVAME POZICIONOT, VRAKJAME NULL.
class LocationService {
  static Future<Position?> tryGetCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return null;
    }

    return Geolocator.getCurrentPosition(
       locationSettings: LocationSettings(
    accuracy: LocationAccuracy.high,
    timeLimit: Duration(seconds: 10),
  ),
    );
  }
}
