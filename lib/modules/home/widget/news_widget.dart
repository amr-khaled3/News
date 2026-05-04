import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/core/extensions/extension.dart';

import '../../../core/apis/models/news_response.dart';

class NewWidget extends StatelessWidget {
  const NewWidget({
    super.key,
    required this.article,
  });

  final Articles article;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.0),
      margin: EdgeInsets.symmetric(vertical: 6.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.appTheme.colorScheme.secondary,
        ),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              height: 190,
              width: double.infinity,
              fit: BoxFit.cover,
              imageUrl:article.urlToImage,
              placeholder: (context, placeholder) => Center(child: CircularProgressIndicator(color: Colors.deepPurple,)),
              errorWidget: (context, error, stackTrace) {
                return SizedBox(
                  height: 190,
                  child: Icon(
                    Icons.error_outline,
                    color: Colors.deepPurple,
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            article.title ?? "",
            style: context.appTextTheme.bodySmall,
          ),
          SizedBox(height: 8.0),
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Text(
                article.author ?? "",
                style: context.appTextTheme.labelSmall,
              ),
              Text(
                (article.publishedAt ?? "").substring(
                  0,
                  10,
                ),
                style: context.appTextTheme.labelSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}