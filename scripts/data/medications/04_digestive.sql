-- =====================================================
-- MEDICATIONS: Digestive (Verdauung)
-- =====================================================

INSERT INTO public.medications (
    name_en, name_de, name_he,
    active_ingredient_en, active_ingredient_de, active_ingredient_he,
    strength_mg, form, category,
    instructions_en, instructions_de, instructions_he,
    description_en, description_de, description_he,
    usage_instructions_en, usage_instructions_de, usage_instructions_he,
    requires_prescription, in_stock, stock_quantity, price,
    warnings, side_effects, symptom_keywords, age_restriction, max_daily_dose
) VALUES

-- Pantoprazol
(
    'Pantoprazole 20mg', 'Pantoprazol 20mg', 'פנטופראזול 20 מ"ג',
    'Pantoprazole sodium', 'Pantoprazol-Natrium', 'פנטופראזול נתרן',
    20, 'tablet', 'digestive',
    'Take 1 tablet daily before breakfast.',
    'Nehmen Sie 1 Tablette täglich vor dem Frühstück ein.',
    'קחו טבליה אחת ביום לפני ארוחת הבוקר.',
    'Proton pump inhibitor for acid-related disorders.',
    'Protonenpumpenhemmer für säurebedingte Erkrankungen.',
    'מעכב משאבת פרוטונים להפרעות הקשורות לחומצה.',
    'Swallow whole. Do not crush or chew.',
    'Ganz schlucken. Nicht zerdrücken oder kauen.',
    'בלעו שלם. אל תרסקו או תלעסו.',
    false, true, 150, 11.99,
    ARRAY['Do not use for more than 4 weeks without medical advice', 'May mask symptoms of gastric cancer'],
    ARRAY['Headache', 'Diarrhea', 'Nausea', 'Stomach pain'],
    ARRAY['heartburn', 'acid reflux', 'GERD', 'gastritis', 'stomach acid', 'esophagitis'],
    18, '40mg'
),

-- Pantoprazol 40mg
(
    'Pantoprazole 40mg', 'Pantoprazol 40mg', 'פנטופראזול 40 מ"ג',
    'Pantoprazole sodium', 'Pantoprazol-Natrium', 'פנטופראזול נתרן',
    40, 'tablet', 'digestive',
    'Take 1 tablet daily before breakfast.',
    'Nehmen Sie 1 Tablette täglich vor dem Frühstück ein.',
    'קחו טבליה אחת ביום לפני ארוחת הבוקר.',
    'High-strength PPI for more severe acid-related conditions.',
    'Hochdosierter PPI für schwerere säurebedingte Erkrankungen.',
    'PPI במינון גבוה למצבים חמורים יותר הקשורים לחומצה.',
    'Swallow whole with water. Take at least 30 minutes before eating.',
    'Ganz mit Wasser schlucken. Mindestens 30 Minuten vor dem Essen einnehmen.',
    'בלעו שלם עם מים. קחו לפחות 30 דקות לפני האוכל.',
    true, true, 100, 18.99,
    ARRAY['Prescription required for 40mg', 'Long-term use may affect magnesium levels'],
    ARRAY['Headache', 'Diarrhea', 'Dizziness', 'Flatulence'],
    ARRAY['GERD', 'peptic ulcer', 'Zollinger-Ellison', 'severe heartburn', 'erosive esophagitis'],
    18, '40mg'
),

-- Esomeprazol
(
    'Esomeprazole 20mg', 'Esomeprazol 20mg', 'אסומפרזול 20 מ"ג',
    'Esomeprazole magnesium', 'Esomeprazol-Magnesium', 'אסומפרזול מגנזיום',
    20, 'capsule', 'digestive',
    'Take 1 capsule daily before a meal.',
    'Nehmen Sie 1 Kapsel täglich vor einer Mahlzeit ein.',
    'קחו כמוסה אחת ביום לפני ארוחה.',
    'S-isomer of omeprazole. More predictable acid suppression.',
    'S-Isomer von Omeprazol. Zuverlässigere Säurehemmung.',
    'S-איזומר של אומפרזול. דיכוי חומצה צפוי יותר.',
    'Swallow whole with water. Do not open capsule.',
    'Ganz mit Wasser schlucken. Kapsel nicht öffnen.',
    'בלעו שלם עם מים. אל תפתחו את הכמוסה.',
    false, true, 120, 14.99,
    ARRAY['May affect absorption of some medications', 'Report persistent symptoms'],
    ARRAY['Headache', 'Nausea', 'Constipation', 'Dry mouth'],
    ARRAY['heartburn', 'acid reflux', 'GERD', 'stomach ulcer', 'indigestion'],
    12, '40mg'
),

-- Ranitidin Alternative (Famotidin)
(
    'Famotidine 20mg', 'Famotidin 20mg', 'פמוטידין 20 מ"ג',
    'Famotidine', 'Famotidin', 'פמוטידין',
    20, 'tablet', 'digestive',
    'Take 1 tablet twice daily or 2 tablets at bedtime.',
    'Nehmen Sie 1 Tablette 2 mal täglich oder 2 Tabletten zur Schlafenszeit ein.',
    'קחו טבליה אחת פעמיים ביום או 2 טבליות לפני השינה.',
    'H2 blocker for heartburn and acid reduction.',
    'H2-Blocker für Sodbrennen und Säurereduktion.',
    'חוסם H2 לצרבת והפחתת חומצה.',
    'Can be taken with or without food.',
    'Kann mit oder ohne Nahrung eingenommen werden.',
    'ניתן לקחת עם או בלי אוכל.',
    false, true, 180, 8.99,
    ARRAY['Suitable for those who cannot tolerate PPIs', 'Adjust dose in kidney disease'],
    ARRAY['Headache', 'Dizziness', 'Constipation'],
    ARRAY['heartburn', 'acid indigestion', 'gastritis', 'peptic ulcer', 'GERD'],
    12, '40mg'
),

-- Famotidin 40mg
(
    'Famotidine 40mg', 'Famotidin 40mg', 'פמוטידין 40 מ"ג',
    'Famotidine', 'Famotidin', 'פמוטידין',
    40, 'tablet', 'digestive',
    'Take 1 tablet once daily at bedtime.',
    'Nehmen Sie 1 Tablette einmal täglich zur Schlafenszeit ein.',
    'קחו טבליה אחת פעם ביום לפני השינה.',
    'High-strength H2 blocker for nighttime acid control.',
    'Hochdosierter H2-Blocker für nächtliche Säurekontrolle.',
    'חוסם H2 במינון גבוה לשליטה בחומצה בלילה.',
    'Best taken before bed for overnight acid suppression.',
    'Am besten vor dem Schlafengehen für nächtliche Säurehemmung.',
    'עדיף לקחת לפני השינה לדיכוי חומצה בלילה.',
    false, true, 100, 12.99,
    ARRAY['May interact with some medications', 'Report persistent symptoms'],
    ARRAY['Headache', 'Diarrhea', 'Constipation'],
    ARRAY['nocturnal heartburn', 'night acid', 'peptic ulcer', 'GERD'],
    12, '40mg'
),

-- Gaviscon
(
    'Alginate Antacid Liquid', 'Gaviscon Liquid', 'תרחיף אלגינט נוגד חומצה',
    'Sodium alginate, Sodium bicarbonate, Calcium carbonate', 'Natriumalginat, Natriumbicarbonat, Calciumcarbonat', 'אלגינט נתרן, ביקרבונט נתרן, קלציום קרבונט',
    NULL, 'syrup', 'digestive',
    'Take 10-20ml after meals and at bedtime.',
    'Nehmen Sie 10-20ml nach den Mahlzeiten und zur Schlafenszeit ein.',
    'קחו 10-20 מ"ל אחרי הארוחות ולפני השינה.',
    'Forms a raft on stomach contents to prevent reflux.',
    'Bildet ein Floß auf dem Mageninhalt, um Reflux zu verhindern.',
    'יוצר רפסודה על תוכן הקיבה למניעת ריפלוקס.',
    'Shake well before use. Can be taken up to 4 times daily.',
    'Vor Gebrauch gut schütteln. Kann bis zu 4 mal täglich eingenommen werden.',
    'נערו היטב לפני השימוש. ניתן לקחת עד 4 פעמים ביום.',
    false, true, 100, 9.99,
    ARRAY['High sodium content', 'Not for sodium-restricted diets'],
    ARRAY['Rare - generally very safe'],
    ARRAY['heartburn', 'acid reflux', 'indigestion', 'pregnancy heartburn', 'GERD'],
    6, '80ml'
),

-- Gaviscon Tabletten
(
    'Alginate Antacid Tablets', 'Gaviscon Kautabletten', 'טבליות אלגינט נוגד חומצה',
    'Sodium alginate, Sodium bicarbonate, Calcium carbonate', 'Natriumalginat, Natriumbicarbonat, Calciumcarbonat', 'אלגינט נתרן, ביקרבונט נתרן, קלציום קרבונט',
    NULL, 'chewable_tablet', 'digestive',
    'Chew 2-4 tablets after meals and at bedtime.',
    'Kauen Sie 2-4 Tabletten nach den Mahlzeiten und zur Schlafenszeit.',
    'לעסו 2-4 טבליות אחרי הארוחות ולפני השינה.',
    'Convenient chewable tablets for reflux and heartburn.',
    'Praktische Kautabletten für Reflux und Sodbrennen.',
    'טבליות לעיסה נוחות לריפלוקס וצרבת.',
    'Chew thoroughly before swallowing.',
    'Vor dem Schlucken gründlich kauen.',
    'לעסו היטב לפני הבליעה.',
    false, true, 150, 8.49,
    ARRAY['High sodium content', 'Contains calcium - do not exceed dose'],
    ARRAY['Constipation (high calcium doses)'],
    ARRAY['heartburn', 'acid reflux', 'indigestion', 'travel heartburn'],
    6, '16 tablets'
),

-- Rennie
(
    'Calcium Carbonate Antacid', 'Rennie Antazida', 'נוגד חומצה קלציום קרבונט',
    'Calcium carbonate, Magnesium carbonate', 'Calciumcarbonat, Magnesiumcarbonat', 'קלציום קרבונט, מגנזיום קרבונט',
    680, 'chewable_tablet', 'digestive',
    'Chew 1-2 tablets when symptoms occur. Maximum 16 per day.',
    'Kauen Sie 1-2 Tabletten bei Auftreten von Symptomen. Maximal 16 pro Tag.',
    'לעסו 1-2 טבליות כשמופיעים תסמינים. מקסימום 16 ליום.',
    'Fast-acting antacid for rapid heartburn relief.',
    'Schnell wirkendes Antazidum für schnelle Linderung von Sodbrennen.',
    'נוגד חומצה מהיר פעולה להקלה מהירה מצרבת.',
    'Chew without water. Various flavors available.',
    'Ohne Wasser kauen. Verschiedene Geschmacksrichtungen verfügbar.',
    'לעסו ללא מים. זמין בטעמים שונים.',
    false, true, 250, 5.99,
    ARRAY['Do not take for more than 2 weeks continuously', 'May interact with some medications'],
    ARRAY['Constipation (excess use)', 'Stomach cramps'],
    ARRAY['heartburn', 'indigestion', 'sour stomach', 'upset stomach', 'acid stomach'],
    6, '16 tablets'
),

-- Maalox
(
    'Aluminum/Magnesium Antacid', 'Maalox Suspension', 'מעלוקס תרחיף',
    'Aluminum hydroxide, Magnesium hydroxide', 'Aluminiumhydroxid, Magnesiumhydroxid', 'אלומיניום הידרוקסיד, מגנזיום הידרוקסיד',
    NULL, 'syrup', 'digestive',
    'Take 5-10ml between meals and at bedtime.',
    'Nehmen Sie 5-10ml zwischen den Mahlzeiten und zur Schlafenszeit ein.',
    'קחו 5-10 מ"ל בין הארוחות ולפני השינה.',
    'Balanced antacid that minimizes constipation and diarrhea.',
    'Ausgewogenes Antazidum, das Verstopfung und Durchfall minimiert.',
    'נוגד חומצה מאוזן הממזער עצירות ושלשול.',
    'Shake well. May be mixed with water if desired.',
    'Gut schütteln. Kann bei Bedarf mit Wasser gemischt werden.',
    'נערו היטב. ניתן לערבב עם מים אם רוצים.',
    false, true, 80, 7.99,
    ARRAY['Aluminum may accumulate in kidney disease', 'Take 2 hours apart from other medications'],
    ARRAY['Constipation', 'Diarrhea'],
    ARRAY['heartburn', 'indigestion', 'gastritis', 'peptic ulcer'],
    6, '60ml'
),

-- Simethicon
(
    'Simethicone 80mg', 'Simeticon 80mg', 'סימטיקון 80 מ"ג',
    'Simethicone', 'Simeticon', 'סימטיקון',
    80, 'capsule', 'digestive',
    'Take 1-2 capsules after meals and at bedtime.',
    'Nehmen Sie 1-2 Kapseln nach den Mahlzeiten und zur Schlafenszeit ein.',
    'קחו 1-2 כמוסות אחרי הארוחות ולפני השינה.',
    'Anti-foaming agent for gas and bloating relief.',
    'Entschäumer für Linderung von Blähungen und Völlegefühl.',
    'סוכן נוגד קצף להקלה מגזים ונפיחות.',
    'Can be taken with antacids.',
    'Kann zusammen mit Antazida eingenommen werden.',
    'ניתן לקחת עם נוגדי חומצה.',
    false, true, 200, 6.99,
    ARRAY['Very safe - not absorbed', 'Safe in pregnancy'],
    ARRAY['Generally none - not systemically absorbed'],
    ARRAY['gas', 'bloating', 'flatulence', 'trapped wind', 'stomach discomfort'],
    0, '500mg'
),

-- Sab Simplex Tropfen
(
    'Simethicone Drops 69.19mg/ml', 'Sab Simplex Tropfen', 'טיפות סימטיקון 69.19מ"ג/מ"ל',
    'Simethicone', 'Simeticon', 'סימטיקון',
    69, 'drops', 'digestive',
    'Infants: 15 drops with each feeding. Adults: 25-50 drops.',
    'Säuglinge: 15 Tropfen zu jeder Mahlzeit. Erwachsene: 25-50 Tropfen.',
    'תינוקות: 15 טיפות עם כל האכלה. מבוגרים: 25-50 טיפות.',
    'Anti-colic drops for infants. Relieves gas pain.',
    'Anti-Kolik-Tropfen für Säuglinge. Lindert Gasschmerzen.',
    'טיפות נגד קוליק לתינוקות. מקלות על כאבי גזים.',
    'Add to bottle or give directly. Safe from birth.',
    'In Flasche geben oder direkt verabreichen. Sicher von Geburt an.',
    'הוסיפו לבקבוק או תנו ישירות. בטוח מלידה.',
    false, true, 100, 9.99,
    ARRAY['Very safe for infants', 'No known drug interactions'],
    ARRAY['None - not absorbed'],
    ARRAY['infant colic', 'baby gas', 'infant bloating', 'colic', 'newborn gas'],
    0, 'As needed'
),

-- Buscopan
(
    'Hyoscine Butylbromide 10mg', 'Buscopan 10mg', 'היוסין בוטילברומיד 10 מ"ג',
    'Hyoscine butylbromide', 'Butylscopolaminiumbromid', 'היוסין בוטילברומיד',
    10, 'tablet', 'digestive',
    'Take 1-2 tablets 3-4 times daily.',
    'Nehmen Sie 1-2 Tabletten 3-4 mal täglich ein.',
    'קחו 1-2 טבליות 3-4 פעמים ביום.',
    'Antispasmodic for stomach and intestinal cramps.',
    'Krampflöser für Magen- und Darmkrämpfe.',
    'נוגד עוויתות לעוויתות קיבה ומעיים.',
    'Swallow whole with water.',
    'Ganz mit Wasser schlucken.',
    'בלעו שלם עם מים.',
    false, true, 150, 8.99,
    ARRAY['May cause dry mouth', 'Avoid in glaucoma', 'May affect heart rate'],
    ARRAY['Dry mouth', 'Blurred vision', 'Fast heartbeat'],
    ARRAY['stomach cramps', 'intestinal spasm', 'IBS', 'colic', 'period pain', 'bladder spasm'],
    6, '80mg'
),

-- Laxans (Bisacodyl)
(
    'Bisacodyl 5mg', 'Bisacodyl 5mg (Dulcolax)', 'ביסקודיל 5 מ"ג',
    'Bisacodyl', 'Bisacodyl', 'ביסקודיל',
    5, 'tablet', 'digestive',
    'Take 1-2 tablets at bedtime. Works overnight.',
    'Nehmen Sie 1-2 Tabletten zur Schlafenszeit ein. Wirkt über Nacht.',
    'קחו 1-2 טבליות לפני השינה. פועל במהלך הלילה.',
    'Stimulant laxative for occasional constipation.',
    'Stimulierendes Abführmittel für gelegentliche Verstopfung.',
    'משלשל ממריץ לעצירות מזדמנת.',
    'Swallow whole. Do not take with milk or antacids.',
    'Ganz schlucken. Nicht mit Milch oder Antazida einnehmen.',
    'בלעו שלם. אל תקחו עם חלב או נוגדי חומצה.',
    false, true, 200, 5.49,
    ARRAY['Not for regular use', 'Do not use if you have abdominal pain', 'Works in 6-12 hours'],
    ARRAY['Abdominal cramps', 'Diarrhea'],
    ARRAY['constipation', 'occasional constipation', 'slow bowel', 'hard stool'],
    4, '10mg'
),

-- Bisacodyl Zäpfchen
(
    'Bisacodyl Suppository 10mg', 'Bisacodyl Zäpfchen 10mg', 'פתילות ביסקודיל 10 מ"ג',
    'Bisacodyl', 'Bisacodyl', 'ביסקודיל',
    10, 'suppository', 'digestive',
    'Insert 1 suppository rectally. Works in 15-60 minutes.',
    'Führen Sie 1 Zäpfchen rektal ein. Wirkt in 15-60 Minuten.',
    'הכניסו פתילה אחת דרך פי הטבעת. פועל תוך 15-60 דקות.',
    'Fast-acting rectal laxative.',
    'Schnell wirkendes rektales Abführmittel.',
    'משלשל רקטלי מהיר פעולה.',
    'For faster relief than oral form. Use when needed.',
    'Für schnellere Wirkung als orale Form. Bei Bedarf verwenden.',
    'להקלה מהירה יותר מהצורה הפומית. השתמשו לפי הצורך.',
    false, true, 60, 6.99,
    ARRAY['Not for regular use', 'May cause rectal irritation'],
    ARRAY['Rectal irritation', 'Cramps'],
    ARRAY['constipation', 'fast relief constipation', 'bowel preparation'],
    4, '10mg'
),

-- Lactulose
(
    'Lactulose Syrup 667mg/ml', 'Lactulose Sirup 667mg/ml', 'סירופ לקטולוז 667מ"ג/מ"ל',
    'Lactulose', 'Lactulose', 'לקטולוז',
    667, 'syrup', 'digestive',
    'Adults: 15-30ml daily. Children: See dosage guide.',
    'Erwachsene: 15-30ml täglich. Kinder: Siehe Dosierungsanleitung.',
    'מבוגרים: 15-30 מ"ל ביום. ילדים: ראו מדריך מינון.',
    'Osmotic laxative. Gentle, suitable for long-term use.',
    'Osmotisches Abführmittel. Sanft, geeignet für Langzeitanwendung.',
    'משלשל אוסמוטי. עדין, מתאים לשימוש ארוך טווח.',
    'Mix with juice or water. May take 2-3 days to work.',
    'Mit Saft oder Wasser mischen. Kann 2-3 Tage bis zur Wirkung dauern.',
    'ערבבו עם מיץ או מים. עלול לקחת 2-3 ימים לפעול.',
    false, true, 80, 8.99,
    ARRAY['Safe for long-term use', 'May cause initial bloating'],
    ARRAY['Bloating', 'Flatulence', 'Abdominal discomfort'],
    ARRAY['chronic constipation', 'constipation', 'hepatic encephalopathy', 'stool softener'],
    0, '60ml'
),

-- Macrogol
(
    'Macrogol 3350 Powder', 'Macrogol 3350 Pulver', 'אבקת מקרוגול 3350',
    'Macrogol 3350 (Polyethylene glycol)', 'Macrogol 3350 (Polyethylenglycol)', 'מקרוגול 3350 (פוליאתילן גליקול)',
    NULL, 'powder', 'digestive',
    'Dissolve 1 sachet in 125ml water. Take 1-3 sachets daily.',
    'Lösen Sie 1 Beutel in 125ml Wasser auf. Nehmen Sie 1-3 Beutel täglich.',
    'המיסו שקית אחת ב-125 מ"ל מים. קחו 1-3 שקיות ביום.',
    'Osmotic laxative. Does not cause dependence.',
    'Osmotisches Abführmittel. Verursacht keine Abhängigkeit.',
    'משלשל אוסמוטי. לא גורם לתלות.',
    'Dissolve completely before drinking.',
    'Vor dem Trinken vollständig auflösen.',
    'המיסו לחלוטין לפני השתייה.',
    false, true, 100, 12.99,
    ARRAY['Works in 1-2 days', 'Safe for long-term use'],
    ARRAY['Bloating', 'Abdominal discomfort', 'Nausea'],
    ARRAY['chronic constipation', 'fecal impaction', 'bowel preparation', 'constipation'],
    12, '3 sachets'
),

-- Macrogol mit Elektrolyten
(
    'Macrogol 3350 with Electrolytes', 'Movicol (Macrogol + Elektrolyte)', 'מקרוגול 3350 עם אלקטרוליטים',
    'Macrogol 3350, Sodium chloride, Sodium bicarbonate, Potassium chloride', 'Macrogol 3350, Natriumchlorid, Natriumbicarbonat, Kaliumchlorid', 'מקרוגול 3350, נתרן כלורי, ביקרבונט נתרן, אשלגן כלורי',
    NULL, 'powder', 'digestive',
    'Dissolve 1 sachet in 125ml water. Take 1-3 sachets daily.',
    'Lösen Sie 1 Beutel in 125ml Wasser auf. Nehmen Sie 1-3 Beutel täglich.',
    'המיסו שקית אחת ב-125 מ"ל מים. קחו 1-3 שקיות ביום.',
    'Balanced osmotic laxative with electrolytes.',
    'Ausgewogenes osmotisches Abführmittel mit Elektrolyten.',
    'משלשל אוסמוטי מאוזן עם אלקטרוליטים.',
    'May be flavored. Drink additional fluids.',
    'Kann aromatisiert werden. Zusätzliche Flüssigkeit trinken.',
    'ניתן לתת טעם. שתו נוזלים נוספים.',
    false, true, 80, 14.99,
    ARRAY['Maintains electrolyte balance', 'Works in 1-2 days'],
    ARRAY['Bloating', 'Abdominal pain', 'Nausea'],
    ARRAY['chronic constipation', 'fecal impaction', 'elderly constipation', 'opioid constipation'],
    12, '3 sachets'
),

-- Flohsamen (Psyllium)
(
    'Psyllium Husk Powder', 'Flohsamenschalen Pulver', 'אבקת קליפות פסיליום',
    'Psyllium husk (Plantago ovata)', 'Flohsamenschalen (Plantago ovata)', 'קליפות פסיליום (פלנטגו אובטה)',
    NULL, 'powder', 'digestive',
    'Mix 1 teaspoon with 250ml water. Take 1-3 times daily.',
    'Mischen Sie 1 Teelöffel mit 250ml Wasser. 1-3 mal täglich einnehmen.',
    'ערבבו כפית אחת עם 250 מ"ל מים. קחו 1-3 פעמים ביום.',
    'Natural bulk-forming fiber laxative.',
    'Natürliches Ballaststoff-Abführmittel.',
    'משלשל סיבים תזונתיים טבעי.',
    'Drink plenty of water. Take at least 2 hours from medications.',
    'Viel Wasser trinken. Mindestens 2 Stunden Abstand zu Medikamenten.',
    'שתו הרבה מים. קחו לפחות שעתיים מתרופות אחרות.',
    false, true, 120, 11.99,
    ARRAY['Must drink adequate water', 'May reduce absorption of medications'],
    ARRAY['Bloating initially', 'Gas'],
    ARRAY['constipation', 'IBS', 'fiber supplement', 'cholesterol', 'diarrhea', 'hemorrhoids'],
    6, '30g'
),

-- Probiotika
(
    'Probiotic Complex 10 Billion CFU', 'Probiotika Komplex 10 Milliarden KBE', 'פרוביוטיקה מורכבת 10 מיליארד יחידות',
    'Lactobacillus, Bifidobacterium strains', 'Lactobacillus, Bifidobacterium Stämme', 'זני לקטובצילוס, ביפידובקטריום',
    NULL, 'capsule', 'digestive',
    'Take 1 capsule daily with food.',
    'Nehmen Sie 1 Kapsel täglich mit dem Essen ein.',
    'קחו כמוסה אחת ביום עם אוכל.',
    'Multi-strain probiotic for digestive and immune health.',
    'Mehrfach-Stamm-Probiotikum für Verdauungs- und Immungesundheit.',
    'פרוביוטיקה מרובת זנים לבריאות העיכול והחיסון.',
    'Store in refrigerator. Can be taken during antibiotic treatment.',
    'Im Kühlschrank aufbewahren. Kann während Antibiotikabehandlung eingenommen werden.',
    'אחסנו במקרר. ניתן לקחת במהלך טיפול אנטיביוטי.',
    false, true, 80, 19.99,
    ARRAY['Store refrigerated', 'Take 2 hours apart from antibiotics'],
    ARRAY['Mild bloating initially', 'Gas'],
    ARRAY['probiotic', 'gut health', 'antibiotic diarrhea', 'IBS', 'immune support', 'digestive health'],
    0, '1 capsule'
),

-- Perenterol (Saccharomyces)
(
    'Saccharomyces boulardii 250mg', 'Perenterol 250mg', 'סכרומיצס בולרדי 250 מ"ג',
    'Saccharomyces boulardii', 'Saccharomyces boulardii', 'סכרומיצס בולרדי',
    250, 'capsule', 'digestive',
    'Take 1-2 capsules 1-2 times daily.',
    'Nehmen Sie 1-2 Kapseln 1-2 mal täglich ein.',
    'קחו 1-2 כמוסות 1-2 פעמים ביום.',
    'Probiotic yeast for diarrhea prevention and treatment.',
    'Probiotische Hefe zur Vorbeugung und Behandlung von Durchfall.',
    'שמר פרוביוטי למניעה וטיפול בשלשול.',
    'Can be taken with or without food. Open capsule for children.',
    'Kann mit oder ohne Nahrung eingenommen werden. Kapsel für Kinder öffnen.',
    'ניתן לקחת עם או בלי אוכל. פתחו כמוסה לילדים.',
    false, true, 100, 16.99,
    ARRAY['Do not take with very hot drinks', 'Safe during antibiotics'],
    ARRAY['Generally well tolerated', 'Flatulence (rare)'],
    ARRAY['diarrhea', 'antibiotic diarrhea', 'traveler diarrhea', 'IBS diarrhea', 'C. difficile'],
    2, '1000mg'
),

-- Ondansetron (gegen Übelkeit)
(
    'Ondansetron 4mg', 'Ondansetron 4mg', 'אונדנסטרון 4 מ"ג',
    'Ondansetron', 'Ondansetron', 'אונדנסטרון',
    4, 'tablet', 'digestive',
    'Take 1-2 tablets every 8 hours as needed.',
    'Nehmen Sie 1-2 Tabletten alle 8 Stunden nach Bedarf.',
    'קחו 1-2 טבליות כל 8 שעות לפי הצורך.',
    'Anti-nausea medication. Serotonin blocker.',
    'Anti-Übelkeits-Medikament. Serotonin-Blocker.',
    'תרופה נגד בחילה. חוסם סרוטונין.',
    'Can be taken with or without food.',
    'Kann mit oder ohne Nahrung eingenommen werden.',
    'ניתן לקחת עם או בלי אוכל.',
    true, true, 40, 24.99,
    ARRAY['Prescription required', 'May cause headache', 'ECG changes possible'],
    ARRAY['Headache', 'Constipation', 'Fatigue'],
    ARRAY['nausea', 'vomiting', 'chemotherapy nausea', 'post-operative nausea'],
    4, '24mg'
),

-- Metoclopramid
(
    'Metoclopramide 10mg', 'Metoclopramid 10mg', 'מטוקלופרמיד 10 מ"ג',
    'Metoclopramide hydrochloride', 'Metoclopramidhydrochlorid', 'מטוקלופרמיד הידרוכלוריד',
    10, 'tablet', 'digestive',
    'Take 1 tablet 30 minutes before meals, up to 3 times daily.',
    'Nehmen Sie 1 Tablette 30 Minuten vor den Mahlzeiten ein, bis zu 3 mal täglich.',
    'קחו טבליה אחת 30 דקות לפני הארוחות, עד 3 פעמים ביום.',
    'Anti-nausea and gastric motility agent.',
    'Anti-Übelkeits- und Magenentleerungsmittel.',
    'סוכן נגד בחילה ולהאצת ריקון הקיבה.',
    'Take before meals. Short-term use only.',
    'Vor den Mahlzeiten einnehmen. Nur zur Kurzzeitanwendung.',
    'קחו לפני הארוחות. לשימוש קצר טווח בלבד.',
    true, true, 60, 9.99,
    ARRAY['Prescription required', 'Maximum 5 days use', 'Risk of movement disorders'],
    ARRAY['Drowsiness', 'Restlessness', 'Diarrhea'],
    ARRAY['nausea', 'vomiting', 'gastroparesis', 'delayed gastric emptying', 'migraine nausea'],
    18, '30mg'
),

-- Dimenhydrinat
(
    'Dimenhydrinate 50mg', 'Dimenhydrinat 50mg (Vomex)', 'דימנהידרינאט 50 מ"ג',
    'Dimenhydrinate', 'Dimenhydrinat', 'דימנהידרינאט',
    50, 'tablet', 'digestive',
    'Take 1-2 tablets every 4-6 hours. Maximum 400mg per day.',
    'Nehmen Sie 1-2 Tabletten alle 4-6 Stunden. Maximal 400mg pro Tag.',
    'קחו 1-2 טבליות כל 4-6 שעות. מקסימום 400 מ"ג ליום.',
    'Antihistamine for nausea, vomiting, and motion sickness.',
    'Antihistamin gegen Übelkeit, Erbrechen und Reisekrankheit.',
    'אנטיהיסטמין נגד בחילה, הקאות ומחלת תנועה.',
    'May cause drowsiness. Take before travel for motion sickness.',
    'Kann Schläfrigkeit verursachen. Vor der Reise für Reisekrankheit einnehmen.',
    'עלול לגרום לנמנום. קחו לפני נסיעה למחלת תנועה.',
    false, true, 120, 7.99,
    ARRAY['Causes drowsiness', 'Do not drive', 'Avoid alcohol'],
    ARRAY['Drowsiness', 'Dry mouth', 'Blurred vision'],
    ARRAY['nausea', 'vomiting', 'motion sickness', 'sea sickness', 'car sickness', 'vertigo'],
    6, '400mg'
),

-- Kohletabletten
(
    'Activated Charcoal 250mg', 'Aktivkohle 250mg', 'פחם פעיל 250 מ"ג',
    'Activated charcoal', 'Aktivkohle', 'פחם פעיל',
    250, 'tablet', 'digestive',
    'Take 2-4 tablets after meals or when needed.',
    'Nehmen Sie 2-4 Tabletten nach den Mahlzeiten oder bei Bedarf.',
    'קחו 2-4 טבליות אחרי הארוחות או לפי הצורך.',
    'Absorbs toxins and gases in the digestive tract.',
    'Absorbiert Giftstoffe und Gase im Verdauungstrakt.',
    'סופח רעלים וגזים במערכת העיכול.',
    'Take 2 hours apart from medications - reduces absorption.',
    '2 Stunden Abstand zu Medikamenten einhalten - reduziert Aufnahme.',
    'קחו במרווח של שעתיים מתרופות - מפחית ספיגה.',
    false, true, 150, 6.99,
    ARRAY['Do not take with medications', 'May cause black stools', 'Not for poisoning without medical advice'],
    ARRAY['Constipation', 'Black stools'],
    ARRAY['diarrhea', 'gas', 'bloating', 'food poisoning', 'stomach upset'],
    6, '4g'
)

ON CONFLICT (name_en) DO NOTHING;
