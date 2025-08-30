import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:start/core/api_service/network_api_service_http.dart';
import 'package:start/core/constants/app_constants.dart';
import 'package:start/features/Orders/Bloc/bloc/orders_bloc.dart';
import 'package:start/features/Orders/Models/OrdersModel.dart';

class OrdersScreen extends StatefulWidget {
  static const String routeName = '/orders';

  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  late OrdersBloc _ordersBloc;
  bool _ordersLoaded = false;

  Color get shimmerBaseColor => Theme.of(context).brightness == Brightness.dark
      ? Colors.grey[800]!
      : Colors.grey[300]!;

  Color get shimmerHighlightColor =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.grey[700]!
          : Colors.grey[100]!;

  @override
  void initState() {
    super.initState();
    _ordersBloc = OrdersBloc(client: NetworkApiServiceHttp());
  }

  void _handleRefresh() {
    _ordersBloc.add(GetOrdersEvent());
    setState(() {
      _ordersLoaded = false;
    });
  }

  void _showFinishOrderDialog(BuildContext context, Orders order) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return BlocListener<OrdersBloc, OrdersState>(
          listener: (context, state) {
            if (state is FinishOrderSuccess) {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'تم إنهاء الطلب بنجاح',
                    style: TextStyle(fontFamily: AppConstants.primaryFont),
                  ),
                ),
              );
              _ordersBloc.add(GetOrdersEvent());
            }
            if (state is OrdersError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.message,
                    style: TextStyle(fontFamily: AppConstants.primaryFont),
                  ),
                ),
              );
            }
          },
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.cardRadius),
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'إنهاء الطلب',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: AppConstants.primaryFont,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'طلب #${order.id}',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: AppConstants.primaryFont,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'هل أنت متأكد من إنهاء هذا الطلب؟',
                    style: TextStyle(
                      fontFamily: AppConstants.primaryFont,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          'إلغاء',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onBackground,
                            fontFamily: AppConstants.primaryFont,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          _ordersBloc.add(FinishOrdersEvent(id: order.id!));
                        },
                        child: Text(
                          'تأكيد',
                          style: TextStyle(fontFamily: AppConstants.primaryFont),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.colorScheme.onBackground;

    return BlocProvider.value(
      value: _ordersBloc,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: _buildAppBar(context, textColor),
        body: _buildBody(context, textColor),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context, Color textColor) {
    return AppBar(
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
      elevation: 0,
      title: Text(
        'الطلبات',
        style: TextStyle(
          color: textColor,
          fontFamily: AppConstants.primaryFont,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: _handleRefresh,
          tooltip: 'تحديث',
        ),
      ],
      centerTitle: true,
    );
  }

  Widget _buildBody(BuildContext context, Color textColor) {
    return BlocConsumer<OrdersBloc, OrdersState>(
      listener: (context, state) {
        if (state is GetOrdersSuccess) {
          _ordersLoaded = true;
        }
      },
      builder: (context, state) {
        if (state is OrdersLoading) {
          return _buildShimmerLoader();
        }
        if (state is GetOrdersSuccess) {
          return _buildOrdersListView(state.orders, textColor);
        }
        if (state is OrdersError) {
          return _buildErrorWidget(state.message, textColor);
        }
        // Initial state - load orders
        if (!_ordersLoaded) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _ordersBloc.add(GetOrdersEvent());
          });
        }
        return _buildShimmerLoader();
      },
    );
  }

  Widget _buildOrdersListView(OrdersModel orders, Color textColor) {
    if (orders.orders == null || orders.orders!.isEmpty) {
      return Center(
        child: Text(
          'لا يوجد طلبات حالياً',
          style: TextStyle(
            color: textColor,
            fontFamily: AppConstants.primaryFont,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.sectionPadding),
      itemCount: orders.orders!.length,
      itemBuilder: (context, index) {
        final order = orders.orders![index];
        
        return Container(
          margin: const EdgeInsets.only(bottom: AppConstants.elementSpacing),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(AppConstants.cardRadius),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ExpansionTile(
            leading: Icon(
              Icons.shopping_cart,
              color: Theme.of(context).primaryColor,
            ),
            title: Text(
              'طلب #${order.id}',
              style: TextStyle(
                color: textColor,
                fontFamily: AppConstants.primaryFont,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.person,
                      size: 14,
                      color: textColor.withOpacity(0.7),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'العميل: ${order.customer?.name ?? 'غير معروف'}',
                      style: TextStyle(
                        color: textColor.withOpacity(0.7),
                        fontFamily: AppConstants.primaryFont,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.attach_money,
                      size: 14,
                      color: textColor.withOpacity(0.7),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'السعر الإجمالي: ${order.totalPrice ?? 'N/A'}',
                      style: TextStyle(
                        color: textColor.withOpacity(0.7),
                        fontFamily: AppConstants.primaryFont,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 14,
                      color: textColor.withOpacity(0.7),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'العنوان: ${order.address ?? 'غير محدد'}',
                        style: TextStyle(
                          color: textColor.withOpacity(0.7),
                          fontFamily: AppConstants.primaryFont,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.inventory,
                      size: 14,
                      color: textColor.withOpacity(0.7),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'الحالة: ${order.status ?? 'N/A'}',
                      style: TextStyle(
                        color: textColor.withOpacity(0.7),
                        fontFamily: AppConstants.primaryFont,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            trailing: IconButton(
              icon: Icon(
                Icons.check_circle,
                color: Theme.of(context).primaryColor,
              ),
              onPressed: () => _showFinishOrderDialog(context, order),
            ),
            children: [
              if (order.items != null && order.items!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'العناصر:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          fontFamily: AppConstants.primaryFont,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...order.items!.map((item) => _buildItemWidget(item, textColor)).toList(),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildItemWidget(Items item, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.name ?? 'No Name',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: textColor,
              fontFamily: AppConstants.primaryFont,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'السعر: ${item.price ?? 'N/A'}',
            style: TextStyle(
              color: textColor.withOpacity(0.7),
              fontFamily: AppConstants.primaryFont,
            ),
          ),
          if (item.wood != null && item.wood!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'الخشب: ${item.wood!.map((w) => '${w.woodType} (${w.woodColor})').join(', ')}',
              style: TextStyle(
                color: textColor.withOpacity(0.7),
                fontFamily: AppConstants.primaryFont,
                fontSize: 12,
              ),
            ),
          ],
          if (item.fabric != null && item.fabric!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'القماش: ${item.fabric!.map((f) => '${f.fabricType} (${f.fabricColor})').join(', ')}',
              style: TextStyle(
                color: textColor.withOpacity(0.7),
                fontFamily: AppConstants.primaryFont,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildShimmerLoader() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.sectionPadding),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: shimmerBaseColor,
          highlightColor: shimmerHighlightColor,
          child: Container(
            height: 150,
            margin: const EdgeInsets.only(bottom: AppConstants.elementSpacing),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppConstants.cardRadius),
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorWidget(String message, Color textColor) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            message,
            style: TextStyle(
              color: textColor,
              fontFamily: AppConstants.primaryFont,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _handleRefresh,
            child: Text(
              'إعادة المحاولة',
              style: TextStyle(
                fontFamily: AppConstants.primaryFont,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _ordersBloc.close();
    super.dispose();
  }
}