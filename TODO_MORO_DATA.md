# Fill Moro Tribes Data from Moro_Data.txt

## Plan:
1. Update lib/data/tribe_data.dart: Fill maguindanao, iranun, tausug, sama, badjao, jama-mapun (renamed from jamap-mapun), yakan, kagan, sangil, kalibugan, tagakaulo with data from Moro_Data.txt
2. Parse sections: GENERAL INFO, LANGUAGE, CUISINE, LITERATURE, MUSIC, TEXTILES, DANCE, VISUAL ARTS
3. Update tribe_detail_screen.dart: Replace single Culture section with 3 separate sections (Textile, Dance, Visual Arts) - each full _buildSection with cards like Cuisine
4. Update _getTribeName: 'jamap-mapun' → 'jama-mapun'
5. Test all /tribe/[moro] routes

**Status:** Ready to parse & update tribe_data.dart

