import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/feature/home/data/api/home_api.dart';
import 'package:shopping_app/feature/home/data/models/category_response_dto.dart';
import 'package:shopping_app/feature/home/data/models/product_response_dto.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source_imp.dart';
import 'package:shopping_app/feature/home/data/repo/repo/home_repo.dart';
import 'package:shopping_app/feature/home/data/repo/repo/home_repo_imp.dart';
import 'package:shopping_app/feature/home/presentation/view_model/home_cubit.dart';
import 'package:shopping_app/feature/home/presentation/view_model/home_state.dart';
import 'package:shopping_app/feature/home/presentation/widgets/product_item_widget.dart';
import 'package:shopping_app/feature/home/presentation/widgets/tab_container_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeCubit cubit;

  @override
  void initState() {
    super.initState();
    HomeAPi api = HomeAPi();
    HomeDataSource dataSource = HomeDataSourceImp(api);
    HomeRepo repo = HomeRepoImp(dataSource);
    cubit = HomeCubit(repo);
    cubit.getCategories();
    cubit.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),
            Text.rich(
              TextSpan(
                text: 'Hi !,\n',
                style: TextStyle(
                  color: Color(0xff212121),
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
                children: [
                  TextSpan(
                    text: 'Let’s start your shopping',
                    style: TextStyle(
                      color: Color(0xff212121),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Categories",
              style: TextStyle(
                color: Color(0xff212121),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            //! getCategories
            BlocBuilder<HomeCubit, HomeState>(
              bloc: cubit,
              builder: (context, state) {
                if (state is HomeLoadingState) {
                  return Skeletonizer(
                    enabled: true,
                    child: TabContainerWidget(categories: dummyCategories),
                  );
                } else if (state is HomeErrorState) {
                  return Center(child: Text('Error: ${state.message}'));
                } else if (state is HomeSuccessState) {
                  return TabContainerWidget(categories: cubit.categories);
                }
                return SizedBox.shrink();
              },
            ),
            SizedBox(height: 16),

            BlocBuilder<HomeCubit, HomeState>(
              bloc: cubit,
              builder: (context, state) {
                if (state is HomeLoadingState) {
                  return Skeletonizer(
                    enabled: true,
                    child: GridView.builder(
                      shrinkWrap: true, // IMPORTANT
                      physics:
                          NeverScrollableScrollPhysics(), // IMPORTANT: avoid inner scrolling
                      itemCount: dummyProducts.length,
                      padding: EdgeInsets.only(bottom: 16),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 163 / 288,
                        mainAxisSpacing: 18,
                        crossAxisSpacing: 30,
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (context, index) =>
                          ProductItemWidget(product: dummyProducts[index]),
                    ),
                  );
                } else if (state is HomeErrorState) {
                  return Center(child: Text('Error: ${state.message}'));
                } else if (state is HomeSuccessState) {
                  return GridView.builder(
                    shrinkWrap: true, // IMPORTANT
                    physics:
                        NeverScrollableScrollPhysics(), // IMPORTANT: avoid inner scrolling
                    itemCount: cubit.products.length,
                    padding: EdgeInsets.only(bottom: 16),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: 163 / 288,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 30,
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, index) =>
                        ProductItemWidget(product: cubit.products[index]),
                  );
                }
                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}

List<CategoryResponseDto> get dummyCategories =>
    List.generate(10, (index) => CategoryResponseDto(name: "dummy $index"));

List<ProductResponseDto> get dummyProducts => List.generate(
      20,
      (index) => ProductResponseDto(
        images: ['imageTest', 'imageTest', 'imageTest'],
        title: "dummy title",
      ),
    );
