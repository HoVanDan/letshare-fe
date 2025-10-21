import 'package:letshare/src/components/widget/app_circular_progress.dart';
import 'package:letshare/src/components/widget/no_item_found.dart';
import 'package:letshare/src/components/widget/page_error.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PagedBuilder<T> extends PagedChildBuilderDelegate<T> {
  PagedBuilder({
    required VoidCallback onRefresh,
    required super.itemBuilder,
    Widget? noItemsFound,
  }) : super(
         firstPageErrorIndicatorBuilder: (context) {
           return PageError(onRefresh: onRefresh);
         },
         firstPageProgressIndicatorBuilder: (context) {
           return AppCircularProgress(color: AppColor.secondary50);
         },
         newPageProgressIndicatorBuilder: (context) {
           return AppCircularProgress(color: AppColor.secondary50, size: 16.0);
         },
         noItemsFoundIndicatorBuilder: (context) {
           return noItemsFound ?? NoItemFound();
         },
       );
}
