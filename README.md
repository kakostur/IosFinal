# GardenMemory 🌸

A magical iOS application where every memory blooms eternal. GardenMemory helps you capture, organize, and cherish your precious moments through an enchanting garden metaphor.

## 📱 About the Project

GardenMemory is an iOS application developed as a final project for the iOS Development Introduction course. The app transforms your memories into beautiful flowers in a digital garden, allowing you to plant new memories, nurture them with emotions, and watch your garden grow over time.

## ✨ Features

### Core Functionality
- **Memory Garden**: A beautiful home screen displaying all your planted memories as blooming flowers
- **Plant New Memories**: Add photos, descriptions, and emotions to create new memory flowers
- **Memory Gallery**: Browse through all your memories in a collection view
- **Memory Details**: View individual memories with full details, photos, and associated emotions
- **Interactive Map**: Visualize your memories on a map (coming soon)
- **Settings**: Customize your garden experience

### Emotions System
Each memory can be tagged with emotions:
-  Joy
-  Peace
-  Wonder
-  Love
-  Dream
-  Warmth

## 🛠 Technical Implementation

### UI Components
- **UIButton**: Interactive buttons throughout the app with custom gradient and shadow effects
- **UILabel**: Text display for memory titles, dates, descriptions, and emotion tags
- **UIImageView**: Display memory photos and decorative garden elements
- **UITextField/UITextView**: Text input for memory descriptions and titles
- **UIDatePicker**: Select dates for memories
- **Custom UI Components**: 
  - `GradientButton`: Custom button class with gradient backgrounds
  - `ShadowButton`: Custom button with elegant shadow effects
  - `RoundedButton`: Circular buttons with customizable styling

### Auto Layout
- All screens designed using **Storyboards** with full Auto Layout implementation
- Responsive design adapting to various iPhone screen sizes
- Stack views utilized for consistent spacing and alignment
- No Auto Layout warnings or errors
- Constraints validated across all view controllers

### Navigation Structure
- **UITabBarController**: (Planned) Multi-module navigation
- **UINavigationController**: Hierarchical navigation between screens
- Modal presentations for authentication flows
- Segues for smooth transitions between view controllers

### Data Architecture
- **Firebase Authentication**: Secure user login and registration
- **Firebase Firestore**: Cloud storage for memory data
- **Core Data**: Local persistent storage for offline access
- **UserDefaults**: Store user preferences and settings

### Networking
- Firebase SDK integration for backend services
- Real-time data synchronization
- Secure authentication flow
- Error handling for network failures

### External Libraries
Managed via **CocoaPods**:
- **Firebase/Auth**: User authentication
- **Firebase/Firestore**: Cloud database
- **Lottie**: Beautiful animations for enhanced UX

## 📋 Requirements Met

### ✅ Basic UI Components
- UILabel, UIImageView, UIButton ✓
- UITextField, UITextView ✓
- Custom interactive components ✓

### ✅ Auto Layout with Storyboards
- All screens use Storyboards ✓
- Auto Layout constraints properly configured ✓
- No Interface Builder warnings ✓
- Stack Views implementation ✓

### ✅ Multi-Module Application
- UINavigationController for hierarchical navigation ✓
- Multiple view controllers managing different features ✓
- Segues and modal presentations ✓

### ✅ Data Storage
- UserDefaults for preferences ✓
- Core Data integration ✓
- Firebase cloud storage ✓

### ✅ External Libraries
- CocoaPods dependency management ✓
- Firebase SDK ✓
- Lottie for animations ✓

### 🚧 In Progress
- UITableView/UICollectionView with custom cells (Gallery view)
- Networking with URLSession for additional API integrations
- Map view implementation

## 🎨 Design

The app features a dreamy, pastel aesthetic with:
- Gradient backgrounds (blue → pink → peach)
- Soft shadows and rounded corners
- Pulsating animations for interactive elements
- Custom color scheme matching the garden theme

**Figma Design**: [View Design](https://www.figma.com/design/Q4OxjozI7lt219SYSG7wKc/Untitled?node-id=0-1&p=f&t=Azu1WvCtRcR9mA4h-0)
