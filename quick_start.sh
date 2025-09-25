#!/bin/bash

# Expense Tracker App - Quick Start Script
# This script helps you get the app running quickly

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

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
        print_error "Flutter is not installed!"
        print_status "Please install Flutter first:"
        echo ""
        echo "1. Go to: https://flutter.dev/docs/get-started/install"
        echo "2. Download Flutter SDK for your platform"
        echo "3. Extract and add to PATH"
        echo "4. Run: flutter doctor"
        echo ""
        print_status "After installing Flutter, run this script again."
        exit 1
    fi
    
    print_success "Flutter is installed: $(flutter --version | head -n 1)"
}

# Function to check Flutter doctor
check_flutter_doctor() {
    print_status "Checking Flutter setup..."
    
    if flutter doctor | grep -q "Doctor found issues"; then
        print_warning "Flutter doctor found some issues:"
        flutter doctor
        echo ""
        print_status "Please fix the issues above before continuing."
        print_status "Run 'flutter doctor' to see detailed information."
        exit 1
    fi
    
    print_success "Flutter setup looks good!"
}

# Function to setup the project
setup_project() {
    print_status "Setting up the project..."
    
    print_status "Getting Flutter dependencies..."
    flutter pub get
    
    print_status "Generating code..."
    flutter packages pub run build_runner build --delete-conflicting-outputs
    
    print_success "Project setup completed!"
}

# Function to run the app
run_app() {
    print_status "Starting the app..."
    print_status "Available devices:"
    flutter devices
    
    echo ""
    print_status "Starting the app (press 'q' to quit, 'r' for hot reload)..."
    flutter run
}

# Main execution
main() {
    echo "🚀 Expense Tracker App - Quick Start"
    echo "===================================="
    echo ""
    
    check_flutter
    check_flutter_doctor
    setup_project
    
    echo ""
    print_success "Setup complete! Starting the app..."
    echo ""
    
    run_app
}

# Run main function
main "$@"
