import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/app_diagnostic_clipboard_text.dart';
import 'package:fluxer_app/core/constants/external_urls.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/platform/alternate_app_icon_settings.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/premium/plutonium_store_gate.dart';
import 'package:fluxer_app/core/providers/app_runtime_info_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/page.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/guilds/utils/invites/link_navigator.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_nav.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_search_query.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/app_licenses.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/desktop_settings_modal_header.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/settings_sidebar.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_accessibility.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_advanced_settings.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_app_icon_settings.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_applications.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_audio_and_video.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_authorized_apps.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_blocked_users.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_connections.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_default_apps.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_desktop_settings.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_developer_tools.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_gift_inventory.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_language_and_time.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_linked_devices.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_look_and_feel.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_messages_media.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_notifications_settings.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_operator_pass_section.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_plutonium_settings.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_privacy_dashboard.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_profile.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_security_login.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_settings_mobile_profile_nav_item.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_settings_search_field.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_shortcuts.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_theme_colors.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_modal_frame.dart';
import 'package:fluxer_app/features/settings/providers/commerce/operator_pass_settings_provider.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_palette_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_nav.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_utils.dart';
import 'package:fluxer_app/features/settings/utils/sign_out_current_account.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/confirm_user_settings_logout.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/deep_link_scope.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/nav_l10n.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/staff_only_utils.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_section_scroll.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_app/shared/utils/relative_time.dart';

String _userSettingsFooterText(AppRuntimeInfo info, FluxerLocalizations l10n) {
  final int? betaNumber = AppBuildConfig.betaNumber;
  final String environmentLabel = AppBuildConfig.isBeta && betaNumber != null
      ? 'beta $betaNumber'
      : info.environment.name;
  final base =
      'v${info.releaseVersion} (${info.buildNumber})'
      ' • $environmentLabel'
      ' • ${formatPushProviderLabel(info.pushProvider)}';
  if (info.buildTimestamp.isEmpty) {
    return base;
  }
  final builtAt = DateTime.tryParse(info.buildTimestamp);
  if (builtAt == null) {
    return '$base • ${info.buildTimestamp}';
  }
  return '$base • ${relativeTime(builtAt, l10n)}';
}

class UserSettingsModal extends ConsumerStatefulWidget {
  const UserSettingsModal({
    this.openProfileSection = false,
    this.openSecuritySection = false,
    this.initialSection,
    this.initialFieldId,
    this.guildId,
    super.key,
  });

  final bool openProfileSection;
  final bool openSecuritySection;
  final UserSettingsSection? initialSection;
  final String? initialFieldId;
  final String? guildId;

  static Future<void> show(
    BuildContext context, {
    bool openProfileSection = false,
    bool openSecuritySection = false,
    UserSettingsSection? initialSection,
    String? initialFieldId,
    String? guildId,
    bool sectionOnly = false,
  }) {
    final UserSettingsSection? section =
        initialSection == UserSettingsSection.favorites &&
            !ProviderScope.containerOf(
              context,
              listen: false,
            ).read(favoritesEnabledProvider)
        ? null
        : initialSection;
    if (isMobileLayout(context)) {
      if (sectionOnly && section != null) {
        return _showMobileSettingsSection(
          context,
          section: section,
          initialFieldId: initialFieldId,
          presentation: FluxerPageSheetPresentation.root,
        );
      }
      return _showMobileSettings(
        context,
        openProfileSection: openProfileSection,
        openSecuritySection: openSecuritySection,
        initialSection: section,
        initialFieldId: initialFieldId,
        guildId: guildId,
      );
    }

    return showWideSettingsBottomSheet(
      context,
      child: UserSettingsModal(
        openProfileSection: openProfileSection,
        openSecuritySection: openSecuritySection,
        initialSection: section,
        initialFieldId: initialFieldId,
        guildId: guildId,
      ),
    );
  }

  static Future<void> _showMobileSettings(
    BuildContext context, {
    bool openProfileSection = false,
    bool openSecuritySection = false,
    UserSettingsSection? initialSection,
    String? initialFieldId,
    String? guildId,
  }) async {
    await FluxerPageSheet.showScrollable<void>(
      context,
      title: FluxerLocalizations.of(context).userSettingsTitle,
      presentation: FluxerPageSheetPresentation.root,
      builder: (sheetContext, scrollController, close) =>
          _MobileSettingsNavBody(
            onClose: close,
            scrollController: scrollController,
            openProfileSection: openProfileSection,
            openSecuritySection: openSecuritySection,
            initialSection: initialSection,
            initialFieldId: initialFieldId,
            guildId: guildId,
          ),
    );
  }

  @override
  ConsumerState<UserSettingsModal> createState() => _UserSettingsModalState();
}

class _UserSettingsModalState extends ConsumerState<UserSettingsModal>
    with UserSettingsSearchQueryMixin {
  var _selectedIndex = 1;
  final FluxerUnsavedChangesController _unsavedChanges =
      FluxerUnsavedChangesController();
  final FluxerSectionOutlineController _sectionOutline =
      FluxerSectionOutlineController();

  @override
  void dispose() {
    disposeSearchQuery();
    _unsavedChanges.dispose();
    _sectionOutline.dispose();
    super.dispose();
  }

  void _requestClose() {
    Navigator.of(context).maybePop();
  }

  void _selectIndex(int index, {String? fieldId}) {
    if (index != _selectedIndex && _unsavedChanges.blocksNavigation()) {
      return;
    }
    setState(() => _selectedIndex = index);
    _scheduleFieldScroll(fieldId);
  }

  @override
  void initState() {
    super.initState();
    final bool showBilling = userSettingsShowBillingNav(ref);
    final bool showGiveFeedback = userSettingsShowGiveFeedbackNav(ref);
    final bool showHelp = userSettingsShowHelpNav(ref);
    final bool showWhatsNew = userSettingsShowWhatsNewNav(ref);
    final bool showJoinFluxerLabs = userSettingsShowJoinFluxerLabsNav(ref);
    final bool isTouchPrimary = ref.read(inputModalityProvider);
    final int? sectionIndex = widget.initialSection == null
        ? null
        : indexForUserSettingsSection(
            widget.initialSection!,
            showBilling: showBilling,
            showGifts: userSettingsShowGiftBillingNav(ref),
            showWhatsNew: showWhatsNew,
            showGiveFeedback: showGiveFeedback,
            showHelp: showHelp,
            showJoinFluxerLabs: showJoinFluxerLabs,
            isTouchPrimary: isTouchPrimary,
            showAppLogs: _showAppLogs(),
            showFavorites: ref.read(favoritesEnabledProvider),
          );
    if (sectionIndex != null) {
      _selectedIndex = sectionIndex;
    } else if (widget.openSecuritySection) {
      _selectedIndex = 2;
    } else if (widget.openProfileSection) {
      _selectedIndex = 1;
    }

    final String? guildId = widget.guildId;
    if (guildId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          unawaited(
            ref
                .read(userSettingsViewModelProvider.notifier)
                .selectGuild(guildId),
          );
        }
      });
    }

    _scheduleFieldScroll(widget.initialFieldId);
  }

  void _scheduleFieldScroll(String? fieldId) {
    if (fieldId == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      UserSettingsSectionScrollKeys.scheduleScrollToField(context, fieldId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(userSettingsViewModelProvider);
    final bool showBilling = userSettingsShowBillingNav(ref);
    final bool showGiveFeedback = userSettingsShowGiveFeedbackNav(ref);
    final bool showHelp = userSettingsShowHelpNav(ref);
    final bool showWhatsNew = userSettingsShowWhatsNewNav(ref);
    final bool showJoinFluxerLabs = userSettingsShowJoinFluxerLabsNav(ref);
    final bool isTouchPrimary = isTouchPrimaryInput(ref);
    final List<UserSettingsDesktopNavEntry> desktopNav =
        buildUserSettingsDesktopNav(
          showBilling: showBilling,
          showGifts: userSettingsShowGiftBillingNav(ref),
          showWhatsNew: showWhatsNew,
          showGiveFeedback: showGiveFeedback,
          showHelp: showHelp,
          showJoinFluxerLabs: showJoinFluxerLabs,
          isTouchPrimary: isTouchPrimary,
          showAppLogs: state.developerMode || AppBuildConfig.isCanary,
          showPrivacyPolicy: ref.watch(
            refreshedActiveInstanceProvider.select(
              (instance) => instance.privacyUrl != null,
            ),
          ),
          showFluxerAppPrivacyPolicy: userSettingsShowFluxerAppPrivacyNav(ref),
          showTerms: ref.watch(
            refreshedActiveInstanceProvider.select(
              (instance) => instance.termsUrl != null,
            ),
          ),
          showFavorites: ref.watch(favoritesEnabledProvider),
        );
    if (_selectedIndex >= desktopNav.length) {
      _selectedIndex = 1;
    }

    return FluxerUnsavedChangesGuard(
      controller: _unsavedChanges,
      showsHeaderBanner: usesDesktopPointerUi(context),
      child: WideSettingsModalFrame(
        includeOuterPadding: false,
        child: _buildDesktopLayout(
          state: state,
          desktopNav: desktopNav,
          showBilling: showBilling,
          isTouchPrimary: isTouchPrimary,
        ),
      ),
    );
  }

  Widget _buildDesktopLayout({
    required UserSettingsViewState state,
    required List<UserSettingsDesktopNavEntry> desktopNav,
    required bool showBilling,
    required bool isTouchPrimary,
  }) {
    final l10n = FluxerLocalizations.of(context);
    final selectedEntry = desktopNav[_selectedIndex];
    final bool storePane =
        selectedEntry.section == UserSettingsSection.fluxerPlutonium;
    final double contentGutter = wideSettingsContentEdgeGutter(context);
    final List<UserSettingsSearchHit> hits = searchVisibleUserSettings(
      l10n: l10n,
      query: debouncedSearchQuery,
      showBilling: showBilling,
      showGifts: userSettingsShowGiftBillingNav(ref),
      isTouchPrimary: isTouchPrimaryInput(ref),
      showFavorites: ref.watch(favoritesEnabledProvider),
      productName: ref.watch(
        instanceRuntimeConfigProvider.select((config) => config.productName),
      ),
    );
    final UserSettingsSearchSidebar? searchSidebar = isSettingsSearchActive
        ? buildUserSettingsSearchSidebar(
            l10n: l10n,
            hits: hits,
            showBilling: showBilling,
            isTouchPrimary: isTouchPrimary,
          )
        : null;
    if (usesDesktopPointerUi(context)) {
      return _buildDesktopPointerLayout(
        state: state,
        desktopNav: desktopNav,
        selectedEntry: selectedEntry,
        storePane: storePane,
        searchSidebar: searchSidebar,
      );
    }
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              SizedBox(
                width: kWideSettingsSidebarWidth,
                child: ColoredBox(
                  color: context.colors.backgroundPrimary,
                  child: SettingsSidebar(
                    items:
                        searchSidebar?.items ??
                        desktopNav
                            .map((entry) => _sidebarItem(entry, l10n))
                            .toList(),
                    selectedIndex: searchSidebar == null ? _selectedIndex : -1,
                    onSelected: (index) {
                      if (searchSidebar != null) {
                        _onSearchHitSelected(searchSidebar.hitAtIndex[index]);
                        return;
                      }
                      _onItemSelected(index, desktopNav);
                    },
                    searchController: searchController,
                    onSearchChanged: onSearchQueryChanged,
                    onSearchClear: clearSearchQuery,
                    emptySearchMessage: isSettingsSearchActive
                        ? l10n.userSettingsSearchNoResults
                        : null,
                    userId: state.userId,
                    username: state.displayName,
                    avatarUrl: state.avatarUrl,
                    avatarColor: state.avatarColor,
                    footer: const _SettingsBuildInfoFooter(inSidebar: true),
                  ),
                ),
              ),
              VerticalDivider(
                width: 1,
                thickness: 1,
                color: context.colors.borderColor,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ColoredBox(
                      color: storePane
                          ? ref
                                .watch(premiumPagePaletteProvider)
                                .bandTop(Theme.of(context).brightness)
                          : Colors.transparent,
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          contentGutter,
                          12,
                          contentGutter,
                          storePane ? 12 : 0,
                        ),
                        child: Row(
                          children: [
                            Semantics(
                              header: true,
                              child: Text(
                                selectedEntry.displayLabel(l10n),
                                style: storePane
                                    ? context.textStyles.heading.copyWith(
                                        color: ref
                                            .watch(premiumPagePaletteProvider)
                                            .bandInk,
                                      )
                                    : context.textStyles.heading,
                              ),
                            ),
                            if (!isSettingsSearchActive &&
                                selectedEntry.section != null) ...[
                              Builder(
                                builder: (context) {
                                  final String? pageLink =
                                      userSettingsPageDeepLinkHref(
                                        selectedEntry.section!,
                                      );
                                  if (pageLink == null) {
                                    return const SizedBox.shrink();
                                  }
                                  return Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      start: 8,
                                    ),
                                    child: FluxerSettingsHeadingLinkButton(
                                      href: pageLink,
                                      target:
                                          FluxerSettingsHeadingLinkTarget.page,
                                    ),
                                  );
                                },
                              ),
                            ],
                            const Spacer(),
                            _buildCloseButton(
                              color: storePane
                                  ? ref
                                        .watch(premiumPagePaletteProvider)
                                        .bandInk
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: storePane
                          ? ColoredBox(
                              color: context.colors.backgroundPrimary,
                              child: _buildContent(state, desktopNav),
                            )
                          : Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: contentGutter,
                              ),
                              child: WideSettingsContentLayout(
                                includeHorizontalGutter: false,
                                child: _buildContent(state, desktopNav),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopPointerLayout({
    required UserSettingsViewState state,
    required List<UserSettingsDesktopNavEntry> desktopNav,
    required UserSettingsDesktopNavEntry selectedEntry,
    required bool storePane,
    required UserSettingsSearchSidebar? searchSidebar,
  }) {
    final l10n = FluxerLocalizations.of(context);
    final Color contentBackground = wideSettingsContentBackground(context);
    final int profileIndex = desktopNav.indexWhere(
      (UserSettingsDesktopNavEntry entry) =>
          entry.section == UserSettingsSection.profile,
    );
    final List<SettingsSidebarItem> navItems = desktopNav.map((
      UserSettingsDesktopNavEntry entry,
    ) {
      final SettingsSidebarItem item = _sidebarItem(entry, l10n);
      if (entry.section != UserSettingsSection.profile) {
        return item;
      }
      return SettingsSidebarItem(
        item.label,
        icon: item.icon,
        leading: item.leading,
        isHidden: true,
      );
    }).toList();
    final String? pageLink =
        !isSettingsSearchActive && selectedEntry.section != null
        ? userSettingsPageDeepLinkHref(selectedEntry.section!)
        : null;
    _sectionOutline.setActiveTab(navItems[_selectedIndex].label);
    return FluxerSectionOutlineScope(
      controller: _sectionOutline,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: wideSettingsDesktopSidebarWidth(context),
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                border: BorderDirectional(
                  end: BorderSide(
                    color: context.colors.backgroundModifierAccent,
                  ),
                ),
              ),
              child: SettingsSidebar(
                items: searchSidebar?.items ?? navItems,
                selectedIndex: searchSidebar == null ? _selectedIndex : -1,
                showSections: searchSidebar == null,
                onSelected: (index) {
                  if (searchSidebar != null) {
                    _onSearchHitSelected(searchSidebar.hitAtIndex[index]);
                    return;
                  }
                  _onItemSelected(index, desktopNav);
                },
                searchController: searchController,
                onSearchChanged: onSearchQueryChanged,
                onSearchClear: clearSearchQuery,
                emptySearchMessage: isSettingsSearchActive
                    ? l10n.userSettingsSearchNoResults
                    : null,
                userId: state.userId,
                username: state.displayName,
                avatarUrl: state.avatarUrl,
                avatarColor: state.avatarColor,
                profileSelected:
                    searchSidebar == null && _selectedIndex == profileIndex,
                onProfileTap: profileIndex < 0
                    ? null
                    : () {
                        if (profileIndex != _selectedIndex &&
                            _unsavedChanges.blocksNavigation()) {
                          return;
                        }
                        resetSearchQuery();
                        setState(() => _selectedIndex = profileIndex);
                      },
                footer: const _SettingsBuildInfoFooter(inSidebar: true),
              ),
            ),
          ),
          Expanded(
            child: ColoredBox(
              color: contentBackground,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DesktopSettingsModalHeader(
                    title: selectedEntry.displayLabel(l10n),
                    backgroundColor: storePane
                        ? ref
                              .watch(premiumPagePaletteProvider)
                              .bandTop(Theme.of(context).brightness)
                        : contentBackground,
                    foregroundColor: storePane
                        ? ref.watch(premiumPagePaletteProvider).bandInk
                        : null,
                    titleTrailing: pageLink == null
                        ? null
                        : FluxerSettingsHeadingLinkButton(
                            href: pageLink,
                            target: FluxerSettingsHeadingLinkTarget.page,
                          ),
                    onClose: _requestClose,
                  ),
                  Expanded(
                    child: storePane
                        ? ColoredBox(
                            color: context.colors.backgroundPrimary,
                            child: _buildContent(state, desktopNav),
                          )
                        : FluxerSectionOutlineListener(
                            child: WideSettingsContentLayout(
                              child: _buildContent(state, desktopNav),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  SettingsSidebarItem _sidebarItem(
    UserSettingsDesktopNavEntry entry,
    FluxerLocalizations l10n,
  ) {
    final SettingsSidebarItem item = entry.toSidebarItem(l10n);
    if (entry.section != UserSettingsSection.operatorPass ||
        ref.watch(operatorPassSettingsProvider).value != null) {
      return item;
    }
    return SettingsSidebarItem(
      item.label,
      icon: item.icon,
      leading: item.leading,
      isHidden: true,
    );
  }

  void _onItemSelected(
    int index,
    List<UserSettingsDesktopNavEntry> desktopNav,
  ) {
    final entry = desktopNav[index];
    if (entry.isLogout) {
      unawaited(_logout());
      return;
    }
    if (entry.isAppLogs) {
      _openAppLogs();
      return;
    }
    if (entry.isJoinFluxerLabs) {
      unawaited(_joinFluxerLabs());
      return;
    }
    if (entry.isGiveFeedback) {
      unawaited(_openFeedback());
      return;
    }
    if (entry.isHelp) {
      unawaited(_openHelp());
      return;
    }
    if (entry.isWhatsNew) {
      unawaited(_openWhatsNew());
      return;
    }
    if (entry.isPrivacyPolicy) {
      unawaited(
        _openLegalUrl(ref.read(refreshedActiveInstanceProvider).privacyUrl),
      );
      return;
    }
    if (entry.isFluxerAppPrivacyPolicy) {
      unawaited(_openLegalUrl(InstanceConstants.defaultPrivacyUrl));
      return;
    }
    if (entry.isTermsOfService) {
      unawaited(
        _openLegalUrl(ref.read(refreshedActiveInstanceProvider).termsUrl),
      );
      return;
    }
    if (entry.isSeparator) {
      return;
    }
    _selectIndex(index);
  }

  Future<void> _joinFluxerLabs() async {
    await handleInviteLinkTap(context, kFluxerLabsInviteUrl);
    if (!mounted) {
      return;
    }
    Navigator.of(context).pop();
  }

  Future<void> _openFeedback() async {
    await handleExternalLinkTap(context, kFluxerFeedbackUrl);
  }

  Future<void> _openHelp() async {
    await handleExternalLinkTap(context, InstanceConstants.helpCenterUrl);
  }

  Future<void> _openWhatsNew() async {
    await handleExternalLinkTap(context, ExternalUrls.fluxerPatchNotes);
  }

  Future<void> _openLegalUrl(String? url) async {
    if (url == null) {
      return;
    }
    await handleExternalLinkTap(context, url, skipWarning: true);
  }

  bool _showAppLogs() =>
      ref.read(userSettingsViewModelProvider).developerMode ||
      AppBuildConfig.isCanary;

  void _openAppLogs() {
    unawaited(
      pushTalkerLogScreen(
        context,
        title: FluxerLocalizations.of(context).userSettingsNavAppLogs,
      ),
    );
  }

  void _onSearchHitSelected(UserSettingsSearchHit? hit) {
    if (hit == null) {
      return;
    }
    if (hit.section == UserSettingsSection.themeColors) {
      unawaited(openUserThemeColorsSettings(context));
      return;
    }
    final bool showBilling = userSettingsShowBillingNav(ref);
    final bool showGiveFeedback = userSettingsShowGiveFeedbackNav(ref);
    final bool showHelp = userSettingsShowHelpNav(ref);
    final bool showWhatsNew = userSettingsShowWhatsNewNav(ref);
    final bool showJoinFluxerLabs = userSettingsShowJoinFluxerLabsNav(ref);
    final bool isTouchPrimary = ref.read(inputModalityProvider);
    final int? index = indexForUserSettingsSection(
      hit.section,
      showBilling: showBilling,
      showGifts: userSettingsShowGiftBillingNav(ref),
      showWhatsNew: showWhatsNew,
      showGiveFeedback: showGiveFeedback,
      showHelp: showHelp,
      showJoinFluxerLabs: showJoinFluxerLabs,
      isTouchPrimary: isTouchPrimary,
      showAppLogs: _showAppLogs(),
      showFavorites: ref.read(favoritesEnabledProvider),
    );
    if (index == null) {
      return;
    }
    if (index != _selectedIndex && _unsavedChanges.blocksNavigation()) {
      return;
    }
    resetSearchQuery();
    setState(() => _selectedIndex = index);
    _scheduleFieldScroll(hit.fieldId);
  }

  Future<void> _logout() async {
    if (_unsavedChanges.blocksNavigation()) {
      return;
    }
    if (!await confirmUserSettingsLogout(context) || !mounted) {
      return;
    }

    await signOutCurrentAccount(
      ProviderScope.containerOf(context, listen: false),
    );
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Widget _buildContent(
    UserSettingsViewState state,
    List<UserSettingsDesktopNavEntry> desktopNav,
  ) {
    final section = desktopNav[_selectedIndex].section;
    if (section == null) {
      return const SizedBox.shrink();
    }
    final bool isTouchPrimary = isTouchPrimaryInput(ref);
    return _buildUserSettingsSectionContent(
      context: context,
      ref: ref,
      state: state,
      section: section,
      isTouchPrimary: isTouchPrimary,
      onNavigateSection: (UserSettingsSection target, [String? fieldId]) {
        final bool showBilling = userSettingsShowBillingNav(ref);
        final bool showGiveFeedback = userSettingsShowGiveFeedbackNav(ref);
        final bool showHelp = userSettingsShowHelpNav(ref);
        final bool showWhatsNew = userSettingsShowWhatsNewNav(ref);
        final bool showJoinFluxerLabs = userSettingsShowJoinFluxerLabsNav(ref);
        final bool isTouchPrimary = ref.read(inputModalityProvider);
        final int? index = indexForUserSettingsSection(
          target,
          showBilling: showBilling,
          showGifts: userSettingsShowGiftBillingNav(ref),
          showWhatsNew: showWhatsNew,
          showGiveFeedback: showGiveFeedback,
          showHelp: showHelp,
          showJoinFluxerLabs: showJoinFluxerLabs,
          isTouchPrimary: isTouchPrimary,
          showAppLogs: _showAppLogs(),
          showFavorites: ref.read(favoritesEnabledProvider),
        );
        if (index != null) {
          _selectIndex(index, fieldId: fieldId);
        }
      },
    );
  }

  Widget _buildCloseButton({Color? color}) => Semantics(
    button: true,
    label: FluxerLocalizations.of(context).uiClose,
    child: InkWell(
      onTap: _requestClose,
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 36,
        height: 36,
        child: PhosphorIcon(
          PhosphorIconsBold.x,
          size: 18,
          color: color ?? context.colors.interactiveNormal,
        ),
      ),
    ),
  );
}

class _MobileSettingsNavBody extends ConsumerStatefulWidget {
  const _MobileSettingsNavBody({
    required this.onClose,
    required this.scrollController,
    this.openProfileSection = false,
    this.openSecuritySection = false,
    this.initialSection,
    this.initialFieldId,
    this.guildId,
  });

  final VoidCallback onClose;
  final ScrollController scrollController;
  final bool openProfileSection;
  final bool openSecuritySection;
  final UserSettingsSection? initialSection;
  final String? initialFieldId;
  final String? guildId;

  @override
  ConsumerState<_MobileSettingsNavBody> createState() =>
      _MobileSettingsNavBodyState();
}

class _MobileSettingsNavBodyState extends ConsumerState<_MobileSettingsNavBody>
    with UserSettingsSearchQueryMixin {
  var _didOpenInitialSection = false;

  @override
  void dispose() {
    disposeSearchQuery();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final UserSettingsSection? initialSection =
        widget.initialSection ??
        (widget.openSecuritySection
            ? UserSettingsSection.securityLogin
            : widget.openProfileSection
            ? UserSettingsSection.profile
            : null);
    if (initialSection != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_didOpenInitialSection) {
          _didOpenInitialSection = true;
          _openSettingsPage(
            initialSection,
            initialFieldId: widget.initialFieldId,
          );
        }
      });
    }

    final String? guildId = widget.guildId;
    if (guildId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          unawaited(
            ref
                .read(userSettingsViewModelProvider.notifier)
                .selectGuild(guildId),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final bool showBilling = userSettingsShowBillingNav(ref);
    final bool showGiveFeedback = userSettingsShowGiveFeedbackNav(ref);
    final bool showHelp = userSettingsShowHelpNav(ref);
    final bool showWhatsNew = userSettingsShowWhatsNewNav(ref);
    final bool showJoinFluxerLabs = userSettingsShowJoinFluxerLabsNav(ref);
    final bool isTouchPrimary = isTouchPrimaryInput(ref);
    final List<UserSettingsSearchHit> hits = searchVisibleUserSettings(
      l10n: l10n,
      query: debouncedSearchQuery,
      showBilling: showBilling,
      showGifts: userSettingsShowGiftBillingNav(ref),
      isTouchPrimary: isTouchPrimary,
      showFavorites: ref.watch(favoritesEnabledProvider),
      productName: ref.watch(
        instanceRuntimeConfigProvider.select((config) => config.productName),
      ),
    );
    final UserSettingsViewState settingsState = ref.watch(
      userSettingsViewModelProvider,
    );
    final String? privacyUrl = ref.watch(
      refreshedActiveInstanceProvider.select((instance) => instance.privacyUrl),
    );
    final String? termsUrl = ref.watch(
      refreshedActiveInstanceProvider.select((instance) => instance.termsUrl),
    );

    return FluxerSettingsNavList(
      controller: widget.scrollController,
      padding: EdgeInsets.fromLTRB(
        layout.s4,
        layout.s6,
        layout.s4,
        kSettingsScrollBottomPadding,
      ),
      header: UserSettingsSearchField(
        controller: searchController,
        onChanged: onSearchQueryChanged,
        onClear: clearSearchQuery,
      ),
      profileSection: isSettingsSearchActive
          ? null
          : UserSettingsMobileProfileNavItem(
              displayName: settingsState.displayName,
              userId: settingsState.userId,
              avatarUrl: settingsState.avatarUrl,
              avatarColor: settingsState.avatarColor,
              onTap: () => _openSettingsPage(UserSettingsSection.profile),
            ),
      groups: isSettingsSearchActive
          ? buildUserSettingsSearchNavGroups(
              l10n: l10n,
              hits: hits,
              onOpen: _openSettingsPage,
              showBilling: showBilling,
              isTouchPrimary: isTouchPrimary,
            )
          : buildUserSettingsMobileNavGroups(
              l10n: l10n,
              onOpenSection: _openSettingsPage,
              onOpenAppLogs: _openAppLogs,
              showAppLogs:
                  settingsState.developerMode || AppBuildConfig.isCanary,
              onOpenWhatsNew: () => unawaited(_openWhatsNew()),
              onJoinFluxerLabs: () => unawaited(_joinFluxerLabs()),
              onGiveFeedback: () => unawaited(_openFeedback()),
              onOpenHelp: () => unawaited(_openHelp()),
              onLogout: _logout,
              onOpenPrivacyPolicy: privacyUrl == null
                  ? null
                  : () => unawaited(_openLegalUrl(privacyUrl)),
              onOpenFluxerAppPrivacyPolicy:
                  userSettingsShowFluxerAppPrivacyNav(ref)
                  ? () => unawaited(
                      _openLegalUrl(InstanceConstants.defaultPrivacyUrl),
                    )
                  : null,
              onOpenTerms: termsUrl == null
                  ? null
                  : () => unawaited(_openLegalUrl(termsUrl)),
              showBilling: showBilling,
              showGifts: userSettingsShowGiftBillingNav(ref),
              showWhatsNew: showWhatsNew,
              showGiveFeedback: showGiveFeedback,
              showHelp: showHelp,
              showJoinFluxerLabs: showJoinFluxerLabs,
              isTouchPrimary: isTouchPrimary,
              showFavorites: ref.watch(favoritesEnabledProvider),
            ),
      empty: isSettingsSearchActive
          ? Padding(
              padding: EdgeInsets.symmetric(vertical: layout.s6),
              child: Text(
                l10n.userSettingsSearchNoResults,
                style: context.textStyles.bodyMedium.copyWith(
                  color: context.colors.textPrimaryMuted,
                ),
              ),
            )
          : null,
      footer: const _SettingsBuildInfoFooter(),
    );
  }

  void _openSettingsPage(
    UserSettingsSection section, {
    String? initialFieldId,
  }) {
    if (!isUserSettingsStaffOnlySectionAvailable(section)) {
      return;
    }
    if (!isUserSettingsBillingSectionAvailable(
      section,
      showBilling: userSettingsShowBillingNav(ref),
      showGifts: userSettingsShowGiftBillingNav(ref),
    )) {
      return;
    }
    if (section == UserSettingsSection.shortcuts &&
        ref.read(inputModalityProvider)) {
      return;
    }
    if (section == UserSettingsSection.favorites &&
        !ref.read(favoritesEnabledProvider)) {
      return;
    }
    unawaited(
      _showMobileSettingsSection(
        context,
        section: section,
        initialFieldId: initialFieldId,
        presentation: FluxerPageSheetPresentation.nested,
      ),
    );
  }

  Future<void> _joinFluxerLabs() async {
    await handleInviteLinkTap(context, kFluxerLabsInviteUrl);
    if (!mounted) {
      return;
    }
    widget.onClose();
  }

  Future<void> _openFeedback() async {
    await handleExternalLinkTap(context, kFluxerFeedbackUrl);
  }

  Future<void> _openHelp() async {
    await handleExternalLinkTap(context, InstanceConstants.helpCenterUrl);
  }

  Future<void> _openWhatsNew() async {
    await handleExternalLinkTap(context, ExternalUrls.fluxerPatchNotes);
  }

  Future<void> _openLegalUrl(String? url) async {
    if (url == null) {
      return;
    }
    await handleExternalLinkTap(context, url, skipWarning: true);
  }

  void _openAppLogs() {
    unawaited(
      pushTalkerLogScreen(
        context,
        title: FluxerLocalizations.of(context).userSettingsNavAppLogs,
      ),
    );
  }

  Future<void> _logout() async {
    if (!await confirmUserSettingsLogout(context) || !mounted) {
      return;
    }

    await signOutCurrentAccount(
      ProviderScope.containerOf(context, listen: false),
    );
    if (mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }
}

Future<void> _showMobileSettingsSection(
  BuildContext context, {
  required UserSettingsSection section,
  required FluxerPageSheetPresentation presentation,
  String? initialFieldId,
}) {
  final l10n = FluxerLocalizations.of(context);
  final bool storePage =
      section == UserSettingsSection.fluxerPlutonium &&
      isPremiumStorePageActive();
  final PremiumPagePalette palette = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(premiumPagePaletteProvider);
  final String? pageLink = userSettingsPageDeepLinkHref(section);
  final canDismiss = ValueNotifier<bool>(true);
  return FluxerPageSheet.showScrollable<void>(
    context,
    title: userSettingsSectionLabel(l10n, section),
    titleTrailing: pageLink == null
        ? null
        : FluxerSettingsHeadingLinkButton(
            href: pageLink,
            target: FluxerSettingsHeadingLinkTarget.page,
          ),
    backgroundColor: storePage
        ? palette.bandTop(Theme.of(context).brightness)
        : null,
    foregroundColor: storePage ? palette.bandInk : null,
    presentation: presentation,
    canDismissNotifier: canDismiss,
    builder: (sheetContext, scrollController, close) =>
        _MobileSettingsContentBody(
          section: section,
          scrollController: scrollController,
          canDismissNotifier: canDismiss,
          initialFieldId: initialFieldId,
        ),
  );
}

class _MobileSettingsContentBody extends ConsumerStatefulWidget {
  const _MobileSettingsContentBody({
    required this.section,
    required this.scrollController,
    this.canDismissNotifier,
    this.initialFieldId,
  });

  final UserSettingsSection section;
  final ScrollController scrollController;
  final ValueNotifier<bool>? canDismissNotifier;
  final String? initialFieldId;

  @override
  ConsumerState<_MobileSettingsContentBody> createState() =>
      _MobileSettingsContentBodyState();
}

class _MobileSettingsContentBodyState
    extends ConsumerState<_MobileSettingsContentBody> {
  @override
  void initState() {
    super.initState();
    final String? fieldId = widget.initialFieldId;
    if (fieldId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        UserSettingsSectionScrollKeys.scheduleScrollToField(context, fieldId);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(userSettingsViewModelProvider);

    ref.listen(userSettingsViewModelProvider, (_, next) {
      if (widget.canDismissNotifier != null) {
        widget.canDismissNotifier!.value = !next.isDirty;
      }
    });

    return _buildUserSettingsSectionContent(
      context: context,
      ref: ref,
      state: state,
      section: widget.section,
      isTouchPrimary: isTouchPrimaryInput(ref),
      scrollController: widget.scrollController,
    );
  }
}

Widget _buildUserSettingsSectionContent({
  required BuildContext context,
  required WidgetRef ref,
  required UserSettingsViewState state,
  required UserSettingsSection section,
  required bool isTouchPrimary,
  ScrollController? scrollController,
  void Function(UserSettingsSection section, [String? fieldId])?
  onNavigateSection,
}) {
  if (!isUserSettingsStaffOnlySectionAvailable(section)) {
    return const SizedBox.shrink();
  }
  if (!isUserSettingsBillingSectionAvailable(
    section,
    showBilling: userSettingsShowBillingNav(ref),
    showGifts: userSettingsShowGiftBillingNav(ref),
  )) {
    return const SizedBox.shrink();
  }
  final String? settingsTab = userSettingsDeepLinkTabForPage(section);
  if (settingsTab == null) {
    return _buildUserSettingsSectionBody(
      context: context,
      ref: ref,
      state: state,
      section: section,
      isTouchPrimary: isTouchPrimary,
      scrollController: scrollController,
      onNavigateSection: onNavigateSection,
    );
  }
  return UserSettingsDeepLinkScope(
    settingsTab: settingsTab,
    pageSection: section,
    isTouchPrimary: isTouchPrimary,
    child: _buildUserSettingsSectionBody(
      context: context,
      ref: ref,
      state: state,
      section: section,
      isTouchPrimary: isTouchPrimary,
      scrollController: scrollController,
      onNavigateSection: onNavigateSection,
    ),
  );
}

Widget _buildUserSettingsSectionBody({
  required BuildContext context,
  required WidgetRef ref,
  required UserSettingsViewState state,
  required UserSettingsSection section,
  required bool isTouchPrimary,
  ScrollController? scrollController,
  void Function(UserSettingsSection section, [String? fieldId])?
  onNavigateSection,
}) {
  switch (section) {
    case UserSettingsSection.profile:
      return FluxerSettingsSheet(
        hasUnsavedChanges: state.isDirty,
        isSaving: state.isSaving,
        onReset: () => ref.read(userSettingsViewModelProvider.notifier).reset(),
        onSave: () => ref.read(userSettingsViewModelProvider.notifier).save(),
        child: scrollController == null
            ? const UserProfile()
            : UserProfile(scrollController: scrollController),
      );
    case UserSettingsSection.lookAndFeel:
      return UserLookAndFeel(scrollController: scrollController);
    case UserSettingsSection.themeColors:
      return UserThemeColors(scrollController: scrollController);
    case UserSettingsSection.securityLogin:
      return scrollController == null
          ? const UserSecurityLogin()
          : UserSecurityLogin(scrollController: scrollController);
    case UserSettingsSection.privacyDashboard:
      return scrollController == null
          ? const UserPrivacyDashboard()
          : UserPrivacyDashboard(scrollController: scrollController);
    case UserSettingsSection.accessibility:
      return scrollController == null
          ? const UserAccessibility()
          : UserAccessibility(scrollController: scrollController);
    case UserSettingsSection.chat:
      return scrollController == null
          ? const UserMessagesMedia()
          : UserMessagesMedia(scrollController: scrollController);
    case UserSettingsSection.favorites:
      if (!ref.watch(favoritesEnabledProvider)) {
        return const SizedBox.shrink();
      }
      return FavoritesSettingsPage(scrollController: scrollController);
    case UserSettingsSection.authorizedApps:
      return scrollController == null
          ? const UserAuthorizedApps()
          : UserAuthorizedApps(scrollController: scrollController);
    case UserSettingsSection.blockedUsers:
      return scrollController == null
          ? const UserBlockedUsers()
          : UserBlockedUsers(scrollController: scrollController);
    case UserSettingsSection.linkedDevices:
      return scrollController == null
          ? const UserLinkedDevices()
          : UserLinkedDevices(scrollController: scrollController);
    case UserSettingsSection.connections:
      return scrollController == null
          ? const UserConnections()
          : UserConnections(scrollController: scrollController);
    case UserSettingsSection.advanced:
      return scrollController == null
          ? const UserAdvancedSettings()
          : UserAdvancedSettings(scrollController: scrollController);
    case UserSettingsSection.defaultApps:
      if (!isFluxerNativeMobileOs) {
        return const SizedBox.shrink();
      }
      return scrollController == null
          ? const UserDefaultApps()
          : UserDefaultApps(scrollController: scrollController);
    case UserSettingsSection.appIcon:
      if (!isAlternateAppIconSettingsAvailable) {
        return const SizedBox.shrink();
      }
      return scrollController == null
          ? const UserAppIconSettings()
          : UserAppIconSettings(scrollController: scrollController);
    case UserSettingsSection.desktop:
      if (!isFluxerDesktopOs) {
        return const SizedBox.shrink();
      }
      return scrollController == null
          ? const UserDesktopSettings()
          : UserDesktopSettings(scrollController: scrollController);
    case UserSettingsSection.languageAndTime:
      return scrollController == null
          ? const UserLanguageAndTime()
          : UserLanguageAndTime(scrollController: scrollController);
    case UserSettingsSection.fluxerPlutonium:
      if (isPremiumStorePageActive()) {
        return PremiumStorePage(
          scrollController: scrollController,
          onOpenGifts: onNavigateSection == null
              ? null
              : () => onNavigateSection(UserSettingsSection.giftsAndCodes),
        );
      }
      return UserPlutoniumSettings(
        scrollController: scrollController,
        onOpenGifts: onNavigateSection == null
            ? null
            : () => onNavigateSection(UserSettingsSection.giftsAndCodes),
      );
    case UserSettingsSection.operatorPass:
      return SingleChildScrollView(
        controller: scrollController,
        child: const UserOperatorPassSection(),
      );
    case UserSettingsSection.giftsAndCodes:
      return UserGiftInventory(
        scrollController: scrollController,
        onOpenPlutonium: onNavigateSection == null
            ? null
            : () => onNavigateSection(UserSettingsSection.fluxerPlutonium),
      );
    case UserSettingsSection.audioAndVideo:
      return UserAudioAndVideo(
        scrollController: scrollController,
        onOpenAdvancedSettings: onNavigateSection == null
            ? null
            : () => onNavigateSection(
                UserSettingsSection.advanced,
                'advanced-settings-media',
              ),
      );
    case UserSettingsSection.notifications:
      return scrollController == null
          ? const UserNotificationsSettings()
          : UserNotificationsSettings(scrollController: scrollController);
    case UserSettingsSection.shortcuts:
      if (isTouchPrimary) {
        return const SizedBox.shrink();
      }
      return scrollController == null
          ? const UserShortcuts()
          : UserShortcuts(scrollController: scrollController);
    case UserSettingsSection.applications:
      return scrollController == null
          ? const UserApplications()
          : UserApplications(scrollController: scrollController);
    case UserSettingsSection.limitsConfig:
    case UserSettingsSection.featureFlags:
      return _buildUserSettingsPlaceholder(
        context,
        section,
        scrollController: scrollController,
      );
    case UserSettingsSection.developerTools:
      return scrollController == null
          ? const UserDeveloperTools()
          : UserDeveloperTools(scrollController: scrollController);
    case UserSettingsSection.appLicenses:
      return scrollController == null
          ? const AppLicenses()
          : AppLicenses(scrollController: scrollController);
  }
}

Widget _buildUserSettingsPlaceholder(
  BuildContext context,
  UserSettingsSection section, {
  ScrollController? scrollController,
}) {
  final child = Center(
    child: Text(
      userSettingsSectionLabel(FluxerLocalizations.of(context), section),
      style: context.textStyles.heading.copyWith(
        color: context.colors.textPrimaryMuted,
        fontSize: 24,
      ),
    ),
  );
  if (scrollController == null) {
    return child;
  }
  return CustomScrollView(
    controller: scrollController,
    slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
  );
}

class _SettingsBuildInfoFooter extends ConsumerWidget {
  const _SettingsBuildInfoFooter({this.inSidebar = false});

  final bool inSidebar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final runtimeInfoAsync = ref.watch(appRuntimeInfoProvider);
    final l10n = FluxerLocalizations.of(context);
    final bool desktop = inSidebar && usesDesktopPointerUi(context);
    return runtimeInfoAsync.when(
      data: (AppRuntimeInfo info) {
        final text = _userSettingsFooterText(info, l10n);
        if (text.isEmpty) {
          return const SizedBox.shrink();
        }
        final Widget buildInfo = Semantics(
          button: true,
          label: l10n.userSettingsCopyAppInfo,
          value: text,
          excludeSemantics: true,
          onTap: () => _copyBuildInfoToClipboard(context, info),
          child: FluxerGestureDetector(
            onTap: () => _copyBuildInfoToClipboard(context, info),
            child: Text(
              text,
              textAlign: inSidebar ? TextAlign.start : TextAlign.center,
              style: desktop
                  ? context.textStyles.timestamp.copyWith(
                      fontSize: 11,
                      height: 14 / 11,
                      color: context.colors.textPrimaryMuted,
                    )
                  : context.textStyles.timestamp.copyWith(
                      fontSize: 11,
                      color: inSidebar
                          ? context.colors.textTertiarySecondary
                          : context.colors.textPrimaryMuted,
                    ),
            ),
          ),
        );
        if (inSidebar) {
          return buildInfo;
        }
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
          child: Align(child: buildInfo),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
    );
  }

  void _copyBuildInfoToClipboard(BuildContext context, AppRuntimeInfo info) {
    final clipboardText = formatAppDiagnosticClipboardText(info);
    unawaited(copyToClipboard(context: context, value: clipboardText));
  }
}
