// import 'dart:convert';
//
// import 'package:flutter_polyline_points/flutter_polyline_points.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:http/http.dart' as http;
//
// class GoogleMapHelper {
//   final String apiKey;
//   final PolylinePoints _polylinePoints;
//
//   GoogleMapHelper({required this.apiKey}) : _polylinePoints = PolylinePoints();
//
//   Future<List<LatLng>> getRoutePolyline({
//     required LatLng start,
//     required LatLng end,
//     TravelMode travelMode = TravelMode.driving,
//     List<PolylineWayPoint> wayPoints = const [],
//     bool avoidHighways = false,
//     bool avoidTolls = false,
//     bool avoidFerries = false,
//     bool optimizeWaypoints = false,
//     bool alternatives = false,
//     String? transitMode,
//     int? arrivalTime,
//     int? departureTime,
//     Uri? proxy,
//     Map<String, String>? headers,
//   }) async {
//     try {
//       final request = PolylineRequest(
//         origin: PointLatLng(start.latitude, start.longitude),
//         destination: PointLatLng(end.latitude, end.longitude),
//         mode: travelMode,
//         wayPoints: wayPoints,
//         avoidHighways: avoidHighways,
//         avoidTolls: avoidTolls,
//         avoidFerries: avoidFerries,
//         optimizeWaypoints: optimizeWaypoints,
//         alternatives: alternatives,
//         transitMode: transitMode,
//         arrivalTime: arrivalTime,
//         departureTime: departureTime,
//         proxy: proxy,
//         headers: headers,
//       );
//
//       final result = await _polylinePoints.getRouteBetweenCoordinates(
//         request: request,
//         googleApiKey: proxy == null ? apiKey : null,
//       );
//
//       if (result.errorMessage?.isNotEmpty ?? false) {
//         throw Exception("Failed to get route: ${result.errorMessage}");
//       }
//       if (result.points.isEmpty) {
//         throw Exception("No route found between given points");
//       }
//
//       return result.points
//           .map((point) => LatLng(point.latitude, point.longitude))
//           .toList();
//     } catch (e) {
//       throw Exception("Failed to fetch route: ${e.toString()}");
//     }
//   }
//
//   // Helper method to convert List<LatLng> to List<PointLatLng>
//   static List<PointLatLng> toPointLatLngList(List<LatLng> points) {
//     return points
//         .map((point) => PointLatLng(point.latitude, point.longitude))
//         .toList();
//   }
//
//   // Helper method to create waypoints from LatLng list
//   static List<PolylineWayPoint> createWaypoints(List<LatLng> points) {
//     return points
//         .map((point) => PolylineWayPoint(
//       location: "${point.latitude},${point.longitude}",
//       stopOver: true,
//     ))
//         .toList();
//   }
//
//
//   Future<Map<String, dynamic>> getDistanceAndDuration({
//     required LatLng start,
//     required LatLng end,
//     TravelMode travelMode = TravelMode.driving,
//   }) async {
//     final url = Uri.parse(
//         'https://maps.googleapis.com/maps/api/directions/json'
//             '?origin=${start.latitude},${start.longitude}'
//             '&destination=${end.latitude},${end.longitude}'
//             '&mode=${travelMode.name}'
//             '&key=$apiKey');
//
//     final response = await http.get(url);
//
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//
//       if ((data['routes'] as List).isNotEmpty) {
//         final leg = data['routes'][0]['legs'][0];
//         final distanceText = leg['distance']['text'];
//         final distanceValue = leg['distance']['value']; // in meters
//         final durationText = leg['duration']['text'];
//         final durationValue = leg['duration']['value']; // in seconds
//
//         return {
//           'distanceText': distanceText,
//           'distanceValue': distanceValue,
//           'durationText': durationText,
//           'durationValue': durationValue,
//         };
//       } else {
//         throw Exception('No route found');
//       }
//     } else {
//       throw Exception('Failed to load directions: ${response.body}');
//     }
//   }
// }
