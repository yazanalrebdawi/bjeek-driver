import 'package:cached_network_image/cached_network_image.dart';
import 'package:driver_app/src/core/domain/api/api_urls.dart';
import 'package:driver_app/src/core/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomCashedImage extends StatelessWidget{
  String url;
  CustomCashedImage({super.key,required this.url});

  @override
  Widget build(BuildContext context) {
   return CachedNetworkImage(
     imageUrl: "${ApiUrls.documentService}/$url",
     fit: BoxFit.cover,
     placeholder: (context, url) => const Center(
       child: CircularProgressIndicator(color: AppColors.primary500,),
     ),
     errorWidget: (context, url, error) => const Icon(Icons.broken_image),
   );

  }

}