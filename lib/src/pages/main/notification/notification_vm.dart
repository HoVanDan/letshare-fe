import 'package:letshare/src/services/remote/code_error.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/models/notify_model.dart';

class NotificationVM extends BaseViewModel {
  int pageSize = AppConstants.pageSizeDefault;
  PagingState<int, NotifyModel> pagingState = PagingState();

  @override
  void onInit() {}

  @override
  void dispose() {
    pagingState = PagingState();
    super.dispose();
  }

  Future<void> onRefresh() async {
    pagingState = pagingState.reset();
    notifyListeners();
  }

  Future<void> getNotifications() async {
    pagingState = pagingState.copyWith(isLoading: true);
    final pageKey = (pagingState.keys?.last ?? 0) + 1;
    api.notifyService
        ?.getNotifications(page: pageKey, perPage: pageSize)
        .then((response) {
          if (response.success) {
            final data = response.data ?? [];

            final isLastPage = data.length < pageSize;
            pagingState = pagingState.copyWith(
              pages: <List<NotifyModel>>[...?pagingState.pages, data],
              keys: <int>[...?pagingState.keys, pageKey],
              hasNextPage: !isLastPage,
              isLoading: false,
            );
            notifyListeners();
          }
        })
        .catchError((onError) {
          pagingState = pagingState.copyWith(isLoading: false, error: onError);
          notifyListeners();
        });
  }

  Future<void> postMarkAsRead(String id) async {
    final items = pagingState.items;
    final index = items?.indexWhere((e) => e.id == id);
    if (index != null && index >= 0 && items?[index].readAt == null) {
      api.notifyService
          ?.markAsRead(id)
          .then((response) {
            if (response.success) {
              items?[index].readAt = DateTime.now();
              pagingState = pagingState.copyWith(pages: [items ?? []]);
              notifyListeners();
            }
          })
          .catchError((onError) {
            final message = onError.message as String;
            showError(message.toLang ?? message);
          });
    }
  }
}
