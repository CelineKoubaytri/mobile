import 'package:flutter/material.dart';

// Logic for all unit conversions
class ConverterLogic {
  // Available units for each category
  static final Map<String, List<String>> unitList = {
    "Weight": ["Kilogram", "Gram", "Pound"],
    "Temperature": ["Celsius", "Fahrenheit", "Kelvin"],
    "Speed": ["m/s", "km/h", "mph"],
    "Currency": ["USD", "EUR", "GBP", "JPY", "AED", "SAR", "LBP"],
  };

  // Icons for each category
  static final Map<String, IconData> categoryIcons = {
    "Weight": Icons.fitness_center,
    "Temperature": Icons.thermostat,
    "Speed": Icons.speed,
    "Currency": Icons.attach_money,
  };

  // Static offline currency rates
  static final Map<String, double> currencyRates = {
    "USD": 1.0,
    "EUR": 0.92,
    "GBP": 0.79,
    "JPY": 156.0,
    "AED": 3.67,
    "SAR": 3.75,
    "LBP": 90000.0, // 1 USD = 90,000 LBP
  };

  // Conversion function
  static double convert(String category, double value, String from, String to) {
    if (category == "Weight") {
      Map<String, double> f = {
        "Kilogram": 1,
        "Gram": 0.001,
        "Pound": 0.453592,
      };
      return (value * f[from]!) / f[to]!;
    }
    if (category == "Temperature") {
      if (from == "Celsius") {
        if (to == "Fahrenheit") return value * 9 / 5 + 32;
        if (to == "Kelvin") return value + 273.15;
      } else if (from == "Fahrenheit") {
        if (to == "Celsius") return (value - 32) * 5 / 9;
        if (to == "Kelvin") return (value - 32) * 5 / 9 + 273.15;
      } else if (from == "Kelvin") {
        if (to == "Celsius") return value - 273.15;
        if (to == "Fahrenheit") return (value - 273.15) * 9 / 5 + 32;
      }
    }
    if (category == "Speed") {
      Map<String, double> f = {
        "m/s": 1,
        "km/h": 0.277778,
        "mph": 0.44704,
      };
      return (value * f[from]!) / f[to]!;
    }
    if (category == "Currency") {
      double usd = value / currencyRates[from]!;
      return usd * currencyRates[to]!;
    }
    return value;
  }
}
