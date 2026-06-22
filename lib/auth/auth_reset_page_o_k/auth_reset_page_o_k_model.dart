import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'auth_reset_page_o_k_widget.dart' show AuthResetPageOKWidget;
import 'package:flutter/material.dart';

class AuthResetPageOKModel extends FlutterFlowModel<AuthResetPageOKWidget> {
  ///  Local state fields for this page.

  bool? showCode = false;

  bool? showNewcode;

  int? resetStep = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();
  }
}
