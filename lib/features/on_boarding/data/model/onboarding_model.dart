class OnBoardingModel {
  final String imagePath;
  final String title;
  final String subTitle;

  OnBoardingModel({
    required this.imagePath,
    required this.title,
    required this.subTitle,
  });
}

final List<OnBoardingModel> onBoardingData = [
  OnBoardingModel(
    imagePath: 'assets/images/onboarding1.png',

    title: "Blood Donate",
    subTitle:
        "Every drop counts. Join our community of heroes and help bridge the gap between blood supply and demand in Egyptian hospitals..",
  ),
  OnBoardingModel(
    imagePath: 'assets/images/onboarding2.png',
    title: "Save Lifes",
    subTitle:
        "Across Egypt, hospitals urgently require 5,000+ blood donations daily. \nYour simple act can give patients a second chance at life",
  ),
  OnBoardingModel(
    imagePath: 'assets/images/onboarding_3.png',
    title: "Get Connect Community",
    subTitle:
        "Join thousands of Egyptian donors who've already saved lives. Share your journey, inspire others, and get real-time updates about urgent blood needs near you – from Cairo to Aswan.",
  ),
];
