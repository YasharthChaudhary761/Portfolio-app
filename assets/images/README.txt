Place project screenshots / profile photo here, e.g.:
  profile.jpg
  project_fintrack.png
  project_collabboard.png
  project_healthpulse.png
  project_devlink.png

The app currently renders elegant gradient placeholders for project
images so it runs out-of-the-box with zero binary assets required.
Drop real images in this folder and swap the Icon() placeholders in
lib/widgets/project_card.dart and lib/screens/project_detail_screen.dart
for Image.asset(project.imageUrl) to use them.
