abstract class OnboardingEvent {}

class NextPageEvent extends OnboardingEvent {}

class SkipEvent extends OnboardingEvent {}

class CompleteOnboardingEvent extends OnboardingEvent {}

class PageChangedEvent extends OnboardingEvent {
  final int pageIndex;
  PageChangedEvent(this.pageIndex);
}
