import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_instagram_api/flutter_instagram_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ConnectSocialNetworkPage extends ConsumerWidget {
  const ConnectSocialNetworkPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    final state = ref.watch(creatorsOnboardingViewmodelProvider);
    return Stack(
      children: [
        Scaffold(
          backgroundColor: const Color(0xFF08021E),
          body: Stack(
            fit: StackFit.expand,
            children: [
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0.7, 0),
                    // radius: 1.4,
                    radius: 1.5,
                    colors: [
                      Color(0xFF9557F1),
                      Color(0x00000000),
                    ],
                    // stops: [0.0, 1.0],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const SizedBox(
                            width: 20,
                          ),
                          Expanded(
                            child: SvgPicture.asset(
                              ImageConst.newAppBarIconLogo,
                              semanticsLabel: LocalizationService.translate(
                                'new_app_bar_icon',
                              ),
                              height: 30,
                              width: 30,
                              colorFilter: const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              context.pop();
                            },
                            child: const Icon(
                              size: 30,
                              Icons.close,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 25,
                      ),
                      Card(
                        elevation: 8,
                        color: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(
                            color: Color.fromARGB(255, 68, 62, 78),
                          ),
                        ),
                        shadowColor: Colors.black.withValues(alpha: 0.15),

                        // child:
                        // Container(
                        //   width: double.infinity,
                        //   margin: const EdgeInsets.symmetric(
                        //     horizontal: 4,
                        //   ),
                        // padding: const EdgeInsets.all(20),
                        // decoration: BoxDecoration(
                        //   color: Colors.transparent,
                        //   borderRadius: BorderRadius.circular(8),
                        //   border: Border.all(
                        //     color: const Color.fromARGB(255, 68, 62, 78),
                        //   ),
                        // boxShadow: [
                        //   BoxShadow(
                        //     color: Colors.black.withValues(alpha: 0.15),
                        //     blurRadius: 12,
                        //     offset: const Offset(0, 6),
                        //   ),
                        // ],
                        // ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 20,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Connect a Social Network',
                                style: size32W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                '''
    Connected social accounts will be displayed on your ivatar profile, helping visitors find and connect with you more easily. ''',
                                style: size16W400(
                                  textColor: Colors.white,
                                  lineHeight: 1.29,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Card(
                                color: ColorConst.appBarBgColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                            ImageConst.instagramIcon,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            'Instagram',
                                            style: size18W700(
                                              textColor: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        behavior: HitTestBehavior.translucent,
                                        onTap: () async {
                                          await viewModel.connectInstagram();
                                          // FlutterInstagramApi.login(
                                          //   context,
                                          //   instaConfig: InstaConfig(
                                          //     instaUrl:
                                          //         'ttps://www.instagram.com/oauth/authorize?force_reauth=true&client_id=1146984964030521&redirect_uri=https://localhost:3000/api/oauth/instagram/callback&response_type=code&scope=instagram_business_basic%2Cinstagram_business_manage_messages%2Cinstagram_business_manage_comments%2Cinstagram_business_content_publish%2Cinstagram_business_manage_insights',
                                          //     clientId: '1146984964030521',
                                          //     clientSecret:
                                          //         '488fbc60a7bafb60f67e54537b44ccdb',
                                          //   ),
                                          //   userData: (data) {
                                          //     debugPrint('User Data:');
                                          //     debugPrint(
                                          //       'User ID: ${data.userId}',
                                          //     );
                                          //     debugPrint('ID: ${data.id}');
                                          //     debugPrint('Name: ${data.name}');
                                          //     debugPrint(
                                          //       'Username: ${data.username}',
                                          //     );
                                          //     debugPrint(
                                          //       'Account Type: ${data.accountType}',
                                          //     );
                                          //     debugPrint(
                                          //       'Followers Count: ${data.followersCount}',
                                          //     );
                                          //     debugPrint(
                                          //       'Follows Count: ${data.followsCount}',
                                          //     );
                                          //     debugPrint(
                                          //       'Media Count: ${data.mediaCount}',
                                          //     );
                                          //     debugPrint(
                                          //       'Profile Picture URL: ${data.profilePictureUrl}',
                                          //     );
                                          //   },
                                          // );
                                        },
                                        child: Container(
                                          width: 90,
                                          height: 35,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            gradient: const LinearGradient(
                                              colors: [
                                                ColorConst.gradientColor1,
                                                ColorConst.gradientColor2,
                                              ],
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Connect',
                                              style: size14W700(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Card(
                                color: ColorConst.appBarBgColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                            ImageConst.tiktokIcon,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            'Tiktok',
                                            style: size18W700(
                                              textColor: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        behavior: HitTestBehavior.translucent,
                                        onTap: () async {
                                          await viewModel.connectTikTok();
                                        },
                                        child: Container(
                                          width: 90,
                                          height: 35,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            gradient: const LinearGradient(
                                              colors: [
                                                ColorConst.gradientColor1,
                                                ColorConst.gradientColor2,
                                              ],
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Connect',
                                              style: size14W700(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Card(
                                color: ColorConst.appBarBgColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                            ImageConst.facebookIcon,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            'Facebook',
                                            style: size18W700(
                                              textColor: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        behavior: HitTestBehavior.translucent,
                                        onTap: () async {
                                          await viewModel.connectFacebook();
                                        },
                                        child: Container(
                                          width: 90,
                                          height: 35,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            gradient: const LinearGradient(
                                              colors: [
                                                ColorConst.gradientColor1,
                                                ColorConst.gradientColor2,
                                              ],
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Connect',
                                              style: size14W700(
                                                textColor: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        '''
Manage your connections anytime from Settings > Social Accounts''',
                        style: size14W400(textColor: ColorConst.fontAppColor),
                      ),
                      const Spacer(),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () async {},
                        child: Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            color:
                                // _allQuestionsAnswered
                                // ? null
                                // :
                                ColorConst.btnBgColor,
                            //     .withValues(
                            //   alpha: 0.35,
                            // ),
                            borderRadius: BorderRadius.circular(8),
                            // gradient: _allQuestionsAnswered
                            //     ? const LinearGradient(
                            //         colors: [
                            //           ColorConst.gradientColor1,
                            //           ColorConst.gradientColor2,
                            //         ],
                            //       )
                            //     : null,
                          ),
                          child: Center(
                            child: Text(
                              'Done',
                              style: size18W700(
                                textColor: ColorConst.cardGradient,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          context.pop();
                        },
                        child: Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              'Not now',
                              style: size18W400(
                                textColor: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        if (state.isSocialMediaLinkLoading)
          Container(
            color: Colors.transparent,
            height: double.infinity,
            width: double.infinity,
            child: const Center(
              child: CircularProgressIndicator(
                color: ColorConst.gradientColor1,
              ),
            ),
          ),
      ],
    );
  }
}
