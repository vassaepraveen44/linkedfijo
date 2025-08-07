// import 'package:flutter/material.dart';
// import 'package:form_searchable_dropdown/form_searchable_dropdown.dart';

// class QuickServiceJobCategoryField extends StatelessWidget {
//   final String? initialValue;
//   final List<String> items;
//   final ValueChanged<String?> onChanged;
//   final FormFieldValidator<String>? validator;
//   final bool enabled;
//   final String label;
  
//   const QuickServiceJobCategoryField({
//     Key? key,
//     this.initialValue,
//     required this.items,
//     required this.onChanged,
//     this.validator,
//     this.enabled = true,
//     this.label = 'Job Category',
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return FormSearchableDropdown<String>(
//       items: items,
//       key: ValueKey(label),
//       value: initialValue,
//       onChanged: onChanged,
//       validator: validator,
//       enabled: enabled,
//       popupProps: PopupProps.menu(
//         showSearchBox: true,
//         searchDelay: Duration(milliseconds: 300),
//         itemBuilder: (context, item, isSelected) {
//           return ListTile(
//             title: Text(item),
//             selected: isSelected,
//           );
//         },
//       ),
//       dropdownDecoratorProps: DropDownDecoratorProps(
//         dropdownSearchDecoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//           suffixIcon: Icon(Icons.arrow_drop_down),
//         ),
//       ),
//     );
//   }
// }
