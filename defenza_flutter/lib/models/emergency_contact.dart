class EmergencyContact {
  final String id;
  final String name;
  final String phone;
  final int priority;
  final List<String> alertTypes;

  const EmergencyContact({
    required this.id,
    required this.name,
    required this.phone,
    this.priority = 0,
    this.alertTypes = const ['sms', 'call'],
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) => EmergencyContact(
    id: json['id'],
    name: json['name'],
    phone: json['phone'],
    priority: json['priority'],
    alertTypes: List<String>.from(json['alertTypes']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phone': phone,
    'priority': priority,
    'alertTypes': alertTypes,
  };
}

