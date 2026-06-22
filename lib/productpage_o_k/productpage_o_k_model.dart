import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'productpage_o_k_widget.dart' show ProductpageOKWidget;
import 'package:flutter/material.dart';

class ProductpageOKModel extends FlutterFlowModel<ProductpageOKWidget> {
  ///  Local state fields for this page.

  int? productQty = 1;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for colour widget.
  String? colourValue;
  FormFieldController<String>? colourValueController;
  // State field(s) for size widget.
  String? sizeValue;
  FormFieldController<String>? sizeValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
