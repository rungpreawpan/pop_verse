import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/constant/view_state.dart';
import 'package:tpop_platform/views/subscription/components/empty_view.dart';
import 'package:tpop_platform/views/subscription/components/error_view.dart';
import 'package:tpop_platform/views/subscription/components/history_card.dart';
import 'package:tpop_platform/views/subscription/components/skeleton_loading.dart';
import 'package:tpop_platform/views/subscription/controller/history_controller.dart';
import 'package:tpop_platform/widgets/custom_back_button.dart';
import 'package:tpop_platform/widgets/custom_text.dart';
import 'package:tpop_platform/widgets/refresh_button.dart';

class PurchaseHistoryPage extends StatefulWidget {
  const PurchaseHistoryPage({super.key});

  @override
  State<PurchaseHistoryPage> createState() => PurchaseHistoryPageState();
}

class PurchaseHistoryPageState extends State<PurchaseHistoryPage>
    with TickerProviderStateMixin {
  late final HistoryController _historyController;
  late final List<AnimationController> _itemControllers;
  late final List<Animation<double>> _itemAnimations;
  Worker? _stateWorker;

  static const int _maxAnimated = 10;

  @override
  void initState() {
    super.initState();
    _historyController = Get.find<HistoryController>();

    _itemControllers = List.generate(
      _maxAnimated,
      (i) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 450),
      ),
    );
    _itemAnimations = _itemControllers
        .map((c) => CurvedAnimation(parent: c, curve: Curves.easeOutCubic))
        .toList();

    _stateWorker = ever(_historyController.state, (ViewState s) {
      if (mounted && s == ViewState.success) _startStagger();
    });

    if (_historyController.state.value == ViewState.success) _startStagger();
  }

  void _startStagger() {
    for (var c in _itemControllers) {
      c.reset();
    }
    for (int i = 0; i < _itemControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 60 * i), () {
        if (mounted) _itemControllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    _stateWorker?.dispose();
    for (var c in _itemControllers) {
      c.dispose();
    }
    super.dispose();
  }

  Animation<double> _animFor(int globalIndex) {
    return _itemAnimations[globalIndex.clamp(0, _maxAnimated - 1)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CustomBackButton(),
        title: CustomText(
          'my_subscriptions'.tr,
          variant: TextVariant.headline,
          fontSize: 22.0,
          fontWeight: FontWeight.w700,
        ),
        actions: [
          RefreshButton(onRefresh: _historyController.fetchSubscriptions),
        ],
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: SafeArea(
          child: Obx(() => _buildBody()),
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_historyController.state.value) {
      case ViewState.loading:
        return const SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: HistorySkeletonList(count: 4),
        );
      case ViewState.error:
        return ErrorView(
          isPackagePage: false,
          onRetry: _historyController.fetchSubscriptions,
        );
      case ViewState.empty:
        return EmptyView();
      case ViewState.success:
        return _buildContent();
    }
  }

  Widget _buildContent() {
    final active = _historyController.activeSubscriptions;
    final expired = _historyController.expiredSubscriptions;

    int globalIndex = 0;

    return ListView(
      padding: const EdgeInsets.only(top: 4.0, bottom: 32.0),
      children: [
        if (active.isNotEmpty) ...[
          SectionHeader(
            title: 'active_subscription'.tr,
            icon: Icons.check_circle_rounded,
            iconColor: AppColors.success,
            count: active.length,
          ),
          ...active.map((sub) {
            final anim = _animFor(globalIndex++);
            return HistoryCard(subscription: sub, animation: anim);
          }),
          const SizedBox(height: 8.0),
        ],
        if (expired.isNotEmpty) ...[
          SectionHeader(
            title: 'expired_subscriptions'.tr,
            icon: Icons.history_rounded,
            iconColor: AppColors.textHint,
            count: expired.length,
          ),
          ...expired.map((sub) {
            final anim = _animFor(globalIndex++);
            return HistoryCard(subscription: sub, animation: anim);
          }),
        ],
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final int count;

  const SectionHeader({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 10.0),
      child: Row(
        children: [
          Icon(icon, size: 18.0, color: iconColor),
          const SizedBox(width: 8.0),
          CustomText(
            title,
            variant: TextVariant.title,
            fontSize: 15.0,
            fontWeight: FontWeight.w700,
          ),
          const SizedBox(width: 8.0),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: CustomText(
              count.toString(),
              color: iconColor,
              fontSize: 12.0,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}