class AppStrings {
  final String lang;
  AppStrings(this.lang);

  String t(String key) {
    final en = _en[key] ?? key;
    final ta = _ta[key] ?? en;
    return lang == 'ta' ? ta : en;
  }

  static const _en = {
    'app_name': 'SK Electricals',
    'login': 'Login',
    'signup': 'Sign Up',
    'logout': 'Logout',
    'email': 'Email',
    'password': 'Password',
    'name': 'Name',
    'phone': 'Phone',
    'select_role': 'Select Your Role',
    'customer': 'Customer',
    'admin': 'Admin',
    'customer_desc': 'Book services',
    'admin_desc': 'Manage bookings',
    'welcome': 'Welcome',
    'no_account': "Don't have an account? Sign Up",
    'have_account': 'Already have an account? Login',
    'fill_all': 'Please fill all fields',
    'wrong_login': 'Wrong email or password',
    'email_exists': 'Email already exists',
    'home': 'Home',
    'bookings': 'Bookings',
    'profile': 'Profile',
    'dashboard': 'Dashboard',
    'language': 'Language',
    'tamil': 'தமிழ்',
    'english': 'English',
    'coming_soon': 'Coming Soon',
  };

  static const _ta = {
    'app_name': 'SK எலக்ட்ரிக்கல்ஸ்',
    'login': 'உள்நுழை',
    'signup': 'பதிவு செய்',
    'logout': 'வெளியேறு',
    'email': 'மின்னஞ்சல்',
    'password': 'கடவுச்சொல்',
    'name': 'பெயர்',
    'phone': 'தொலைபேசி',
    'select_role': 'உங்கள் பங்கை தேர்வு செய்யுங்கள்',
    'customer': 'வாடிக்கையாளர்',
    'admin': 'நிர்வாகி',
    'customer_desc': 'சேவை பதிவு செய்ய',
    'admin_desc': 'பதிவுகளை நிர்வகிக்க',
    'welcome': 'வரவேற்கிறோம்',
    'no_account': 'கணக்கு இல்லையா? பதிவு செய்',
    'have_account': 'கணக்கு உள்ளதா? உள்நுழை',
    'fill_all': 'எல்லா விவரங்களையும் நிரப்புங்கள்',
    'wrong_login': 'தவறான மின்னஞ்சல் அல்லது கடவுச்சொல்',
    'email_exists': 'மின்னஞ்சல் ஏற்கனவே உள்ளது',
    'home': 'முகப்பு',
    'bookings': 'பதிவுகள்',
    'profile': 'சுயவிவரம்',
    'dashboard': 'டாஷ்போர்டு',
    'language': 'மொழி',
    'tamil': 'தமிழ்',
    'english': 'English',
    'coming_soon': 'விரைவில்',
  };
}
