import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class ProjectCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final String distance;
  final String members;
  final int matchPercentage;

  const ProjectCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.distance,
    required this.members,
    required this.matchPercentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color.fromARGB(255, 237, 159, 159),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            _buildImage(context),
            Positioned(
              bottom: 8,
              left: 8,
              right: 8,
              child: _buildContent(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imageUrl), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColor.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppAsset.icons.icFire.svg(
                    width: 16,
                    height: 16,
                    colorFilter: const ColorFilter.mode(
                      AppColor.orange_6,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$matchPercentage% Match',
                    style: context.appStyle.display12Regular.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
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

  Widget _buildContent(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white.withOpacity(0.8),
        borderRadius: const BorderRadius.all(Radius.circular(16)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              AppAsset.icons.icLocation.svg(
                width: 16,
                height: 16,
                colorFilter: const ColorFilter.mode(
                  AppColor.coolgray50,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                distance,
                style: context.appStyle.display12Regular.copyWith(
                  color: AppColor.coolgray50,
                ),
              ),
              const SizedBox(width: 16),
              AppAsset.icons.icUsersRound.svg(
                width: 16,
                height: 16,
                colorFilter: const ColorFilter.mode(
                  AppColor.coolgray50,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                members,
                style: context.appStyle.display12Regular.copyWith(
                  color: AppColor.coolgray50,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  context.router.push(
                    ViewProjectDetailRoute(
                      imageUrl: imageUrl,
                      title: title,
                      description: description,
                      distance: distance,
                      members: members,
                      matchPercentage: matchPercentage,
                    ),
                  );
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Details',
                        style: context.appStyle.display12Regular.copyWith(
                          color: AppColor.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: AppAsset.icons.icArrowUpRight.svg(),
                    ),
                  ],
                ),
              ),
            ],
          ),
          12.sizedHeight,
          Text(
            title,
            style: context.appStyle.display18Bold.copyWith(
              color: AppColor.black,
              fontFamily: 'Satoshi',
            ),
          ),
          8.sizedHeight,
          Text(
            description,
            style: context.appStyle.display12Regular.copyWith(
              color: AppColor.coolgray50,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
