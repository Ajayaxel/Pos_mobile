import 'package:flutter/material.dart';
import 'package:pos/components/settingconst/btn.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:pos/models/team_member.dart';
import 'package:provider/provider.dart';

class UserRoleManagementPage extends StatefulWidget {
  const UserRoleManagementPage({super.key});

  @override
  State<UserRoleManagementPage> createState() => _UserRoleManagementPageState();
}

class _UserRoleManagementPageState extends State<UserRoleManagementPage> {
  List<TeamMember> teamMembers = [
    TeamMember(
      id: '1',
      name: 'Monkey D. Luffy',
      email: 'luffy@sunsetdiner.com',
      role: 'Admin',
      accessLevel: AccessLevel.fullAccess,
      avatarUrl:
          'https://i.pinimg.com/736x/a7/0e/18/a70e180020a4548202c71c04c3b0c389.jpg',
    ),
    TeamMember(
      id: '2',
      name: 'Naruto Uzumaki',
      email: 'naruto@sunsetdiner.com',
      role: 'Manager',
      accessLevel: AccessLevel.highAccess,
      avatarUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLDymsf-M1qlgngjDNB4z4ZxeQ388HjDwQB0nd8VRjiOy6baUaOSuR4jMcPqFdFM4pCgY&usqp=CAU',
    ),
    TeamMember(
      id: '3',
      name: 'Sakura Haruno',
      email: 'sakura@sunsetdiner.com',
      role: 'Cashier',
      accessLevel: AccessLevel.limitedAccess,
      avatarUrl:
          'https://i.pinimg.com/564x/38/aa/43/38aa43c4e4e03f71eb250f8250c16a9b.jpg',
    ),
    TeamMember(
      id: '4',
      name: 'Kakashi Hatake',
      email: 'kakashi@sunsetdiner.com',
      role: 'Server',
      accessLevel: AccessLevel.basicAccess,
      avatarUrl:
          'https://wallpapers.com/images/featured/kakashi-pfp-x4cysuzy3l5j9w47.jpg',
    ),
    TeamMember(
      id: '5',
      name: 'Roronoa Zoro',
      email: 'zoro@sunsetdiner.com',
      role: 'Admin',
      accessLevel: AccessLevel.fullAccess,
      avatarUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRu9lSr-GZq6CXFRYY-6KEbhsWdi66zNmwTZ4wWvZnn26IK-s0i6tGrvjoHvqA2eyajbAw&usqp=CAU',
    ),
    TeamMember(
      id: '6',
      name: 'Sasuke Uchiha',
      email: 'sasuke@sunsetdiner.com',
      role: 'Manager',
      accessLevel: AccessLevel.highAccess,
      avatarUrl:
          'https://w0.peakpx.com/wallpaper/857/557/HD-wallpaper-sasuke-avatar-circle-logo-naruto.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Team Members',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'View and manage your staff access levels',
                    style: TextStyle(fontSize: 14, color: theme.subtitleColor),
                  ),
                ],
              ),
              // Add Members Button
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE12601), width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      // Handle add members
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add, color: const Color(0xFFE12601), size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Add Members',
                            style: TextStyle(
                              color: const Color(0xFFE12601),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Team Members List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: teamMembers.length,
            separatorBuilder: (context, index) =>
                Divider(color: theme.borderColor, height: 1),
            itemBuilder: (context, index) {
              final member = teamMembers[index];
              return _buildTeamMemberRow(theme, member);
            },
          ),

          const SizedBox(height: 24),

          // Save Changes Button
          Align(alignment: Alignment.centerRight, child: SettingBtn()),
        ],
      ),
    );
  }

  Widget _buildTeamMemberRow(ThemeProvider theme, TeamMember member) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(member.avatarUrl),
            backgroundColor: theme.borderColor,
          ),

          const SizedBox(width: 16),

          // Name and Email
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  member.email,
                  style: TextStyle(fontSize: 14, color: theme.subtitleColor),
                ),
              ],
            ),
          ),

          // Role and Access Level
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                member.role,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.isDarkMode ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              _buildAccessLevelTag(theme, member.accessLevel),
            ],
          ),

          const SizedBox(width: 40),

          // Edit Icon
          Icon(
            Icons.edit_outlined,
            color: theme.isDarkMode ? Colors.white : Colors.black,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildAccessLevelTag(ThemeProvider theme, AccessLevel accessLevel) {
    Color backgroundColor;
    Color textColor = Colors.white;

    switch (accessLevel) {
      case AccessLevel.fullAccess:
        backgroundColor = const Color(0xFF9ED3FF);
        textColor = const Color(0xFF333333);
        break;
      case AccessLevel.highAccess:
        backgroundColor = const Color(0xFFA0FFB4);
        textColor = const Color(0xFF333333);
        break;
      case AccessLevel.limitedAccess:
        backgroundColor = const Color(0xffDBDBDB);
        textColor = const Color(0xFF333333);
        break;
      case AccessLevel.basicAccess:
        backgroundColor = const Color(0xFFDEDEDE);
        textColor = const Color(0xFF333333);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        accessLevel.displayName,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }
}
