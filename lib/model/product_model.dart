class ProductModel {
  final int id;
  final String image;
  final String name;
  final String currency;
  final String unit;
  final bool wishlisted;
  final bool rfqStatus;
  final int cartCount;
  final int futureCartCount;
  final bool hasStock;
  final String price;
  final String actualPrice;
  final String offer;
  final List<dynamic> offerPrices;

  ProductModel({
    required this.id,
    required this.image,
    required this.name,
    required this.currency,
    required this.unit,
    required this.wishlisted,
    required this.rfqStatus,
    required this.cartCount,
    required this.futureCartCount,
    required this.hasStock,
    required this.price,
    required this.actualPrice,
    required this.offer,
    required this.offerPrices,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      name: json['name'] ?? '',
      currency: json['currency'] ?? '',
      unit: json['unit'] ?? '',
      wishlisted: json['wishlisted'] ?? false,
      rfqStatus: json['rfq_status'] ?? false,
      cartCount: json['cart_count'] ?? 0,
      futureCartCount: json['future_cart_count'] ?? 0,
      hasStock: json['has_stock'] ?? false,
      price: json['price'] ?? '',
      actualPrice: json['actual_price'] ?? '',
      offer: json['offer'] ?? '',
      offerPrices: json['offer_prices'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'currency': currency,
      'unit': unit,
      'wishlisted': wishlisted,
      'rfq_status': rfqStatus,
      'cart_count': cartCount,
      'future_cart_count': futureCartCount,
      'has_stock': hasStock,
      'price': price,
      'actual_price': actualPrice,
      'offer': offer,
      'offer_prices': offerPrices,
    };
  }
}

class CarouselItemModel {
  final int id;
  final String image;
  final String type;

  CarouselItemModel({
    required this.id,
    required this.image,
    required this.type,
  });

  factory CarouselItemModel.fromJson(Map<String, dynamic> json) {
    return CarouselItemModel(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      type: json['type'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'type': type,
    };
  }
}

class BrandModel {
  final int id;
  final String name;
  final String image;

  BrandModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
    };
  }
}

class CategoryModel {
  final int id;
  final String name;
  final String image;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
    };
  }
}

class BannerModel {
  final int id;
  final String image;
  final String type;

  BannerModel({
    required this.id,
    required this.image,
    required this.type,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      type: json['type'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'type': type,
    };
  }
}

class CollectionModel {
  final int collectionId;
  final String name;
  final List<ProductModel> products;

  CollectionModel({
    required this.collectionId,
    required this.name,
    required this.products,
  });

  factory CollectionModel.fromJson(Map<String, dynamic> json) {
    return CollectionModel(
      collectionId: json['collection_id'] ?? 0,
      name: json['name'] ?? '',
      products: (json['products'] as List<dynamic>?)
              ?.map((product) => ProductModel.fromJson(product))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'collection_id': collectionId,
      'name': name,
      'products': products.map((product) => product.toJson()).toList(),
    };
  }
}

class HomeFieldModel {
  final String type;
  final List<CarouselItemModel>? carouselItems;
  final List<BrandModel>? brands;
  final List<CategoryModel>? categories;
  final String? rfqImage;
  final CollectionModel? collection;
  final String? futureOrderImage;
  final List<BannerModel>? banners;
  final BannerModel? banner;

  HomeFieldModel({
    required this.type,
    this.carouselItems,
    this.brands,
    this.categories,
    this.rfqImage,
    this.collection,
    this.futureOrderImage,
    this.banners,
    this.banner,
  });

  @override
  String toString() {
    return 'HomeFieldModel(type: $type, carouselItems: $carouselItems, brands: $brands, categories: $categories, rfqImage: $rfqImage, collection: $collection, futureOrderImage: $futureOrderImage, banners: $banners, banner: $banner)';
  }

  factory HomeFieldModel.fromJson(Map<String, dynamic> json) {
    return HomeFieldModel(
      type: json['type'] ?? '',
      carouselItems: json['carousel_items'] != null
          ? (json['carousel_items'] as List<dynamic>)
              .map((item) => CarouselItemModel.fromJson(item))
              .toList()
          : null,
      brands: json['brands'] != null
          ? (json['brands'] as List<dynamic>)
              .map((brand) => BrandModel.fromJson(brand))
              .toList()
          : null,
      categories: json['categories'] != null
          ? (json['categories'] as List<dynamic>)
              .map((category) => CategoryModel.fromJson(category))
              .toList()
          : null,
      rfqImage: json['image'],
      collection:
          json['collection_id'] != null ? CollectionModel.fromJson(json) : null,
      futureOrderImage: json['image'],
      banners: json['banners'] != null
          ? (json['banners'] as List<dynamic>)
              .map((banner) => BannerModel.fromJson(banner))
              .toList()
          : null,
      banner:
          json['banner'] != null ? BannerModel.fromJson(json['banner']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {'type': type};

    if (carouselItems != null) {
      data['carousel_items'] =
          carouselItems!.map((item) => item.toJson()).toList();
    }
    if (brands != null) {
      data['brands'] = brands!.map((brand) => brand.toJson()).toList();
    }
    if (categories != null) {
      data['categories'] =
          categories!.map((category) => category.toJson()).toList();
    }
    if (rfqImage != null) {
      data['image'] = rfqImage;
    }
    if (collection != null) {
      data.addAll(collection!.toJson());
    }
    if (futureOrderImage != null) {
      data['image'] = futureOrderImage;
    }
    if (banners != null) {
      data['banners'] = banners!.map((banner) => banner.toJson()).toList();
    }
    if (banner != null) {
      data['banner'] = banner!.toJson();
    }

    return data;
  }
}

class HomeResponseModel {
  final int errorCode;
  final String message;
  final List<HomeFieldModel> homeFields;
  final int notificationCount;

  HomeResponseModel({
    required this.errorCode,
    required this.message,
    required this.homeFields,
    required this.notificationCount,
  });

  factory HomeResponseModel.fromJson(Map<String, dynamic> json) {
    return HomeResponseModel(
      errorCode: json['error_code'] ?? 0,
      message: json['message'] ?? '',
      homeFields: (json['data']['home_fields'] as List<dynamic>?)
              ?.map((field) => HomeFieldModel.fromJson(field))
              .toList() ??
          [],
      notificationCount: json['data']['notification_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'error_code': errorCode,
      'message': message,
      'data': {
        'home_fields': homeFields.map((field) => field.toJson()).toList(),
        'notification_count': notificationCount,
      },
    };
  }
}
