# recana_mobprog

I managed the newsfeed posts and notifications efficiently by using reusable `NewsfeedCard` and `NotificationWidget` components, then passing each post's or notification's information such as the name, text, date, and image path as parameters. 

For the enhancement, I added support for optional photos in newsfeed posts, profile pictures in notifications, and an app bar title that changes when the Notifications tab is selected.

One challenge was that image paths were provided but the widgets were not displaying the images; I addressed this by rendering post photos with `Image.asset` when an image is enabled and using `CircleAvatar` with the supplied profile image path. I also checked that the paths match the asset filenames and that the asset folders are registered in `pubspec.yaml`. This made the feed and notifications easier to maintain while keeping their content and images consistent.
