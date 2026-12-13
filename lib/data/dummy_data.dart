import '../models/airport_review.dart';
import '../models/badge_info.dart';
import '../models/journey.dart';
import '../models/suggestion.dart';

// All data in Assignment 2 is hard-coded. Real storage comes in Assignment 3.

final List<Journey> dummyJourneys = [
  Journey(
    id: 1, fromCode: 'KHI', fromCity: 'Karachi', toCode: 'DXB', toCity: 'Dubai',
    date: DateTime(2026, 3, 12), airline: 'PIA', flightNo: 'PK211',
    distanceKm: 1205, duration: '2h 20m',
    seat: 4, crew: 5, comfort: 4, clean: 5, queues: 3, wifi: 4, food: 5,
    meal: 'Chicken biryani (airport)', price: 62000,
  ),
  Journey(
    id: 2, fromCode: 'DXB', fromCity: 'Dubai', toCode: 'IST', toCity: 'Istanbul',
    date: DateTime(2026, 3, 20), airline: 'Emirates', flightNo: 'EK123',
    distanceKm: 3010, duration: '4h 10m',
    seat: 5, crew: 5, comfort: 5, clean: 4, queues: 4, wifi: 4, food: 5,
    meal: 'Turkish breakfast (onboard)', price: 98000,
  ),
  Journey(
    id: 3, fromCode: 'IST', fromCity: 'Istanbul', toCode: 'KHI', toCity: 'Karachi',
    date: DateTime(2026, 3, 28), airline: 'Turkish Airlines', flightNo: 'TK708',
    distanceKm: 4430, duration: '6h 10m',
    seat: 4, crew: 4, comfort: 3, clean: 4, queues: 3, wifi: 5, food: 4,
    meal: 'Simit and tea (airport)', price: 88000,
  ),
  Journey(
    id: 4, fromCode: 'KHI', fromCity: 'Karachi', toCode: 'LHE', toCity: 'Lahore',
    date: DateTime(2025, 6, 5), airline: 'Airblue', flightNo: 'PA402',
    distanceKm: 1000, duration: '1h 55m',
    seat: 3, crew: 4, comfort: 3, clean: 3, queues: 2, wifi: 2, food: 3,
    meal: 'Sandwich (onboard)', price: 21000,
  ),
  Journey(
    id: 5, fromCode: 'LHE', fromCity: 'Lahore', toCode: 'DOH', toCity: 'Doha',
    date: DateTime(2025, 8, 14), airline: 'Qatar Airways', flightNo: 'QR629',
    distanceKm: 2300, duration: '3h 45m',
    seat: 5, crew: 5, comfort: 5, clean: 5, queues: 5, wifi: 5, food: 5,
    meal: 'Arabic mezze (onboard)', price: 76000,
  ),
  Journey(
    id: 6, fromCode: 'DOH', fromCity: 'Doha', toCode: 'KHI', toCity: 'Karachi',
    date: DateTime(2025, 8, 30), airline: 'Qatar Airways', flightNo: 'QR612',
    distanceKm: 1900, duration: '3h 10m',
    seat: 5, crew: 5, comfort: 4, clean: 5, queues: 4, wifi: 5, food: 4,
    meal: 'Chicken shawarma (airport)',
  ),
];

const List<AirportReview> dummyAirports = [
  AirportReview(code: 'DOH', city: 'Doha', country: 'Qatar', overall: 4.8, food: 4.9, clean: 5.0, queues: 4.6, wifi: 4.8, visits: 2),
  AirportReview(code: 'DXB', city: 'Dubai', country: 'UAE', overall: 4.6, food: 5.0, clean: 4.8, queues: 3.5, wifi: 4.2, visits: 2),
  AirportReview(code: 'IST', city: 'Istanbul', country: 'Turkey', overall: 4.1, food: 4.7, clean: 3.9, queues: 3.2, wifi: 4.6, visits: 2),
  AirportReview(code: 'KHI', city: 'Karachi', country: 'Pakistan', overall: 3.4, food: 3.8, clean: 3.0, queues: 3.1, wifi: 2.9, visits: 3),
  AirportReview(code: 'LHE', city: 'Lahore', country: 'Pakistan', overall: 3.2, food: 3.5, clean: 3.1, queues: 2.8, wifi: 2.6, visits: 2),
];

const List<Suggestion> dummySuggestions = [
  Suggestion(code: 'MCT', city: 'Muscat', country: 'Oman', tag: 'City break', reason: 'Similar to your 5-star Dubai trip: calm city, short flight.'),
  Suggestion(code: 'CMB', city: 'Colombo', country: 'Sri Lanka', tag: 'Beach', reason: 'Beach trip, a short flight from your home airport.'),
  Suggestion(code: 'GYD', city: 'Baku', country: 'Azerbaijan', tag: 'Food', reason: 'You rated Istanbul food 5 stars. Baku is a similar food city.'),
  Suggestion(code: 'KUL', city: 'Kuala Lumpur', country: 'Malaysia', tag: 'Long haul', reason: 'Top-rated airport food, and a good next long-haul trip.'),
];

const List<BadgeInfo> dummyBadges = [
  BadgeInfo(name: 'First Long-haul', description: 'Fly a route over 4,000 km', unlocked: true),
  BadgeInfo(name: '10,000 km Club', description: 'Fly 10,000 km in total', unlocked: true),
  BadgeInfo(name: '5 Countries', description: 'Visit 5 different countries (4 of 5 so far)', unlocked: false),
  BadgeInfo(name: 'Frequent Flyer', description: 'Log 10 journeys (6 of 10 so far)', unlocked: false),
];

/// Wishlist codes that start saved on the Suggestions screen.
const Set<String> initialWishlist = {'CMB'};

/// Dummy monthly flight counts for the Stats chart.
const List<int> monthlyFlights = [0, 1, 3, 0, 1, 1];
const List<String> monthLabels = ['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
