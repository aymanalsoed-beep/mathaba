-- المتون الموجودة قبل مكتبة المتون: علمها. وشروحها تُضاف في ملفات 9xx بعدها.
SET search_path = maknaz, quran, public;
UPDATE sources SET science = 'qiraat' WHERE short_title IN ('الطيبة', 'الشاطبية', 'الدرة', 'النشر', 'البدور الزاهرة') AND science IS NULL;
UPDATE sources SET science = 'qiraat', parent_source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية')
 WHERE short_title = 'الوافي' AND parent_source_id IS NULL;
UPDATE sources SET science = 'qiraat', parent_source_id = (SELECT id FROM sources WHERE short_title = 'الدرة')
 WHERE short_title = 'البهجة المرضية' AND parent_source_id IS NULL;
