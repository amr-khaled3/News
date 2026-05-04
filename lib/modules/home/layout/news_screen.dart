import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/core/extensions/extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/modules/home/cubit/cubit.dart';
import 'package:news/modules/home/cubit/state.dart';
import 'package:provider/provider.dart';

import '../widget/news_widget.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late NewsCubit cubit;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      cubit.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    cubit = context.watch<NewsCubit>();
    return Column(
      children: [
        BlocBuilder<NewsCubit, NewsState>(
          buildWhen: (previous, current) {
            return current is GetSourceSuccessState ||
                current is GetSourceLoadingState ||
                current is GetSourceErrorState;
          },
          builder: (context, state) {
            if (state is GetSourceLoadingState) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.deepPurple),
              );
            } else if (state is GetSourceSuccessState) {
              return DefaultTabController(
                length: cubit.sources.length,
                child: TabBar(
                  onTap: cubit.onSourceTap,
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  unselectedLabelColor: context.appTheme.colorScheme.secondary,
                  labelColor: context.appTheme.colorScheme.secondary,
                  indicatorColor: context.appTheme.colorScheme.secondary,
                  tabAlignment: TabAlignment.start,
                  tabs: cubit.sources
                      .map((e) => Tab(text: e.name ?? ""))
                      .toList(),
                ),
              );
            } else if (state is GetSourceErrorState) {
              return const Text("Error");
            } else {
              return const SizedBox();
            }
          },
        ),

        Expanded(
          child: BlocBuilder<NewsCubit, NewsState>(
            buildWhen: (previous, current) {
              return current is GetNewsLoadingState ||
                  current is GetNewsSuccessState ||
                  current is GetNewsErrorState;
            },
            builder: (context, state) {
              if (state is GetNewsLoadingState) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.deepPurple),
                );
              } else if (state is GetNewsSuccessState) {
                return ListView.builder(
                  itemCount: cubit.articles.length,
                  itemBuilder: (context, index) {
                    var article = cubit.articles[index];
                    return NewWidget(article: article);
                  },
                );
              } else if (state is GetNewsErrorState) {
                return const Text("Error");
              } else {
                return const SizedBox();
              }
            },
          ),
        ),
      ],
    );

  }
}
