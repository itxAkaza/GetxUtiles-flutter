import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxlearn/Screen/Screen2.dart';
import 'package:getxlearn/Theme/Dark_Theme.dart';
import 'package:getxlearn/Theme/Light_Theme.dart';

class Home1Screen extends StatefulWidget {
  const Home1Screen({super.key});

  @override
  State<Home1Screen> createState() => _Home1ScreenState();
}

class _Home1ScreenState extends State<Home1Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("GetX practice 1",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),

      body: Column(
        children: [

          Card(
            child: ListTile(
              title: Text("getx Dialog alert"),
              subtitle: Text("custom dialog"),
              onTap: (){
                Get.defaultDialog(
                  title: "My Dialog",
                  titleStyle: TextStyle(color: Colors.white),
                  titlePadding: EdgeInsets.symmetric(vertical: 8),
                  contentPadding: EdgeInsets.symmetric(horizontal: 3,vertical: 20),

                  content: Column(
                    children: [
                      Text("For content. ",style: TextStyle(color: Colors.white)),
                      Text("It is for the custom content ",style: TextStyle(color: Colors.white)),
                    ],
                  ),
                  confirm: TextButton(
                      onPressed: (){
                        Get.back();
                      },
                      child: Text("confirm",style: TextStyle(color: Colors.green),)
                  ),
                  cancel: TextButton(
                      onPressed: (){
                        Get.back();
                      },
                      child: Text("Cancel",style: TextStyle(color: Colors.red),)
                  ),
                  backgroundColor: Colors.teal,
                  buttonColor: Colors.black.withOpacity(0.5)


                );
              },
            ),
          ),
          SizedBox(height: 10,),
          Card(
            child: ListTile(
              title: Text("getx Bottom sheet"),
              subtitle: Text("Light and Dark Mode"),
              onTap: (){
                Get.bottomSheet(
                  backgroundColor: Colors.teal,
                    barrierColor: Colors.black.withOpacity(0.5),
                 // isScrollControlled: true,
                  Container(
                  //  height: 80, for height adjust
                    child: Column(
                      children: [

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListTile(
                            title: Text("Light Mode",style: TextStyle(color: Colors.white),),
                            leading: Icon(Icons.light_mode,color: Colors.white),
                            onTap: (){
                              Get.changeTheme(LightMode);

                            },
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListTile(
                            title: Text("Dark Mode",style: TextStyle(color: Colors.white)),
                            leading: Icon(Icons.dark_mode,color: Colors.white,),
                            onTap: (){
                              Get.changeTheme(DarkMode);

                            },
                          ),
                        ),


                      ],
                    ),


                  )

                );

              },
            ),
          ),

          Center(
            child: TextButton(
                onPressed: (){
                  // Get.to(Screen2(data: "<- ->",));
                  
                  Get.toNamed("/Screen2",arguments: [
                    "<- ->"
                  ]);
                },
                child: Text("Getx Screen 2")
            ),
          )

        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Get.snackbar(
                "Get x", //title_text=>Text for customization
                "Practice Snack Bar",
                duration: const Duration(seconds: 3),
              snackPosition: SnackPosition.TOP,
              backgroundColor: Colors.blue,
              backgroundGradient: LinearGradient(
                  colors: [
                    Colors.teal,
                    Colors.tealAccent
                  ]
              ),
              icon: Icon(Icons.access_time_outlined,
              color: Colors.white,
              ),
              colorText: Colors.white,
              shouldIconPulse: true,
              margin: EdgeInsets.symmetric(horizontal: 8,vertical: 80),
              borderRadius: 8,
              snackStyle: SnackStyle.FLOATING,
              barBlur: 3

            );
          },
        child: Icon(Icons.add_rounded),
      ),

    );
  }
}




//------------SnackBar-------------------
// Required Parameters
// title (String?): The bold headline of the Snackbar (e.g., "Error"). Hint: Short, clear text for the main message title.
// message (String?): The detailed text below the title (e.g., "Something went wrong!"). Hint: Describes the notification's purpose.
// Optional Parameters
// titleText (Widget?): Custom widget for the title instead of plain text. Hint: Use for custom styles or icons in the title.
// messageText (Widget?): Custom widget for the message. Hint: Allows rich formatting for the message content.
// colorText (Color?): Text color for title and message. Hint: Matches text to your app’s theme (e.g., Colors.white).
// backgroundColor (Color?): Background color of the Snackbar. Hint: Use vibrant colors for visibility (e.g., Colors.red).
// icon (Widget?): Icon or widget on the left of the Snackbar. Hint: Adds visual cues (e.g., Icon(Icons.check)).
// shouldIconPulse (bool?): Makes the icon pulse with animation. Hint: Set to true for dynamic effect (default: true).
// maxWidth (double?): Limits the Snackbar’s width. Hint: Useful for large screens (e.g., 400.0).
// margin (EdgeInsetsGeometry?): Outer spacing from screen edges. Hint: Prevents overlap with UI (e.g., EdgeInsets.all(10)).
// padding (EdgeInsetsGeometry?): Internal spacing for content. Hint: Adjusts text/icon spacing (e.g., EdgeInsets.all(16)).
// borderRadius (double?): Rounds Snackbar corners. Hint: Softens edges (e.g., 10.0).
// borderColor (Color?): Border color around Snackbar. Hint: Highlights edges (e.g., Colors.blue).
// borderWidth (double?): Thickness of the border. Hint: Pairs with borderColor (e.g., 2.0).
// showProgressIndicator (bool?): Shows a loading spinner. Hint: Indicates ongoing tasks (default: false).
// progressIndicatorController (AnimationController?): Customizes progress indicator animation. Hint: For advanced animation control.
// progressIndicatorBackgroundColor (Color?): Background color of the progress indicator. Hint: Matches spinner to theme.
// progressIndicatorValueColor (Animation<Color>?): Color of the progress indicator’s animation. Hint: Customizes spinner color.
// snackPosition (SnackPosition?): Where the Snackbar appears (TOP or BOTTOM). Hint: TOP for alerts, BOTTOM for standard (default: BOTTOM).
// snackStyle (SnackStyle?): Floating or grounded behavior. Hint: FLOATING hovers, GROUNDED sticks to edge (default: FLOATING).
// forwardAnimationCurve (Curve?): Entrance animation curve. Hint: Smoothens entry (e.g., Curves.easeIn).
// reverseAnimationCurve (Curve?): Exit animation curve. Hint: Smoothens dismissal (e.g., Curves.easeOut).
// duration (Duration?): How long the Snackbar stays visible. Hint: Set time (e.g., Duration(seconds: 3)).
// barBlur (double?): Blurs the Snackbar’s background. Hint: Adds frosted glass effect (e.g., 10.0).
// backgroundGradient (Gradient?): Gradient background instead of solid color. Hint: Stylish alternative (e.g., LinearGradient).
// onTap (Function(GetSnackBar)?): Callback when Snackbar is tapped. Hint: Adds interactivity (e.g., navigate or log).
// mainButton (Widget?): Action button (e.g., “Undo”). Hint: Adds clickable action (e.g., TextButton).
// onVisible (VoidCallback?): Callback when Snackbar appears. Hint: Triggers logic on display.
// isDismissible (bool?): Allows swipe/tap dismissal. Hint: Set to false to lock Snackbar (default: true).
// dismissDirection (DismissDirection?): Swipe direction to dismiss. Hint: Controls swipe behavior (e.g., DismissDirection.horizontal).
// animationDuration (Duration?): Duration of entrance/exit animations. Hint: Shortens or extends animations (e.g., Duration(seconds: 1)).
// overlayBlur (double?): Blurs the entire screen behind the Snackbar. Hint: Focuses attention (e.g., 5.0).
// overlayColor (Color?): Overlay color behind the Snackbar. Hint: Dims background (e.g., Colors.black.withOpacity(0.2)).
// userInputForm (Widget?): Adds a form (e.g., TextField) to the Snackbar. Hint: For user input prompts.



//----------dialog-------------------------
// title (String?): Dialog headline (e.g., "Error").
// middleText (String?): Main message text.
// content (Widget?): Custom content widget (e.g., form or image).
// textConfirm/textCancel (String?): Confirm/cancel button text.
// onConfirm/onCancel (VoidCallback?): Callbacks for button presses.
// confirm/cancel (Widget?): Custom button widgets.
// backgroundColor (Color?): Dialog background color.
// radius (double?): Corner radius for rounded edges.
// barrierDismissible (bool?): Allows tap outside to dismiss (default: true).
// barrierColor (Color?): Overlay color (e.g., semi-transparent black).
// titleStyle/middleTextStyle (TextStyle?): Text styles for title/content.
// titlePadding/contentPadding/actionsPadding (Edge
//Customaction [TextButton(...), ElevatedButton(...)]).

//text confim/text cancel


//------------------Bottom sheet---------------------------
// Parameters of Get.bottomSheet()
//
// child (Widget, required)
// What it does: The content of the bottom sheet (e.g., Container, Column, ListView).
// Hint: Use to define the UI, like text, buttons, or forms (e.g., Container(child: Text("Hello"))).
// backgroundColor (Color?)
// What it does: Sets the background color of the bottom sheet.
// Hint: Matches the app’s theme (e.g., Colors.white).medium.com
// elevation (double?)
// What it does: Adds a shadow effect to elevate the bottom sheet.
// Hint: Higher values increase shadow depth (e.g., 20.0).androidcoding.in
// shape (ShapeBorder?)
// What it does: Defines the bottom sheet’s shape, typically for rounded corners.
// Hint: Use RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)) for rounded top edges.androidcoding.in
// clipBehavior (Clip?)
// What it does: Controls content clipping (e.g., Clip.hardEdge for sharp clipping).
// Hint: Rarely needed unless custom shapes overflow.
// barrierColor (Color?)
// What it does: Sets the overlay (scrim) color behind the bottom sheet.
// Hint: Use semi-transparent colors (e.g., Colors.red[50]) for dimming.geeksforgeeks.org
// isDismissible (bool?)
// What it does: Allows dismissal by tapping outside the bottom sheet.
// Hint: Set to false to lock the sheet (default: true).geeksforgeeks.org
// enableDrag (bool?)
// What it does: Allows dragging the sheet to dismiss it.
// Hint: Set to false to prevent drag dismissal (default: true).geeksforgeeks.org
// isScrollControlled (bool?)
// What it does: Enables full-screen or scrollable content (e.g., for ListView or GridView).
// Hint: Set to true for dynamic height or scrolling (default: false).api.flutter.dev
// ignoreSafeArea (bool?)
// What it does: If true, the bottom sheet ignores SafeArea constraints.
// Hint: Use false to respect status bar or notch (default: true).
// useRootNavigator (bool?)
// What it does: Uses the root navigator for displaying the bottom sheet.
// Hint: Set to true to show above all content (default: false).


// Customization: Use shape and backgroundColor for a polished look.geeksforgeeks.org
// Dynamic Height: Set isScrollControlled: true for scrollable or full-height content.github.com
// State Updates: Use Obx() or StatefulBuilder for reactive UI updates.stackoverflow.com
// Navigation: Ensure Get.back() is used to close the sheet properly.deku.posstree.com
// Persistent Sheets: For persistent bottom sheets, use Flutter’s Scaffold.bottomSheet instead, as GetX lacks direct support.github.com