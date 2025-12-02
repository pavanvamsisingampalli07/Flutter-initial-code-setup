
import 'package:flutter/material.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/border_radius.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/colors.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/edge_insets.dart';
import 'package:flutter_initial_code_setup/src/utils/presentation/sized_boxes.dart';

enum FlutterInitialSetupBannerTypes {
  ERROR,
  INFO,
  WARNING,
}

Map<FlutterInitialSetupBannerTypes, dynamic> hwlBannerTypes = {
  FlutterInitialSetupBannerTypes.ERROR: {
    'foregroundColor': FlutterInitialCodeSetupColors.RED,
    'color': FlutterInitialCodeSetupColors.LIGHT_RED,
    'icon': Icons.error,
  },
  FlutterInitialSetupBannerTypes.INFO: {
    'foregroundColor': FlutterInitialCodeSetupColors.PRIMARY,
    'color': FlutterInitialCodeSetupColors.LIGHT_BLUE,
    'icon': Icons.info,
  },
  FlutterInitialSetupBannerTypes.WARNING: {
    'foregroundColor': FlutterInitialCodeSetupColors.YELLOW,
    'color': FlutterInitialCodeSetupColors.LIGHT_YELLOW,
    'icon': Icons.warning,
  },
};

class HWLBanner extends StatefulWidget {
  final String label;
  final FlutterInitialSetupBannerTypes type;
  final String? actionLabel;
  final void Function()? actionOnPress;
  final bool? isMini;

  const HWLBanner({
    Key? key,
    required this.label,
    this.actionLabel,
    this.actionOnPress,
    this.isMini = false,
    this.type = FlutterInitialSetupBannerTypes.INFO,
  }) : super(key: key);

  @override
  _HWLBannerState createState() => _HWLBannerState();
}

class _HWLBannerState extends State<HWLBanner> {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          FlutterInitialCodeSetupBorderRadius.CIRCULAR_14,
        ),
      ),
      color: hwlBannerTypes[widget.type]['color'],
      child: Container(
        padding: !widget.isMini!
            ? FlutterInitialCodeSetupEdgeInsets.ALL_20
            : FlutterInitialCodeSetupEdgeInsets.HORIZONTAL_20.add(FlutterInitialCodeSetupEdgeInsets.VERTICAL_8),
        child: Row(
          children: [
            Icon(
              hwlBannerTypes[widget.type]['icon'],
              color: hwlBannerTypes[widget.type]['foregroundColor'],
            ),
            FlutterInitialCodeSetupSizedBoxes.WIDTH_10,
            Expanded(
              child: Text(
                widget.label,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: hwlBannerTypes[widget.type]['foregroundColor'],
                    ),
                // overflow: TextOverflow.ellipsis,
              ),
            ),
            if (widget.actionLabel != null)
              InkWell(
                splashColor: hwlBannerTypes[widget.type]['foregroundColor'],
                onTap: widget.actionOnPress,
                child: Container(
                  padding: FlutterInitialCodeSetupEdgeInsets.ALL_6,
                  child: Text(
                    widget.actionLabel?.toUpperCase() ?? '',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
