import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'checkout_page_o_k_widget.dart' show CheckoutPageOKWidget;
import 'package:flutter/material.dart';

class CheckoutPageOKModel extends FlutterFlowModel<CheckoutPageOKWidget> {
  ///  Local state fields for this page.

  bool payerRead = false;

  double? tva = 1.0;

  double? livraison = 2.0;

  AdressesRecord? adress;

  ///  State fields for stateful widgets in this page.

  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for note_delivery widget.
  FocusNode? noteDeliveryFocusNode;
  TextEditingController? noteDeliveryTextController;
  String? Function(BuildContext, String?)? noteDeliveryTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  OrdersRecord? orderRef;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    noteDeliveryFocusNode?.dispose();
    noteDeliveryTextController?.dispose();
  }
}
