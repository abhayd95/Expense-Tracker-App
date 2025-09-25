#!/bin/bash

# Expense Tracker App Build Script
# This script handles building the Flutter app for different platforms

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to check if Flutter is installed
check_flutter() {
    if ! command -v flutter &> /dev/null; then
        print_error "Flutter is not installed or not in PATH"
        print_status "Please install Flutter from https://flutter.dev/docs/get-started/install"
        exit 1
    fi
    
    print_success "Flutter is installed: $(flutter --version | head -n 1)"
}

# Function to clean and get dependencies
setup_project() {
    print_status "Setting up project..."
    
    print_status "Cleaning project..."
    flutter clean
    
    print_status "Getting dependencies..."
    flutter pub get
    
    print_status "Generating code..."
    flutter packages pub run build_runner build --delete-conflicting-outputs
    
    print_success "Project setup completed"
}

# Function to run tests
run_tests() {
    print_status "Running tests..."
    
    flutter test
    
    print_success "All tests passed"
}

# Function to build for Android
build_android() {
    print_status "Building for Android..."
    
    flutter build apk --release
    
    print_success "Android APK built successfully"
    print_status "APK location: build/app/outputs/flutter-apk/app-release.apk"
}

# Function to build for iOS
build_ios() {
    print_status "Building for iOS..."
    
    flutter build ios --release
    
    print_success "iOS build completed successfully"
}

# Function to build for Web
build_web() {
    print_status "Building for Web..."
    
    flutter build web --release
    
    print_success "Web build completed successfully"
    print_status "Web files location: build/web/"
}

# Function to build for Desktop
build_desktop() {
    local platform=$1
    
    case $platform in
        "windows")
            print_status "Building for Windows..."
            flutter build windows --release
            print_success "Windows build completed successfully"
            ;;
        "macos")
            print_status "Building for macOS..."
            flutter build macos --release
            print_success "macOS build completed successfully"
            ;;
        "linux")
            print_status "Building for Linux..."
            flutter build linux --release
            print_success "Linux build completed successfully"
            ;;
        *)
            print_error "Invalid desktop platform: $platform"
            print_status "Valid platforms: windows, macos, linux"
            exit 1
            ;;
    esac
}

# Function to run the app
run_app() {
    local platform=$1
    
    case $platform in
        "android")
            print_status "Running on Android..."
            flutter run
            ;;
        "ios")
            print_status "Running on iOS..."
            flutter run -d ios
            ;;
        "web")
            print_status "Running on Web..."
            flutter run -d chrome
            ;;
        "desktop")
            print_status "Running on Desktop..."
            flutter run
            ;;
        *)
            print_status "Running on default platform..."
            flutter run
            ;;
    esac
}

# Function to show help
show_help() {
    echo "Expense Tracker App Build Script"
    echo ""
    echo "Usage: $0 [COMMAND] [OPTIONS]"
    echo ""
    echo "Commands:"
    echo "  setup                     Set up the project (clean, get deps, generate code)"
    echo "  test                      Run tests"
    echo "  build-android            Build Android APK"
    echo "  build-ios                Build iOS app"
    echo "  build-web                Build Web app"
    echo "  build-desktop [platform] Build Desktop app (windows/macos/linux)"
    echo "  run [platform]           Run the app (android/ios/web/desktop)"
    echo "  all                      Run setup, test, and build for all platforms"
    echo "  help                     Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 setup"
    echo "  $0 test"
    echo "  $0 build-android"
    echo "  $0 build-desktop windows"
    echo "  $0 run ios"
}

# Main script logic
main() {
    local command=$1
    local option=$2
    
    case $command in
        "setup")
            check_flutter
            setup_project
            ;;
        "test")
            check_flutter
            run_tests
            ;;
        "build-android")
            check_flutter
            setup_project
            build_android
            ;;
        "build-ios")
            check_flutter
            setup_project
            build_ios
            ;;
        "build-web")
            check_flutter
            setup_project
            build_web
            ;;
        "build-desktop")
            check_flutter
            setup_project
            build_desktop $option
            ;;
        "run")
            check_flutter
            setup_project
            run_app $option
            ;;
        "all")
            check_flutter
            setup_project
            run_tests
            build_android
            build_web
            print_status "Skipping iOS and Desktop builds (platform specific)"
            ;;
        "help"|"--help"|"-h")
            show_help
            ;;
        "")
            print_error "No command specified"
            show_help
            exit 1
            ;;
        *)
            print_error "Unknown command: $command"
            show_help
            exit 1
            ;;
    esac
}

# Run main function with all arguments
main "$@"
