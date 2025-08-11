import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:test_perf/model/product_model.dart';
import 'package:test_perf/ui/common/app_colors.dart';
import 'package:test_perf/ui/common/ui_helpers.dart';
import 'package:test_perf/ui/common/widgets/celevated_button.dart';
import 'package:test_perf/ui/common/widgets/ctext_field.dart';
import 'package:test_perf/ui/views/home/widgets/product_list.dart';

import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({Key? key}) : super(key: key);

  @override
  void onViewModelReady(HomeViewModel viewModel) {
    // TODO: implement onViewModelReady
    super.onViewModelReady(viewModel);
    viewModel.getHome();
  }

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, _) {
    final product = viewModel.homeResponseModel?.homeFields;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '9:41',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                          ),
                        ),
                        verticalSpace(8),
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 24,
                              color: textPrimary,
                            ),
                            children: [
                              TextSpan(text: 'Welcome, '),
                              TextSpan(
                                text: 'James!',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                        color: inputBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: CTextField(
                      hintText: 'Search...',
                      onSubmitted: (value) {},
                    ),
                  ),
                  horizontalSpaceSmall,
                  CElevatedButton(text: 'Scan Here', onPressed: () {}),
                ],
              ),

              verticalSpace(20),
              Expanded(
                child: ListView.builder(
                  itemCount: product?.length ?? 0,
                  itemBuilder: (context, index) {
                    final item = product?[index];
                    return _buildFieldWidget(item!);
                  },
                ),
              ),
              // Hero Banner

              verticalSpace(30),
            ],
          ),
        ),
      ),
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();

  Widget _buildFieldWidget(HomeFieldModel field) {
    switch (field.type) {
      case 'carousel':
        return _buildCarousel(field.carouselItems!);
      case 'brands':
        return _buildBrandCard(field.brands!);
      case 'category':
        return _buildCategoryCard(field.categories!);
      case 'collection':
        return ProductList(product: field.collection?.products ?? []);
      case 'rfq':
        return _bannerAndFutureCards(field.rfqImage ?? '');
      case 'future-order':
        return _bannerAndFutureCards(field.futureOrderImage ?? '');
      case 'banner':
        return _bannerAndFutureCards(field.banner?.image ?? '');
      case 'banner-grid':
        return _gridBanner(field.banners ?? []);

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _gridBanner(List<BannerModel> banners) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.5,
      ),
      itemCount: banners.length,
      itemBuilder: (context, index) {
        final item = banners[index];
        return Container(
          width: double.infinity,
          height: 120,
          decoration: const BoxDecoration(
            color: cardBackground,
          ),
          child: CachedNetworkImage(
            imageUrl: item.image ?? '',
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'View All',
            style: TextStyle(
              color: primaryPink,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarousel(List<CarouselItemModel> carousel) {
    return SizedBox(
      height: 160,
      child: PageView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: carousel.length,
        itemBuilder: (context, index) {
          final item = carousel[index];
          return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl: item.image ?? '',
              fit: BoxFit.cover,
            ),
          );
        },
      ),
    );
  }

  Widget _bannerAndFutureCards(String url) {
    return SizedBox(
      height: 200,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: CachedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildBrandCard(List<BrandModel> brands) {
    return Column(
      children: [
        _buildSectionHeader('Shop By Brands'),
        verticalSpaceSmall,
        SizedBox(
          height: 180,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: brands.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final item = brands[index];
              return Container(
                margin: const EdgeInsets.only(right: 16),
                width: 120,
                height: 100,
                decoration: BoxDecoration(
                  color: cardBackground,
                  border: Border.all(color: borderLight),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    CachedNetworkImage(
                      imageUrl: item.image ?? '',
                      fit: BoxFit.cover,
                    ),
                    verticalSpace(8),
                    Text(
                      item.name ?? '',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(List<CategoryModel> categories) {
    return Column(
      children: [
        _buildSectionHeader('Our Categories'),
        verticalSpaceSmall,
        SizedBox(
          height: 180,
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final item = categories[index];
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.primaries[index % Colors.primaries.length]
                            .shade100,
                      ),
                      child: CachedNetworkImage(
                        imageUrl: item.image ?? '',
                        fit: BoxFit.cover,
                      ),
                    ),
                    verticalSpace(8),
                    Text(
                      item.name ?? '',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
