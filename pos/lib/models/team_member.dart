class TeamMember {
  final String id;
  final String name;
  final String email;
  final String role;
  final AccessLevel accessLevel;
  final String avatarUrl;

  TeamMember({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.accessLevel,
    required this.avatarUrl,
  });
}

enum AccessLevel {
  fullAccess,
  highAccess,
  limitedAccess,
  basicAccess,
}

extension AccessLevelExtension on AccessLevel {
  String get displayName {
    switch (this) {
      case AccessLevel.fullAccess:
        return 'Full Access';
      case AccessLevel.highAccess:
        return 'High Access';
      case AccessLevel.limitedAccess:
        return 'Limited Access';
      case AccessLevel.basicAccess:
        return 'Basic Access';
    }
  }
}
