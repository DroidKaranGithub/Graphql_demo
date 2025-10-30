import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_influencers_list.graphql.dart';
import 'package:flutter_avatar_connex/features/search_page/graphql/queries/popular_influencers_list.graphql.dart';

Query$GetInfluencers$getInfluencers mapPopularToGetInfluencer(
  Query$PopularInfluencers$popularInfluencers$influencers popInfluencer,
) {
  return Query$GetInfluencers$getInfluencers(
    id: popInfluencer.id,
    firstName: popInfluencer.firstName,
    displayName: popInfluencer.displayName,
    username: popInfluencer.username,
    lastName: popInfluencer.lastName,
    bio: popInfluencer.bio,
    isVerified: popInfluencer.is_liked, // or correct mapping
    is_liked: popInfluencer.is_liked,
    imageAssets: popInfluencer.imageAssets
        ?.map(
          (img) => Query$GetInfluencers$getInfluencers$imageAssets(
            id: img.id,
            imageUrl: img.imageUrl,
          ),
        )
        .toList(),
    user: popInfluencer.user == null
        ? null
        : Query$GetInfluencers$getInfluencers$user(
            fullName: popInfluencer.user!.fullName,
            profileImagePath: popInfluencer.user!.profileImagePath,
            id: popInfluencer.user!.id,
          ),
  );
}
