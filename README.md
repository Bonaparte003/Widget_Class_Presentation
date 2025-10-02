# SingleChildScrollView Widget Demo

A Flutter todo app demonstrating the SingleChildScrollView widget for creating scrollable content with smooth animations and custom physics.

This widget acting like a wrapper provides the ability to it's child to have scrolling abilities without the SingleChildScrollView Widget the column would be looking like this:

![Snippet2](snippet2.png)

The resulting UI would be this

![image1](image1.png)

with this display

but thanks to our SingleScrollView Widget as shown in the code snippet

![Snippet1](snippet1.png)

we have this nice scrollable Column widget.

![SingleChildScrollView Demo](screenshot.png)

## Run Instructions

1. Clone this repository!
2. Ensure Flutter is installed on your system
3. Run the following commands:
```bash
flutter pub get
flutter run
```

## Key SingleChildScrollView Attributes

This implementation showcases three important attributes of the SingleChildScrollView widget:

1. **`physics: BouncingScrollPhysics()`** - Provides iOS-style bouncing scroll behavior when reaching the scroll boundaries, creating a natural and responsive user experience.

2. **`padding: EdgeInsets.all(20)`** - Adds consistent 20-pixel padding around all sides of the scrollable content, ensuring proper spacing from container edges.

3. **`child: Column()`** - Contains the main scrollable content (todo cards) arranged vertically, allowing users to scroll through multiple todo items seamlessly.


![SingleChildScrollView Demo](screenshot.png)

*Todo app showing scrollable list of todo items with bouncing scroll physics*
