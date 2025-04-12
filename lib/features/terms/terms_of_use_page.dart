import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class TermsOfUsePage extends ConsumerWidget {
  const TermsOfUsePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.go(RoutePath.ageConfirmation),
        ),
        title: Center(
          child: SvgPicture.asset(
            'assets/images/Logo.svg',
            height: 24,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
        actions: const [
          SizedBox(width: 48),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF08021E),
              Color(0xFF2A0E60),
            ],
          ),
        ),
        child: Container(
          margin: const EdgeInsets.only(top: 8),
          decoration: const BoxDecoration(
            color: Color(0xFF100430),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Terms of Use',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF9557F1),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Welcome to AvatarConnex! We provide an online marketplace for users to discover and commission professional talent. And we're glad you're here to read these Talent Terms of Use. If you have \"any questions\" about any of this, you can contact us at: support@AvatarConnexapp.me, and we'll do our best to help. The AvatarConnex website is owned and provided by AvatarConnex. In these Talent Terms of Use, we won't use the full corporate name. Instead, we'll refer to the company as \"AvatarConnex.\" And when we say \"we,\" \"us,\" or \"our,\" that's also referring to the company. We encourage you to read these Talent Terms of Use (the \"Talent Terms\"), our Privacy Policy, Acceptable Use Policy and our Community Guidelines carefully because they - along with other posted policies, rules, and guidelines - govern your use of and interaction with our website (www.joinAvatarConnex.com) (the \"Site\"), the other features and software and technologies, including any web-based, computer or mobile application (collectively, the \"App\") we provide, and our communications with you. To make these Talent Terms easier to read, we use the word \"Services\" here to collectively describe and encompass our Site, the App, the other features and software and technologies we provide, and our communications with you. These Talent Terms apply solely to talent users (each a \"Talent User,\" collectively \"Talent Users\") use of our Services. By using the Services, you acknowledge that you have read and understood these Talent Terms and you accept and agree to be bound and abide by these Talent Terms. If you do not agree with any part of the Talent Terms, you must not use the Services.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Important Notice Regarding Arbitration',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF9557F1),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "PLEASE READ THESE TALENT TERMS OF USE CAREFULLY, AS THEY CONTAIN AN AGREEMENT TO ARBITRATE AND OTHER IMPORTANT INFORMATION REGARDING YOUR LEGAL RIGHTS, REMEDIES, AND OBLIGATIONS. THE AGREEMENT TO ARBITRATE REQUIRES (WITH LIMITED EXCEPTION) THAT YOU SUBMIT CLAIMS YOU HAVE AGAINST US TO BINDING AND FINAL ARBITRATION, AND FURTHER THAT: (1) YOU WILL ONLY BE PERMITTED TO PURSUE CLAIMS AGAINST COMPANY ON AN INDIVIDUAL BASIS, NOT AS A PLAINTIFF OR CLASS MEMBER IN ANY CLASS OR REPRESENTATIVE ACTION OR PROCEEDING, (2) YOU WILL ONLY BE PERMITTED TO SEEK RELIEF (INCLUDING MONETARY, INJUNCTIVE, AND DECLARATORY RELIEF) ON AN INDIVIDUAL BASIS, AND (3) YOU MAY NOT BE ABLE TO HAVE ANY CLAIMS YOU HAVE AGAINST US RESOLVED BY A JURY OR IN A COURT OF LAW.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Changes to Talent Terms and Services',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF9557F1),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Our Services are evolving, and hence we may update them and the Talent Terms from time to time. If we modify the Talent Terms, we'll let you know either by posting the updated Talent Terms within the Services or through other communications. It's important that you review the Talent Terms whenever we update them or when you use the Services. If you continue to use the Services after we have posted updated Talent Terms, you are agreeing to be bound by the updated Talent Terms. If you don't agree to be bound by the updated Talent Terms, then you may not use the Services anymore and you are prohibited from doing so. We may, at our sole discretion, change or discontinue all or any part of the offerings we provide via our Services, at any time and without notice.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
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
    );
  }
}
