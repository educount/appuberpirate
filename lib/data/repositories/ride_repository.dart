import '../models/ride_model.dart';

class RideRepository {
  Future<Ride> fetchRide() async {
    // Aquí podrías conectar a tu backend o base de datos
    await Future.delayed(const Duration(seconds: 1));
    return Ride(
      pickup: "Home Sweet Home",
      destination: "Starlight Department Store",
      type: "Car",
    );
  }
}
