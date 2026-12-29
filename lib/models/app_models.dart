import 'package:flutter/material.dart';

class Hospital {
  const Hospital({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.distance,
    required this.status,
    required this.closingTime,
    required this.image,
    required this.thumbnail,
    required this.description,
    required this.phone,
    required this.specialties,
  });

  final String id;
  final String name;
  final String category;
  final String address;
  final String distance;
  final String status;
  final String closingTime;
  final String image;
  final String thumbnail;
  final String description;
  final String phone;
  final List<String> specialties;
}

class AppEvent {
  const AppEvent({
    required this.id,
    required this.tag,
    required this.title,
    required this.image,
    required this.date,
    required this.time,
    required this.location,
    required this.description,
  });

  final String id;
  final String tag;
  final String title;
  final String image;
  final String date;
  final String time;
  final String location;
  final String description;
}

enum ECardStyle { sunset, graphite, sage, champagne }

class ECardItem {
  const ECardItem({
    required this.id,
    required this.number,
    required this.holder,
    required this.tier,
    required this.group,
    required this.style,
    required this.memberSince,
  });

  final String id;
  final String number;
  final String holder;
  final String tier;
  final String group;
  final String memberSince;
  final ECardStyle style;
}

enum ClaimStatus { inProgress, needsAction, approved }

class ClaimItem {
  const ClaimItem({
    required this.id,
    required this.title,
    required this.provider,
    required this.date,
    required this.amount,
    required this.status,
    required this.statusNote,
    required this.reference,
    required this.steps,
  });

  final String id;
  final String title;
  final String provider;
  final String date;
  final double amount;
  final ClaimStatus status;
  final String statusNote;
  final String reference;
  final List<String> steps;
}

class PremiumItem {
  const PremiumItem({
    required this.id,
    required this.plan,
    required this.coverage,
    required this.amount,
    required this.dueDate,
    required this.status,
  });

  final String id;
  final String plan;
  final String coverage;
  final double amount;
  final String dueDate;
  final String status;
}

class ServiceItem {
  const ServiceItem({
    required this.label,
    required this.icon,
    required this.route,
  });

  final String label;
  final IconData icon;
  final String route;
}
