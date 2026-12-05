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
`PostCard`, `CustomInfo`, `CustomButton`, and image fallback helpers.
