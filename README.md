# recana_mobprog

#### Lab Activity 4: discussion
I added three main enhancements to improve navigation, image handling, and interactivity across the app. First, I made PostCard clickable so tapping any post on the feed smoothly navigates to DetailScreen with its full details, just like how notifications work. Second, I updated the notification items to display profile images while falling back to a default person icon whenever an image path is missing or empty. Lastly, I converted DetailScreen into a stateful widget so clicking the Like button updates and increments the like count in real time.

#### Lab Activity 3: discussion

In order to integrate th custom widgets in different screens, I seperated the reusable components like PostCard, CustomInfo, and NotificationWidget in the lib/widgets/ folder with customizable parameters. By importing these widgets into screens like NewsfeedScreen and ProfileScreen, I was able to reuse the exact same UI layouts such as displaying PostCard on both the main feed and the profile's Posts tab simply by passing different user data and images into them.

#### Lab Activity 2: discussion

I managed the newsfeed posts and notifications efficiently by using reusable NewsfeedCard and NotificationWidget components, then passing each post's or notification's information such as the name, text, date, and image path as parameters.

For the enhancement, I added support for optional photos in newsfeed posts, profile pictures in notifications, and an app bar title that changes when the Notifications tab is selected.

One challenge was that image paths were provided but the widgets were not displaying the images; I addressed this by rendering post photos with Image.asset when an image is enabled and using CircleAvatar with the supplied profile image path. I also checked that the paths match the asset filenames and that the asset folders are registered in pubspec.yaml. This made the feed and notifications easier to maintain while keeping their content and images consistent.

#### Lab Activity 1: discussion

Integrating Images in the Newsfeed

- `NewsfeedCard` uses Flutter's `Image` widget with `AssetImage` to display a post photo. 
- `hasImage` property controls whether that image is shown. 
- in `newsfeed_screen.dart`, The Bulldogs Sports Zone post sets `hasImage: true`, so its post photo, `assets/images/cdc.jpg`, is displayed. If `hasImage` is false or omitted, the card uses `SizedBox.shrink()` and does not leave a blank image area.

The post author's profile pic is separate from the photo attached to the post. `NewsfeedCard` receives the author's avatar through its `profileImage` parameter:
- Fiona Mai Recaña uses `assets/icons/dp.jpg`.
- Bulldogs Sports Zone uses `assets/icons/buszdp.jpg`.

The card displays the supplied author image inside a `CircleAvatar`. If no `profileImage` is supplied, it displays the default person icon.

The small avatar beside “Write a comment...” represents the account that would write the comment, not the post author. In this example, it uses the CCIT-SC page image, `assets/icons/ccitdp.jpg`. The path is currently set directly in `newsfeed_card.dart`, so that same CCIT-SC avatar appears on both posts.

