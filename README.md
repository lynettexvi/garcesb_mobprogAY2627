# garces_lab1a

## Lab Activity 3: Discussion

I integrated the profile, post, notification, and button widgets by importing
them into their respective screens and reusing the same components across
different tabs. Provider is used to manage profile name and follower/following
values, while asset and network images use fallback widgets when a value is
missing or cannot be loaded.

Challenges included replacing existing card and notification classes safely,
handling invalid image paths, and maintaining consistent layout across the
news feed and profile screen. I addressed these by creating reusable
`PostCard`, `CustomInformation`, `CustomButton`, and image fallback helpers.

## Lab Activity 4: Discussion

I made each post card open a detail screen that displays the selected post and
its information. The Like button on the detail screen updates the like count
immediately. Notification avatars display the supplied profile image, with a
person icon shown when the image is missing or cannot be loaded.

The main challenge was passing the selected post's data into the detail screen
while keeping the reusable post card usable in both the news feed and profile.
I handled this by passing the post fields when navigating, and by keeping the
like counter in the detail screen's state.
