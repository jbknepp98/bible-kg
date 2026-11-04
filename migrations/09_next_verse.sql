-- nextVerse (library bible-text): each verse paired with the verse that follows it in canonical order, across
-- chapter and book boundaries (Malachi 4:6 -> Matthew 1:1). The last verse (Revelation 22:21) has no row.
-- Feeds Connect topic NextVerse/[Book] on bible-pg (con_445bf6). 31,101 rows. Safe to re-run.
SET search_path TO bible;
BEGIN;

CREATE OR REPLACE VIEW bible.v_atlas_next_verse AS
 SELECT book_id,
    chapter_number,
    verse_number,
    next_book_id,
    next_chapter_number,
    next_verse_number
   FROM ( SELECT v.book_id,
            v.chapter_number,
            v.verse_number,
            lead(v.book_id) OVER w AS next_book_id,
            lead(v.chapter_number) OVER w AS next_chapter_number,
            lead(v.verse_number) OVER w AS next_verse_number
           FROM bible.verse v
          WINDOW w AS (ORDER BY v.verse_sort)) s
  WHERE next_book_id IS NOT NULL;

GRANT SELECT ON bible.v_atlas_next_verse TO timebase_reader;

COMMIT;
