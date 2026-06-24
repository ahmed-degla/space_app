import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import '../../core/colors/app_colors.dart';
import '../../core/models/planet_model.dart';
import '../../generated/assets/assets.gen.dart';
import '../../widgets/heading_widget.dart';

part 'units/planet_info_item.dart';

part 'units/app_bar_title.dart';

part 'units/back_leading_button.dart';

part 'units/model_section.dart';

part 'units/details_content.dart';

@RoutePage()
class DetailsView extends StatelessWidget {
  const DetailsView({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: _AppBarTitle(planet: planet),
        leading: _BackLeadingButton(),
      ),
      body: Column(
        children: [
          HeadingWidget(title: planet.title),

          _DetailsContent(planet: planet),
        ],
      ),
    );
  }
}
