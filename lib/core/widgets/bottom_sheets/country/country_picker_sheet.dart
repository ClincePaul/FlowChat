import 'package:country_picker/country_picker.dart';
import 'package:flowchat/core/constants/image_urls.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/app_bottom_sheet.dart';
import 'package:flowchat/core/widgets/bottom_sheets/base/bottom_sheet_drag_handle.dart';
import 'package:flowchat/core/widgets/states/empty_state.dart';
import 'package:flowchat/core/widgets/text_fields/primary_text_field.dart';
import 'package:flowchat/features/auth/presentation/providers/profile_provider.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CountryPickerSheet extends ConsumerStatefulWidget {
  const CountryPickerSheet({super.key});

  @override
  ConsumerState<CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends ConsumerState<CountryPickerSheet> {

@override
void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    final list = CountryService().getAll();
    ref.read(profileViewModelProvider.notifier)
        .setCountries(list);
  });
}
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileViewModelProvider);
    return AppBottomSheet(
      child: Column(
        children: [
          const BottomSheetDragHandle(),
          const SizedBox(height: AppSpacing.xs),
          PrimaryTextField(
            hintText: tr(context, 'search_country_hint'),
            //onChanged: _search,
            onChanged: (value) {
              ref.read(profileViewModelProvider.notifier).searchCountry(value);
            },
            prefixIcon: Icons.search,
            borderRadius: AppRadius.xl,
            suffixIcon: Icons.map,//MdiIcons.earth,
            bgColor: AppThemeColors.countryPickertextFieldBgColor(context),
            
          ),

          const SizedBox(height: AppSpacing.md),

          /// 🔹 List
          Expanded(
            child: Material(
              color: Colors.transparent,
              child: state.countries.isEmpty
                  ? EmptyState(
                      title:tr(context, "empty_no_data_title"),
                      description: tr(context, "empty_no_data_sub"),
                      titleFontSize:13.5,
                      descriptionFontSize: 12.5,
                    )
                  : ListView.builder(
                      itemCount: state.countries.length,
                      itemBuilder: (context, index) {
                        final country = state.countries[index];
            
                        return ListTile(
                          contentPadding: AppPadding.horizontalsm,
                          leading: CircleAvatar(
                            radius: AppRadius.lg,
                            backgroundColor: AppThemeColors.appBottomSheetBgColor(context),
                            child: ClipOval(
                              child: Image.network(
                                ImageUrls.flag(country.countryCode),
                                width: 40,
                                height: 40,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.flag,
                                    size: 10,
                                    color: Colors.grey,
                                  );
                                },
                              ),
                            ),
                          ),
                          title: Text(
                            country.name,
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.normal),
                          ),
                          trailing: Text(
                            "+${country.phoneCode}",
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(fontWeight: FontWeight.normal),
                          ),
                          onTap: () {
                            ref
                                .read(profileViewModelProvider.notifier)
                                .updateCountryCode("+${country.phoneCode}");
            
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
