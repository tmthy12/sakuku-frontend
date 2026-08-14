import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

String rupiah(num? value, {bool noMinus = false}) {
  if (value == null) return "";

  final v = noMinus ? value.abs() : value;
  return NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  ).format(v);
}

String formatDate(String isoDate) {
  final date = DateTime.parse(isoDate);
  return DateFormat("dd MMM yyyy, HH:mm").format(date);
}

String formatDate2(dynamic raw) {
  final date = raw is DateTime ? raw : DateTime.tryParse(raw.toString());
  if (date == null) return raw.toString();
  return DateFormat("dd MMM yyyy – HH:mm").format(date);
}

String formatDateNull(DateTime? date) {
  if (date == null) return "-";

  return DateFormat("dd MMM yyyy").format(date);
}

String formatNetto(String raw) {
  final value = raw.trim().toLowerCase();

  // ambil angka
  final numberMatch = RegExp(r'\d+').firstMatch(value);
  if (numberMatch == null) return raw;

  final number = numberMatch.group(0)!;

  // tentukan satuan
  if (value.contains('ml')) {
    return '$number ml';
  }
  if (value.contains('gr') || value.contains('g')) {
    return '$number g';
  }

  return raw; // fallback
}

int parseRupiah(String text) {
  final clean = text.replaceAll(RegExp(r'[^0-9]'), '');
  return int.tryParse(clean) ?? 0;
}

double parseRupiahDouble(String text) {
  final clean = text.replaceAll(RegExp(r'[^0-9]'), '');
  return double.tryParse(clean) ?? 0;
}

double? parseRupiahD(String? value) {
  if (value == null || value.trim().isEmpty) {
    return null;
  }

  final cleaned = value.replaceAll("Rp", "").replaceAll(".", "").replaceAll(",", "").trim();

  return double.tryParse(cleaned);
}

double calculateDiscountedPrice(
  double originalPrice,
  double discountPercent,
) {
  return originalPrice - (originalPrice * discountPercent / 100);
}

enum DiscountType {
  percentage,
  nominal,
}

String formatInputRupiah(String value) {
  final number = parseRupiah(value);

  return NumberFormat.decimalPattern(
    'id_ID',
  ).format(number);
}

class ProductAction {
  final String label;
  final IconData icon;
  final String type;

  ProductAction({
    required this.label,
    required this.icon,
    required this.type,
  });
}

String numberFormat(num value) {
  return NumberFormat.decimalPattern('id_ID').format(value);
}

final List<String> categories = [
  // "All",
  "FOOD",
  "DRINK",
  "SHAMPOO",
  "BODYWASH",
  "COSMETIC",
  "HANDBODY",
  "FACIALFOAM",
  "SNACKS",
  "ORALCARE",
  "FEMINIME HYGIENE",
  "CONDIMENTS",
  "FORMULA",
  "CIGARETTE",
];

final List<String> movement = [
  // "All",
  "FAST",
  "NORMAL",
  "NEW",
  "NO DATA",
  "SLOW",
];
