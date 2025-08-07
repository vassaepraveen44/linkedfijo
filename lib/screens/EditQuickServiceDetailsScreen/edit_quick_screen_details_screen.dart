import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/no_internet_widget.dart';
import 'package:flutter_starter_kit/providers/dashboard_active_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/theme_constants.dart';
import '../../providers/all_skill_provider.dart';
import 'components/edit_quick_screen_details_screen_body.dart';

class EditQuickServiceDetailsScreen extends StatefulWidget {
  const EditQuickServiceDetailsScreen({super.key});

  @override
  State<EditQuickServiceDetailsScreen> createState() =>
      _EditQuickServiceDetailsScreenState();
}

class _EditQuickServiceDetailsScreenState
    extends State<EditQuickServiceDetailsScreen> {
  String _selectedService = '';
  bool _isServiceDropdownOpen = false;
  final List<String> _selectedSkills = [];
  final List<String> _optionalSkills = ['ac cleaning', 'ac uninstallation'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        surfaceTintColor: ThemeConstants.whiteBackgroundCLR,
        automaticallyImplyLeading: true,
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
        elevation: 0,
        // centerTitle: true,
        systemOverlayStyle: ThemeConstants.kTransparentStatusBar,
        title: GlobalText(
          text: 'Edit details',
          fontSize: 12.sp,
          color: ThemeConstants.blackColor,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: InternetConnectionWrapper(
        child: EditQuickServiceDetailsScreenBody(
          isDropdownOpen: _isServiceDropdownOpen,
          selectedService: _selectedService,
          onServiceSelected: (service) {
            setState(() {
              _selectedService = service;
              _isServiceDropdownOpen = false;
              // _checkServiceSectionComplete();
            });
          },
          onDropdownTap: () {
            setState(() {
              _isServiceDropdownOpen = !_isServiceDropdownOpen;
            });
          },
          onBackPressed: () {},
          onNextPressed: () {
            context.read<AllSkillProvider>().GetSkillsByServiceCategory();
          },
          selectedSkills: _selectedSkills,
          optionalSkills: _optionalSkills,
          onSkillSelected: (skill) {
            setState(() {
              if (_selectedSkills.contains(skill)) {
                _selectedSkills.remove(skill);
              } else {
                _selectedSkills.add(skill);
              }
            });
          },
          onOptionalSkillSelected: (skill) {
            setState(() {
              if (_selectedSkills.contains(skill)) {
                _selectedSkills.remove(skill);
              } else {
                _selectedSkills.add(skill);
              }
            });
          },
          onAddOtherSkill: (skill) {
            setState(() {
              if (!_selectedSkills.contains(skill)) {
                _selectedSkills.add(skill);
              }
            });
          },
          onSubmit: () async {},
        ),
      ),

    );
  }
}
