import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/pdf_model.dart';
import 'package:levelup/app/modules/read_doc/controllers/read_doc_controller.dart';
import 'package:levelup/app/modules/read_doc/views/pdfViewPage.dart';

class PdfListTile extends StatelessWidget {
  final PdfModel pdfModel;
  final ReadDocController controller = Get.find();

  PdfListTile({super.key, required this.pdfModel});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Card(
        elevation: 2,
        child: InkWell(
          onTap: () {
            Get.to(() => PdfViewPage(url: pdfModel.url, title: pdfModel.name));
          },
          child: ListTile(
            leading: FancyShimmerImage(
              height: size.width * 0.15,
              width: size.width * 0.15,
              errorWidget: const Icon(
                Icons.dangerous,
                color: Colors.red,
                size: 28,
              ),
              imageUrl: "https://techterms.com/img/lg/pdf_109.png",
              boxFit: BoxFit.fill,
            ),
            title: Text(pdfModel.name),
          ),
        ),
      ),
    );
  }
}
