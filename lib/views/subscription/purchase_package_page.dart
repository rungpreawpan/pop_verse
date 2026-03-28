import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/constant/app_routes.dart';
import 'package:tpop_platform/constant/view_state.dart';
import 'package:tpop_platform/views/subscription/components/account_button.dart';
import 'package:tpop_platform/views/subscription/components/empty_view.dart';
import 'package:tpop_platform/views/subscription/components/error_view.dart';
import 'package:tpop_platform/views/subscription/components/language_toggle.dart';
import 'package:tpop_platform/views/subscription/components/purchase_package_dialog.dart';
import 'package:tpop_platform/views/subscription/package_detail_page.dart';
import 'package:tpop_platform/widgets/custom_text.dart';
import 'controller/package_controller.dart';
import 'controller/history_controller.dart';
import 'components/package_card.dart';
import 'components/skeleton_loading.dart';
import 'model/package_model.dart';

class PurchasePackagePage extends StatefulWidget {
  const PurchasePackagePage({super.key});

  @override
  State<PurchasePackagePage> createState() => PurchasePackagePageState();
}

class PurchasePackagePageState extends State<PurchasePackagePage>
    with TickerProviderStateMixin {
  late final PackageController _packageController;
  late final List<AnimationController> _cardControllers;
  late final List<Animation<double>> _cardAnimations;

  String? _purchasingId;
  Worker? _stateWorker;

  static const int _maxCards = 6;

  @override
  void initState() {
    super.initState();
    _packageController = Get.find<PackageController>();

    _cardControllers = List.generate(
      _maxCards,
      (i) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500),
      ),
    );
    _cardAnimations = _cardControllers
        .map((c) => CurvedAnimation(parent: c, curve: Curves.easeOutCubic))
        .toList();

    _stateWorker = ever(_packageController.state, (ViewState s) {
      if (mounted && s == ViewState.success) _startStaggeredAnimation();
    });

    if (_packageController.state.value == ViewState.success) {
      _startStaggeredAnimation();
    }
  }

  void _startStaggeredAnimation() {
    for (var c in _cardControllers) {
      c.reset();
    }
    for (int i = 0; i < _cardControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 80 * i), () {
        if (mounted) _cardControllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    _stateWorker?.dispose();
    for (var c in _cardControllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _onBuyPressed(PackageModel package) async {
    final confirm = await Get.dialog(PurchasePackageDialog(package: package));
    if (confirm != true) return;

    setState(() => _purchasingId = package.id);
    final success = await _packageController.purchasePackage(package);

    if (!mounted) return;
    setState(() => _purchasingId = null);

    if (success) {
      final historyController = Get.find<HistoryController>();
      final historySaved = await historyController.purchasePackage(package);
      if (!historySaved) {
        if (!mounted) return;
        await _showResultDialog(
          isSuccess: false,
          message: historyController.errorMessage.value,
        );
        return;
      }
      if (!mounted) return;
      await _showResultDialog(
        isSuccess: true,
        message: 'purchase_success'.tr,
      );
      if (!mounted) return;
      Get.toNamed(AppRoutes.purchaseHistory);
    } else {
      await _showResultDialog(
        isSuccess: false,
        message: _packageController.errorMessage.value.isNotEmpty
            ? _packageController.errorMessage.value
            : 'purchase_failed'.tr,
      );
    }
  }

  void _openPackageDetail(PackageModel package) {
    Get.to(
      () => PackageDetailPage(
        package: package,
        isLoading: _purchasingId == package.id,
        onBuyPressed: () => _onBuyPressed(package),
      ),
      transition: Transition.rightToLeft,
      duration: const Duration(milliseconds: 280),
    );
  }

  Future<void> _showResultDialog({
    required bool isSuccess,
    required String message,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        title: Row(
          children: [
            Icon(
              isSuccess ? Icons.check_circle_rounded : Icons.error_rounded,
              color: isSuccess ? AppColors.success : AppColors.error,
              size: 24.0,
            ),
            const SizedBox(width: 10.0),
            Expanded(
              child: CustomText(
                isSuccess
                    ? 'purchase_success_title'.tr
                    : 'purchase_failed_title'.tr,
                variant: TextVariant.title,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        content: CustomText(
          message.isNotEmpty ? message : 'purchase_failed'.tr,
          variant: TextVariant.body,
          color: AppColors.textSecondary,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: CustomText(
              'ok'.tr,
              color: isSuccess ? AppColors.success : AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildAppBar(context),
              Expanded(
                child: Obx(() => _buildBody(context)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  'choose_plan'.tr,
                  variant: TextVariant.headline,
                  fontSize: 22.0,
                  fontWeight: FontWeight.w800,
                ),
                CustomText('choose_plan_subtitle'.tr,
                    variant: TextVariant.hint),
              ],
            ),
          ),
          LanguageToggle(),
          const SizedBox(width: 8.0),
          AccountButton(),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    switch (_packageController.state.value) {
      case ViewState.loading:
        return const SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: PackageSkeletonList(count: 3),
        );
      case ViewState.error:
        return ErrorView(onRetry: _packageController.fetchPackages);
      case ViewState.empty:
        return EmptyView();
      case ViewState.success:
        return _buildPackageList(context);
    }
  }

  Widget _buildPackageList(BuildContext context) {
    final packages = _packageController.packages;
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;
        if (isTablet) return _buildGridLayout(packages);
        return _buildListLayout(packages);
      },
    );
  }

  Widget _buildListLayout(List<PackageModel> packages) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8.0, bottom: 32.0),
      itemCount: packages.length,
      itemBuilder: (context, index) {
        final animIdx = index.clamp(0, _maxCards - 1);
        return PackageCard(
          key: ValueKey(packages[index].id),
          package: packages[index],
          animation: _cardAnimations[animIdx],
          isLoading: _purchasingId == packages[index].id,
          onTap: () => _openPackageDetail(packages[index]),
          onBuyPressed: () => _onBuyPressed(packages[index]),
        );
      },
    );
  }

  Widget _buildGridLayout(List<PackageModel> packages) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 32.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.62,
      ),
      itemCount: packages.length,
      itemBuilder: (context, index) {
        final animationIndex = index.clamp(0, _maxCards - 1);

        return PackageCard(
          key: ValueKey(packages[index].id),
          package: packages[index],
          animation: _cardAnimations[animationIndex],
          isLoading: _purchasingId == packages[index].id,
          onTap: () => _openPackageDetail(packages[index]),
          onBuyPressed: () => _onBuyPressed(packages[index]),
        );
      },
    );
  }
}
