import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'searchadmin_o_k_widget.dart' show SearchadminOKWidget;
import 'package:flutter/material.dart';

class SearchadminOKModel extends FlutterFlowModel<SearchadminOKWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for barrederecherche widget.
  FocusNode? barrederechercheFocusNode;
  TextEditingController? barrederechercheTextController;
  String? Function(BuildContext, String?)?
      barrederechercheTextControllerValidator;
  List<InventoryRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    barrederechercheFocusNode?.dispose();
    barrederechercheTextController?.dispose();
  }
}
