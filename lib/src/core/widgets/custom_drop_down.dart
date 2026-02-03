import 'package:driver_app/src/core/theme/typography.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_borders.dart';
import '../theme/app_colors.dart';


class CustomDropdown extends StatefulWidget {
  const CustomDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.label,
    this.hintText,
    this.currentValue,
    this.onTap,
    this.suffixIcon,
    this.prefixIcon,
    this.readOnly = false,
    this.validator,
    this.borderRadius = 12.0,
    this.borderColor = AppColors.primary500,
    this.fillColor,
    this.filled = true,
    this.outlineInputBorder,
    this.errorInputBorder,
  });

  final dynamic items;

  final String? label;
  final String? hintText;
  final String? currentValue;

  final Function(String value) onChanged;
  final VoidCallback? onTap;

  final IconData? suffixIcon;
  final IconData? prefixIcon;

  final String? Function(String?)? validator;

  final bool filled;
  final bool readOnly;

  final double borderRadius;
  final Color borderColor;
  final Color? fillColor;

  final OutlineInputBorder? outlineInputBorder;
  final OutlineInputBorder? errorInputBorder;

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  String? _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.currentValue;
  }

  List<DropdownItem> _normalizeItems() {
    // Map case
    if (widget.items is Map) {
      return (widget.items as Map).entries.map((e) {
        return DropdownItem(
          value: e.key.toString(),
          label: e.value.toString(),
        );
      }).toList();
    }

    // List<String> case
    if (widget.items is List<String>) {
      return (widget.items as List<String>)
          .map((e) => DropdownItem(value: e, label: e))
          .toList();
    }

    // List<Model> case (expects id + name)
    if (widget.items is List) {
      final locale = context.locale;
      final isArabic = locale.languageCode == 'ar';
      
      return (widget.items as List).map((e) {
        // Check if model has nameAr property (CityModel)
        String displayName;
        try {
          final nameAr = (e as dynamic).nameAr;
          if (nameAr != null) {
            displayName = isArabic ? nameAr.toString() : e.name.toString();
          } else {
            displayName = e.name.toString();
          }
        } catch (_) {
          displayName = e.name.toString();
        }
        
        return DropdownItem(
          value: e.id.toString(),
          label: displayName,
        );
      }).toList();
    }

    return [];
  }

  @override
  Widget build(BuildContext context) {
    final items = _normalizeItems();

    return DropdownButtonFormField<String>(
      isExpanded: true,
      dropdownColor: AppColors.white,
      borderRadius: BorderRadius.circular(12.r),
      menuMaxHeight: 300.h,

      style: AppTextStyles.getRegularStyle(color: AppColors.black500),
      value: items.any((e) => e.value == _currentValue)
          ? _currentValue
          : null,
      selectedItemBuilder: (BuildContext context) {
        return items.map<Widget>((DropdownItem item) {
          return Text(
            item.label,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: AppTextStyles.getRegularStyle(color: AppColors.black500),
          );
        }).toList();
      },
      onChanged: widget.readOnly || items.isEmpty
          ? null
          : (value) {
        if (value != null) {
          setState(() => _currentValue = value);
          widget.onChanged(value);
        }
      },
      validator: widget.validator,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hintText,
        hintStyle: AppTextStyles.getRegularStyle(color: AppColors.gray600,),
        labelStyle: AppTextStyles.getRegularStyle(color: AppColors.gray600,),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        filled: widget.filled,
        fillColor: widget.fillColor ?? AppColors.white,
        border: widget.outlineInputBorder ?? AppBorders.defaultBorder(),
        enabledBorder: widget.outlineInputBorder ?? AppBorders.defaultBorder(),
        focusedBorder: widget.outlineInputBorder ?? AppBorders.defaultBorder(),
        disabledBorder: widget.outlineInputBorder ?? AppBorders.defaultBorder(),
        errorBorder: widget.errorInputBorder ?? AppBorders.errorBorder(),
      ),
      items: items
          .map(
            (e) => DropdownMenuItem<String>(
          value: e.value,
          child: Text(
            e.label,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      )
          .toList(),
    );
  }
}

class DropdownItem {
  final String value;
  final String label;

  DropdownItem({
    required this.value,
    required this.label,
  });
}
