import 'package:flutter/material.dart';

import '../models/app_models.dart';

class AppData {
  static const String userName = 'Willie Schulist';
  static const String userEmail = 'willie.schulist@harmonyhealth.com';
  static const String memberId = 'HH-2048-7719';
  static const String planName = 'Harmony Premium PPO';
  static const List<String> serviceRowOne = [
    'Payment',
    'Statement Download',
    'Top Up',
  ];
  static const List<String> serviceRowTwo = [
    'Hospitals',
    'Teleconsult',
    'Chat with Doctor',
  ];

  static const List<ServiceItem> services = [
    ServiceItem(
      label: 'Payment',
      icon: Icons.payments_rounded,
      route: '/premium',
    ),
    ServiceItem(
      label: 'Statement Download',
      icon: Icons.download_rounded,
      route: '/statements',
    ),
    ServiceItem(
      label: 'Top Up',
      icon: Icons.account_balance_wallet_rounded,
      route: '/top-up',
    ),
    ServiceItem(
      label: 'Hospitals',
      icon: Icons.local_hospital_rounded,
      route: '/hospitals',
    ),
    ServiceItem(
      label: 'Teleconsult',
      icon: Icons.phone_in_talk_rounded,
      route: '/teleconsult',
    ),
    ServiceItem(
      label: 'Chat with Doctor',
      icon: Icons.chat_bubble_rounded,
      route: '/chat',
    ),
  ];

  static const List<Hospital> hospitals = [
    Hospital(
      id: 'harmony-general',
      name: 'Harmony General Hospital',
      category: 'General & Primary Care',
      address: 'Fenimore St 22A',
      distance: '2.3km',
      status: 'Open',
      closingTime: '23:30',
      image: 'assets/images/hospital_harmony.jpg',
      thumbnail: 'assets/images/hospital_harmony_thumb.jpg',
      description:
          'A full-service community hospital offering general medicine, preventive care, diagnostics and 24/7 emergency support.',
      phone: '+1 (718) 555-0142',
      specialties: ['Primary Care', 'Diagnostics', 'Emergency', 'Cardiology'],
    ),
    Hospital(
      id: 'vitalspring-medical',
      name: 'VitalSpring Medical',
      category: 'Dental & Oral Health',
      address: 'Fenimore St 22A',
      distance: '2.3km',
      status: 'Open',
      closingTime: '21:00',
      image: 'assets/images/hospital_vitalspring.jpg',
      thumbnail: 'assets/images/hospital_vitalspring.jpg',
      description:
          'Modern dental and oral health clinic focused on preventive dentistry, cosmetic treatments and same-day restorative care.',
      phone: '+1 (718) 555-0186',
      specialties: ['Dentistry', 'Orthodontics', 'Oral Surgery', 'Imaging'],
    ),
    Hospital(
      id: 'crestview-behavioral',
      name: 'Crestview Behavioral Institute',
      category: 'Mental & Behavioral Health',
      address: '118 Maple Ave',
      distance: '3.1km',
      status: 'Open',
      closingTime: '24 hours',
      image: 'assets/images/hospital_crest.jpg',
      thumbnail: 'assets/images/hospital_crest.jpg',
      description:
          'Compassionate, evidence-based mental health care with therapy, psychiatric evaluation and confidential outpatient programs.',
      phone: '+1 (718) 555-0117',
      specialties: ['Therapy', 'Psychiatry', 'Wellness', 'Family Support'],
    ),
    Hospital(
      id: 'parkside-womens-health',
      name: 'Parkside Women’s Health Center',
      category: 'Women’s Health',
      address: '74 Parkside Ave',
      distance: '2.7km',
      status: 'Open',
      closingTime: '20:00',
      image: 'assets/images/hospital_harmony.jpg',
      thumbnail: 'assets/images/hospital_harmony_thumb.jpg',
      description:
          'Dedicated women’s health center providing preventive screenings, maternity care and specialist consultations.',
      phone: '+1 (718) 555-0129',
      specialties: ['Maternity', 'Screenings', 'Gynecology', 'Fertility'],
    ),
    Hospital(
      id: 'bayview-family-clinic',
      name: 'Bayview Family Clinic',
      category: 'Pediatrics & Family Care',
      address: '310 Ocean Ave',
      distance: '3.4km',
      status: 'Open',
      closingTime: '22:00',
      image: 'assets/images/hospital_vitalspring.jpg',
      thumbnail: 'assets/images/hospital_vitalspring.jpg',
      description:
          'Friendly neighborhood clinic for children and families, with same-day appointments, vaccinations and annual check-ups.',
      phone: '+1 (718) 555-0163',
      specialties: ['Pediatrics', 'Family Medicine', 'Vaccines', 'Check-ups'],
    ),
  ];

  static const List<AppEvent> events = [
    AppEvent(
      id: 'gamification-insurance',
      tag: 'News',
      title: 'How Gamification is Reshaping the Insurance Industry',
      image: 'assets/images/event_gamification.jpg',
      date: 'June 18, 2025',
      time: '2:00 PM – 3:30 PM',
      location: 'Harmony Health Studio · New York',
      description:
          'Discover how behavioral science, rewards and thoughtful digital experiences are making preventive care more engaging and accessible for members.',
    ),
    AppEvent(
      id: 'insurance-summit',
      tag: 'Event Recap',
      title: 'A Glimpse Into Exclusive Insurance Summit',
      image: 'assets/images/event_summit.jpg',
      date: 'May 29, 2025',
      time: '9:00 AM – 5:00 PM',
      location: 'Brooklyn Convention Center',
      description:
          'Industry leaders came together to explore the future of member-first coverage, connected care and smarter benefit design.',
    ),
    AppEvent(
      id: 'preventive-care',
      tag: 'Webinar',
      title: 'Preventive Care: Small Habits, Stronger Tomorrows',
      image: 'assets/images/event_summit.jpg',
      date: 'July 02, 2025',
      time: '11:00 AM – 12:00 PM',
      location: 'Live online session',
      description:
          'Join Harmony Health clinicians for a practical conversation about everyday habits that lower risk and improve long-term wellbeing.',
    ),
    AppEvent(
      id: 'wellness-weekend',
      tag: 'Community',
      title: 'Wellness Weekend at Prospect Park',
      image: 'assets/images/event_gamification.jpg',
      date: 'July 12, 2025',
      time: '8:00 AM – 1:00 PM',
      location: 'Prospect Park · Brooklyn',
      description:
          'A family-friendly morning of guided walks, health screenings and nutrition workshops hosted by Harmony Health.',
    ),
  ];

  static const List<ECardItem> eCards = [
    ECardItem(
      id: 'ecard-sunset',
      number: 'HI1418872904-BB',
      holder: 'Willie Schulist',
      tier: 'Premium',
      group: 'Harmony Health PPO',
      style: ECardStyle.sunset,
      memberSince: '01/2022',
    ),
    ECardItem(
      id: 'ecard-graphite',
      number: 'HI1418872904-GR',
      holder: 'Willie Schulist',
      tier: 'Dental Plus',
      group: 'Harmony Dental Network',
      style: ECardStyle.graphite,
      memberSince: '03/2023',
    ),
    ECardItem(
      id: 'ecard-sage',
      number: 'HI1418872904-SG',
      holder: 'Willie Schulist',
      tier: 'Wellness',
      group: 'Harmony Preventive Care',
      style: ECardStyle.sage,
      memberSince: '06/2024',
    ),
  ];

  static const List<ClaimItem> claims = [
    ClaimItem(
      id: 'CLM-48021',
      title: 'Orthopedic Consultation',
      provider: 'Harmony General Hospital',
      date: 'June 08, 2025',
      amount: 420.00,
      status: ClaimStatus.inProgress,
      statusNote: 'Under review · Usually takes 3–5 business days',
      reference: 'REF-8827-4410',
      steps: [
        'Claim submitted',
        'Documents verified',
        'Medical review in progress',
        'Decision & reimbursement',
      ],
    ),
    ClaimItem(
      id: 'CLM-47984',
      title: 'Annual Wellness Visit',
      provider: 'VitalSpring Medical',
      date: 'June 03, 2025',
      amount: 185.50,
      status: ClaimStatus.needsAction,
      statusNote: '1 document needed · Itemized receipt',
      reference: 'REF-8827-4356',
      steps: [
        'Claim submitted',
        'Document requested',
        'Medical review',
        'Decision & reimbursement',
      ],
    ),
    ClaimItem(
      id: 'CLM-47719',
      title: 'Lab Diagnostics Panel',
      provider: 'Harmony General Hospital',
      date: 'May 22, 2025',
      amount: 96.20,
      status: ClaimStatus.approved,
      statusNote: 'Approved · Reimbursed on May 27',
      reference: 'REF-8827-4091',
      steps: [
        'Claim submitted',
        'Documents verified',
        'Medical review completed',
        'Reimbursement issued',
      ],
    ),
  ];

  static const List<PremiumItem> premiums = [
    PremiumItem(
      id: 'PRM-0725-01',
      plan: 'Harmony Premium PPO',
      coverage: 'Medical · Dental · Vision',
      amount: 774.33,
      dueDate: 'July 25, 2025',
      status: 'Upcoming',
    ),
    PremiumItem(
      id: 'PRM-0825-02',
      plan: 'Harmony Premium PPO',
      coverage: 'Medical · Dental · Vision',
      amount: 774.33,
      dueDate: 'August 25, 2025',
      status: 'Upcoming',
    ),
    PremiumItem(
      id: 'PRM-0925-03',
      plan: 'Harmony Premium PPO',
      coverage: 'Medical · Dental · Vision',
      amount: 774.32,
      dueDate: 'September 25, 2025',
      status: 'Upcoming',
    ),
  ];

  static const List<String> statements = [
    'June 2025 Premium Statement',
    'May 2025 Premium Statement',
    'April 2025 Premium Statement',
    'March 2025 Premium Statement',
  ];
}

String money(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final whole = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    final remaining = whole.length - i;
    buffer.write(whole[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write(',');
    }
  }
  return '\$$buffer.${parts[1]}';
}
