import '/flutter_flow/flutter_flow_util.dart';
import 'editinventory_page_widget.dart' show EditinventoryPageWidget;
import 'package:flutter/material.dart';

class EditinventoryPageModel extends FlutterFlowModel<EditinventoryPageWidget> {
  ///  Local state fields for this page.

  List<String> sizesListe = [];
  void addToSizesListe(String item) => sizesListe.add(item);
  void removeFromSizesListe(String item) => sizesListe.remove(item);
  void removeAtIndexFromSizesListe(int index) => sizesListe.removeAt(index);
  void insertAtIndexInSizesListe(int index, String item) =>
      sizesListe.insert(index, item);
  void updateSizesListeAtIndex(int index, Function(String) updateFn) =>
      sizesListe[index] = updateFn(sizesListe[index]);

  List<String> colorinput = [];
  void addToColorinput(String item) => colorinput.add(item);
  void removeFromColorinput(String item) => colorinput.remove(item);
  void removeAtIndexFromColorinput(int index) => colorinput.removeAt(index);
  void insertAtIndexInColorinput(int index, String item) =>
      colorinput.insert(index, item);
  void updateColorinputAtIndex(int index, Function(String) updateFn) =>
      colorinput[index] = updateFn(colorinput[index]);

  List<String> imageslist = [];
  void addToImageslist(String item) => imageslist.add(item);
  void removeFromImageslist(String item) => imageslist.remove(item);
  void removeAtIndexFromImageslist(int index) => imageslist.removeAt(index);
  void insertAtIndexInImageslist(int index, String item) =>
      imageslist.insert(index, item);
  void updateImageslistAtIndex(int index, Function(String) updateFn) =>
      imageslist[index] = updateFn(imageslist[index]);

  List<String> tagslist = [];
  void addToTagslist(String item) => tagslist.add(item);
  void removeFromTagslist(String item) => tagslist.remove(item);
  void removeAtIndexFromTagslist(int index) => tagslist.removeAt(index);
  void insertAtIndexInTagslist(int index, String item) =>
      tagslist.insert(index, item);
  void updateTagslistAtIndex(int index, Function(String) updateFn) =>
      tagslist[index] = updateFn(tagslist[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for Name_article widget.
  FocusNode? nameArticleFocusNode;
  TextEditingController? nameArticleTextController;
  String? Function(BuildContext, String?)? nameArticleTextControllerValidator;
  // State field(s) for PA widget.
  FocusNode? paFocusNode;
  TextEditingController? paTextController;
  String? Function(BuildContext, String?)? paTextControllerValidator;
  // State field(s) for PV widget.
  FocusNode? pvFocusNode;
  TextEditingController? pvTextController;
  String? Function(BuildContext, String?)? pvTextControllerValidator;
  // State field(s) for colorinput widget.
  FocusNode? colorinputFocusNode;
  TextEditingController? colorinputTextController;
  String? Function(BuildContext, String?)? colorinputTextControllerValidator;
  // State field(s) for sizeinput widget.
  FocusNode? sizeinputFocusNode;
  TextEditingController? sizeinputTextController;
  String? Function(BuildContext, String?)? sizeinputTextControllerValidator;
  // State field(s) for tagsinput widget.
  FocusNode? tagsinputFocusNode;
  TextEditingController? tagsinputTextController;
  String? Function(BuildContext, String?)? tagsinputTextControllerValidator;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameArticleFocusNode?.dispose();
    nameArticleTextController?.dispose();

    paFocusNode?.dispose();
    paTextController?.dispose();

    pvFocusNode?.dispose();
    pvTextController?.dispose();

    colorinputFocusNode?.dispose();
    colorinputTextController?.dispose();

    sizeinputFocusNode?.dispose();
    sizeinputTextController?.dispose();

    tagsinputFocusNode?.dispose();
    tagsinputTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
