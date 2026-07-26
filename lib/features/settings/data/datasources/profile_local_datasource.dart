import '../../domain/entities/user_profile.dart';

abstract interface class ProfileLocalDataSource {
  Future<UserProfile> fetchProfile();
}

class InMemoryProfileDataSource implements ProfileLocalDataSource {
  const InMemoryProfileDataSource();

  @override
  Future<UserProfile> fetchProfile() async => const UserProfile(
        firstName: 'Alex',
        lastName: 'Morgan',
        email: 'alex@fastboy.net',
        phone: '+1 (555) 041-2288',
        role: 'Senior Product Manager',
        company: 'Fastboy Marketing',
        bio: 'Product leader focused on calm, focused productivity tools. '
            'I plan in the morning and ship in the afternoon.',
        timezone: 'GMT+7 · Ho Chi Minh City',
        language: 'English (United States)',
      );
}
