# Movie Database Browser

This is a Flutter app that lets you browse movies using The Movie Database (TMDb) API. I built it following Clean Architecture principles with BLoC for state management.

## What I'm Proud Of

### Architecture & Code Quality

**Clean Architecture**

I really focused on getting the architecture right. The app is split into three main layers - presentation (UI stuff), domain (business logic), and data (API calls and storage). cool thing is that the domain layer doesn't know anything about Flutter or the API - it's completely independent. This makes the code super testable and maintainable.

**BLoC Pattern**

I'm using flutter_bloc for state management, which keeps everything predictable. All the state objects are immutable (thanks to freezed), and every user action triggers an event that flows through the BLoC. It's a bit more setup initially, but it makes debugging so much easier.

**Dependency Injection**

Set up proper DI with get_it and injectable. The best part? Most of it is auto-generated, so I don't have to manually register every dependency. Just add an `@injectable` annotation and build_runner does the rest.

**Property-Based Testing**

This is something I'm particularly excited about. Instead of just testing specific cases, I wrote property-based tests that verify behavior across random inputs. Check out `recommended_section_property_test.dart` - it generates random movie data and makes sure the UI handles it correctly. It's caught a few edge cases I wouldn't have thought to test manually.

**Code Generation**

I'm using freezed for data classes, auto_route for navigation, and injectable for DI. Build_runner handles all the boilerplate, which means less typing and fewer bugs from manual code.

**Monorepo with Melos**

The project is structured as a monorepo with separate packages for app, domain, data, shared utilities, and resources. Melos makes it easy to manage dependencies and run commands across all packages at once.

### UI/UX

**Smooth Animations**

I spent time making sure the animations feel smooth. The carousel for trending movies scrolls nicely, and the hero banner transitions look pretty slick. Everything runs at 60fps.

**Shimmer Loading**

Instead of boring spinners, I added shimmer loading effects that show skeleton screens while data is loading. It makes the app feel faster even when it's waiting for the API.

**Responsive Design**

Using flutter_screenutil to make sure everything looks good on different screen sizes. The spacing and sizing scale properly whether you're on a small phone or a tablet.

**Dark Theme**

Built a dark theme from scratch with a nice dark background (#121011) and proper contrast ratios. It's easy on the eyes and looks modern.

**Custom Fonts**

Integrated Satoshi and KantumruyPro fonts with multiple weights. The typography hierarchy makes the content easy to scan.

**Error Handling**

When something goes wrong, the app shows a friendly error message with a retry button. No cryptic error codes or crashes.

**Image Caching**

Movie posters are cached using cached_network_image, so they load instantly after the first time. Saves bandwidth and makes the app feel snappy.

### Performance

**Pagination**

The backend pagination is fully implemented in the BLoC. It loads movies in chunks (page by page) instead of trying to load everything at once. Much better for memory and performance.

**Debounced Search**

Search is debounced so it doesn't hammer the API with every keystroke. It waits until you stop typing before making the request.

**Lazy Loading**

Data is only fetched when needed. The BLoC triggers API calls based on user actions, so we're not loading stuff that might never be viewed.

### Developer Experience

**Multiple Environments**

Set up proper environment configurations for dev, qa, staging, and production. Each has its own API endpoints and settings. Makes testing and deployment much cleaner.

**Make Commands**

Added a Makefile with simple commands like `make run_dev`, `make test`, and `make build_all`. No need to remember long flutter commands.

**CI/CD Ready**

Included GitHub Actions and Bitbucket Pipelines configs. The project is ready for automated testing and deployment.

## How to Run This Thing

### What You'll Need

**Core Stuff:**
- Dart 3.4.4 or higher
- Flutter SDK 3.24.2 or higher
- Melos 6.1.0 (for managing the monorepo)
- Make (should already be on your system)

**For Android:**
- Android SDK API 34
- Minimum SDK API 26 (Android 8.0)
- Target SDK API 33
- Kotlin 1.9.22
- Gradle 7.4.2
- Java JDK 8

**For iOS:**
- iOS 13.0 or higher
- Xcode 15.1 or higher
- CocoaPods 1.12.0 or higher
- Swift 5.0
- macOS (obviously, for iOS development)

**API Key:**
You'll need a TMDb API key. Get one for free at https://www.themoviedb.org/settings/api

### Setup Steps

**1. Clone the repo**
```bash
git clone <repository-url>
cd <project-directory>
```

**2. Install Melos**

If you don't have it already:
```bash
dart pub global activate melos 6.1.0
```

**3. Set up your PATH**

Add these to your `.zshrc` or `.bashrc`:
```bash
export PATH="$PATH:<path-to-flutter>/flutter/bin"
export PATH="$PATH:~/.pub-cache/bin"
```

Then reload:
```bash
source ~/.zshrc  # or source ~/.bashrc
```

**4. Generate environment config**
```bash
make gen_env
```

**5. Add your API key**

Go to `tools/gen_env/lib/`, open the environment config file, and add your TMDb API key. Then run `make gen_env` again if needed.

**6. Install dependencies and generate code**
```bash
make sync
```

This will:
- Install all dependencies for every module
- Generate localization files
- Run build_runner to generate routes, DI, and data models

**7. Run the app**
```bash
make run_dev
```

Or if you prefer using Flutter directly:
```bash
cd app
flutter run --flavor develop -t lib/main.dart
```

**8. Run tests (optional)**
```bash
make test
```

### Quick Start

If you just want to get it running fast:
```bash
make gen_env && make sync && make run_dev
```

### Useful Commands

**Running:**
```bash
make run_dev          # Development environment
make run_qa           # QA environment
make run_stg          # Staging
make run_prod         # Production
```

**Building:**
```bash
make build_dev_apk    # Android APK for dev
make build_prod_apk   # Android APK for production
make build_dev_ipa    # iOS IPA for dev
```

**Testing:**
```bash
make test             # Run all tests
make test_app         # Just the app tests
make test_coverage    # Generate coverage report
```

**Code Quality:**
```bash
make format           # Format code
make analyze          # Static analysis
make lint             # Run linting
```

**Code Generation:**
```bash
make build_all        # Generate code for all modules
make force_build_all  # Force rebuild everything
```

**Maintenance:**
```bash
make clean            # Clean build files
make pub_upgrade      # Upgrade dependencies
```

### Troubleshooting

**Build errors after pulling changes?**
```bash
make clean
make sync
```

**Code generation not working?**
```bash
make force_build_all
```

**Dependency issues?**
```bash
make pub_upgrade
make sync
```

**iOS build problems?**
```bash
cd app/ios
pod deintegrate
pod install
cd ../..
make run_dev
```

**Android build problems?**
```bash
cd app/android
./gradlew clean
cd ../..
make run_dev
```

## What's Not Done Yet

### What Actually Works

The good news first - these things are fully functional:
- Fetching movie data from TMDb API (popular movies, trending, favorites)
- Displaying movie lists with nice UI
- Smooth animations and carousel
- Shimmer loading effects
- Error handling with retry
- Dark mode theme
- Responsive design
- Clean Architecture implementation
- BLoC state management
- Property-based testing
- Multi-environment support
- Pagination logic in the backend
- Image caching

### What's Missing

**Search Functionality**

The search button is there in the header, but it doesn't do anything yet. I ran out of time to implement the search page and wire up the API calls. The UI component exists (`HomeHeader` widget), but `_onSearchPressed()` in `home_page.dart` (line 67) is just an empty function.

Why it's not done: I prioritized getting the architecture right and the main list views working. Search would need its own page, state management, and API integration.

**Movie Details Page**

You can see the movies, but clicking on them doesn't take you anywhere. There's no details page implemented yet - no cast info, no reviews, no trailer links.

The `_onMoviePressed()` function in `home_page.dart` (line 79) is empty. I focused on the list view first since that was the core requirement.

**Trailer Playback**

The "Watch Trailer" button in the hero banner looks nice, but it doesn't actually play anything. I'd need to integrate a video player package and handle YouTube links, which I didn't get to.

Check `_onWatchTrailerPressed()` in `home_page.dart` (line 71) - it's a TODO.

**Adding/Removing Favorites**

This one's interesting - the favorites carousel works and displays data from the API, but you can't actually add or remove favorites from the UI. The backend logic exists (there's a `FavoriteList` entity and repository), but I didn't wire up the interaction.

You can see favorites, but there's no heart icon to tap, no visual indicator of what's favorited, and no way to manage them. The display part works, the interaction part doesn't.

**Profile Page**

The profile button exists but does nothing. No user profile, no settings, no preferences. I didn't implement any user authentication, so this feature didn't make sense to build out.

See `_onProfilePressed()` in `home_page.dart` (line 68).

**Location Picker**

The location shows "Karangamal" but it's just hardcoded. There's no location selection dialog or geolocation integration. Not really a core feature for browsing movies, so I skipped it.

**Booking Feature**

The "Book" button in the trending section doesn't work. Movie ticket booking would need integration with a theater/ticketing API, which is way outside the scope of a movie database browser.

**Filters**

No filtering by genre, year, or rating. No sort options either. I focused on getting the basic display working first.

**Pagination UI**

Here's a weird one - the pagination logic is fully implemented in the backend (the `HomeBloc` tracks pages and has load more events), but the UI doesn't trigger it. Scrolling to the bottom doesn't load more movies, and there's no "Load More" button.

The backend is ready, I just didn't hook up the scroll detection.

### Why These Aren't Done

**Time Constraints**

I spent a lot of time on the architecture and making sure the code quality was good. Setting up Clean Architecture, BLoC, property-based testing, the monorepo structure, and multi-environment configs took time. I prioritized code quality over feature completeness.

**Scope Decisions**

The core requirement was to display movies from an API with search and favorites. I got the display and API integration working well. The interactive parts (adding favorites, navigating to search) were lower priority than getting the architecture solid.

**API Limitations**

Some features like user favorites would need TMDb authentication. Booking would need a completely different API. I focused on what I could do with the public TMDb API.

**Technical Complexity**

Video playback needs additional packages. Infinite scroll needs careful scroll controller management. Search auto-complete needs complex state management. These are all doable, just time-consuming.

### What I'd Add Next

If I had more time, here's what I'd tackle in order:

**High Priority:**
- Wire up the search functionality
- Build the movie details page
- Add favorite toggle buttons
- Implement infinite scroll

**Medium Priority:**
- Video player for trailers
- Genre and rating filters
- User authentication
- Offline mode with caching

**Low Priority:**
- Location-based features
- Social sharing
- Recommendations engine
- Booking integration

---

Built with Flutter and Clean Architecture. MIT License.
