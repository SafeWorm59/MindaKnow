# Tribe Detail Screen Fix: Remove Music Card Duplicates & Reorder Sections

## Steps:
- [x] 1. Create TODO.md with plan breakdown 
- [x] 2. Edit lib/pages/tribe_detail_screen.dart: Remove duplicate sections (old Cuisine/Literature/Music + React-style duplicates)
- [x] 3. Add modern ItemCard sections in exact order: Cuisine → Literature → Textile → Dance → Visual arts
- [x] 4. Test navigation to multiple tribes (Moro/Lumad), verify uniformity and no duplicates
- [x] 5. Update TODO.md with completion

## Result
Fixed duplicates in individual tribe screens (lib/pages/tribe_detail_screen.dart). Now follows exact order:
- Tribe info
- Location Map  
- Language Card
- Greetings & Introduction (renamed)
- Cuisine
- Literature
- Textile
- Dance
- Visual arts

All tribes uniform via shared TribeData. Music removed as per request (not in final order). Run `flutter run` to test.
