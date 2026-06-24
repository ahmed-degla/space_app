part of '../view.dart';
class _PlanetInfoItem extends StatelessWidget {
  const _PlanetInfoItem({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child:
        Text("$title : $value",style:  TextStyle(
            color: AppColors.white,
            fontSize: 16,
            height: 1.4,fontWeight: FontWeight.w700
        ),)



    );
  }
}
