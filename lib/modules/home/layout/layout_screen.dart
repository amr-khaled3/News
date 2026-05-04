import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/core/apis/api_manager.dart';
import 'package:news/core/constants/category_data.dart';
import 'package:news/core/extensions/extension.dart';
import 'package:news/core/theme/app_colors.dart';
import 'package:news/modules/home/cubit/cubit.dart';
import 'package:news/modules/home/cubit/state.dart';
import 'package:news/modules/home/view_model/home_view_model.dart';
import 'package:news/modules/home/widget/category_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'news_screen.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   viewModel = HomeViewModel();
  // }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsCubit(),
      child: BlocBuilder<NewsCubit, NewsState>(builder: (context, state) {
        var cubit = context.watch<NewsCubit>();
        return Scaffold(
          // drawerScrimColor: AppColors.lightColor,
            drawer: Drawer(
              backgroundColor: context.appTheme.primaryColor,
              child: Column(
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(
                      color: context.appTheme.colorScheme.secondary,
                    ),
                    child: Center(
                      child: Text("News", style: context.appTextTheme.bodyLarge),
                    ),
                  ),
                  ListTile(
                    leading: SvgPicture.asset("assets/icons/Home.svg"),
                    title: Text(
                      "Go to home",
                      style: context.appTextTheme.labelMedium,
                    ),
                    trailing: IconButton(
                      onPressed: (){
                        Navigator.pop(context);
                        cubit.setCategoryNull();
                      },
                      icon: Icon( Icons.arrow_forward_ios,),
                      color: context.appTheme.colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
            appBar: AppBar(
              title: Text(cubit.selectedCategory?.name ?? "Home", style: context.appTextTheme.titleLarge),
              actions: [Icon(Icons.search)],
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: cubit.selectedCategory == null
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Good Morning\nHere is Some News For You",
                    style: context.appTextTheme.labelLarge,
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: CategoryData.categories.length,
                      itemBuilder: (context, index) => CategoryWidget(
                        categoryData: CategoryData.categories[index],
                        isLeft: ((index & 1) == 1),
                        onNavigate: cubit.onSelectedCategory,
                      ),
                    ),
                  ),
                ],
              )
                  : NewsScreen(),
            )
        );
      }),
    );
  }
}
