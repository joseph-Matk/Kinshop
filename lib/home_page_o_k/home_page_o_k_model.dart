import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_page_o_k_widget.dart' show HomePageOKWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomePageOKModel extends FlutterFlowModel<HomePageOKWidget> {
  ///  Local state fields for this page.

  bool? waitconnexion;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
