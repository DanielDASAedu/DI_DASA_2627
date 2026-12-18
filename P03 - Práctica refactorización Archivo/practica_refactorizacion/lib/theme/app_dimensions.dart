abstract class PrimitiveDimensions {
  static const double d150 = 6.0;
  static const double d200 = 8.0;
  static const double d250 = 10.0;
  static const double d300 = 12.0;
  static const double d350 = 14.0;
  static const double d375 = 15.0;
  static const double d400 = 16.0;
  static const double d450 = 18.0;
  static const double d500 = 20.0;
  static const double d550 = 22.0;
  static const double d600 = 24.0;
  static const double d650 = 26.0;
  static const double d700 = 28.0;
  static const double d725 = 29.0;
  static const double d1200 = 48.0;
  static const double d1450 = 58.0;
}

abstract class AppMargin {
  static const double cardBottom = PrimitiveDimensions.d300;
}

abstract class AppSpacing {
  static const double xxs = PrimitiveDimensions.d150; // 6.0
  static const double xs  = PrimitiveDimensions.d200; // 8.0
  static const double sm  = PrimitiveDimensions.d250; // 10.0
  static const double md  = PrimitiveDimensions.d300; // 12.0
  static const double lg  = PrimitiveDimensions.d400; // 16.0
  static const double xl  = PrimitiveDimensions.d500; // 20.0
  static const double xxl = PrimitiveDimensions.d550; // 22.0
  static const double x3l = PrimitiveDimensions.d650; // 26.0

  static const double listTileContentPadding = PrimitiveDimensions.d300;
  static const double sliderPadding = PrimitiveDimensions.d500;
  static const double sliderBottomPadding = PrimitiveDimensions.d700;
  static const double bannerPadding = PrimitiveDimensions.d500;
  static const double emptyFavoritesMessagePadding = PrimitiveDimensions.d600;
  static const double horizontalPrimaryButtonPadding = PrimitiveDimensions.d450;
  static const double verticalPrimaryButtonPadding = PrimitiveDimensions.d350;
}

abstract class AppRadius {
  static const double productCard = PrimitiveDimensions.d450;
  static const double productCardListTile = PrimitiveDimensions.d375;
  static const double primaryButton = PrimitiveDimensions.d300;
  static const double bannerBorder = PrimitiveDimensions.d550;
  static const double emptyFavoritesMessageBorder = PrimitiveDimensions.d500;
}

abstract class AppDimension {
  static const double productWidth = PrimitiveDimensions.d1450;
  static const double productHeight = PrimitiveDimensions.d1450;
  static const double productIconSize = PrimitiveDimensions.d725;
  static const double emptyStateIconSize = PrimitiveDimensions.d1200;
}
