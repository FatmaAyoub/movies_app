import '../../../../core/resources/assets_manager.dart';
import '../../../../core/resources/strings_manager.dart';
import '../model/onboarding_model.dart';

final introPage = OnboardingModel(
  title: StringsManager.onboardingTitle,
  description: StringsManager.onboardingSubTitle,
  image: AssetsManager.onbor1,
  buttonText: StringsManager.exploreNow,
);

final onboardingPages = [
  OnboardingModel(
    title: StringsManager.discoverMovies,
    description: StringsManager.discoverMoviesSubTitle,
    image: AssetsManager.onbor2,
    buttonText: StringsManager.next,
  ),
  OnboardingModel(
    title: StringsManager.exploreAllGenres,
    description: StringsManager.exploreAllGenresSubTitle,
    image: AssetsManager.onbor4,
    buttonText: StringsManager.next,
  ),
  OnboardingModel(
    title: StringsManager.createWatchLists,
    description: StringsManager.createWatchListsSubTitle,
    image: AssetsManager.onbor3,
    buttonText: StringsManager.next,
  ),
  OnboardingModel(
    title: StringsManager.rateReviewAndLearn,
    description: StringsManager.rateReviewAndLearnSubTitle,
    image: AssetsManager.onbor5,
    buttonText: StringsManager.next,
  ),
  OnboardingModel(
    title: StringsManager.startWatchingNow,
    description: '',
    image: AssetsManager.onbor6,
    buttonText: StringsManager.finish,
  ),
];