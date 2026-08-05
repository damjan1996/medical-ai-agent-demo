-- =====================================================
-- MEDICATIONS: Allergy (Allergien)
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

-- Fexofenadin
(
    'Fexofenadine 180mg', 'Fexofenadin 180mg', 'פקסופנדין 180 מ"ג',
    'Fexofenadine hydrochloride', 'Fexofenadinhydrochlorid', 'פקסופנדין הידרוכלוריד',
    180, 'tablet', 'allergy',
    'Take 1 tablet once daily.',
    'Nehmen Sie 1 Tablette einmal täglich ein.',
    'קחו טבליה אחת פעם ביום.',
    'Non-drowsy antihistamine for hay fever and chronic urticaria.',
    'Nicht müde machendes Antihistaminikum für Heuschnupfen und chronische Urtikaria.',
    'אנטיהיסטמין שלא גורם לנמנום לקדחת השחת ואורטיקריה כרונית.',
    'Can be taken with or without food. Avoid grapefruit juice.',
    'Kann mit oder ohne Nahrung eingenommen werden. Grapefruitsaft vermeiden.',
    'ניתן לקחת עם או בלי אוכל. הימנעו ממיץ אשכוליות.',
    false, true, 150, 12.99,
    ARRAY['Avoid grapefruit juice - affects absorption', 'No known drowsiness'],
    ARRAY['Headache', 'Nausea', 'Dizziness (rare)'],
    ARRAY['hay fever', 'allergic rhinitis', 'hives', 'urticaria', 'seasonal allergy', 'pollen allergy'],
    12, '180mg'
),

-- Fexofenadin 120mg
(
    'Fexofenadine 120mg', 'Fexofenadin 120mg', 'פקסופנדין 120 מ"ג',
    'Fexofenadine hydrochloride', 'Fexofenadinhydrochlorid', 'פקסופנדין הידרוכלוריד',
    120, 'tablet', 'allergy',
    'Take 1 tablet once daily.',
    'Nehmen Sie 1 Tablette einmal täglich ein.',
    'קחו טבליה אחת פעם ביום.',
    'Non-drowsy antihistamine for seasonal allergies.',
    'Nicht müde machendes Antihistaminikum für saisonale Allergien.',
    'אנטיהיסטמין שלא גורם לנמנום לאלרגיות עונתיות.',
    'Can be taken with or without food.',
    'Kann mit oder ohne Nahrung eingenommen werden.',
    'ניתן לקחת עם או בלי אוכל.',
    false, true, 180, 10.99,
    ARRAY['Avoid grapefruit juice'],
    ARRAY['Headache', 'Drowsiness (rare)'],
    ARRAY['hay fever', 'seasonal allergy', 'sneezing', 'runny nose', 'itchy eyes'],
    6, '120mg'
),

-- Desloratadin
(
    'Desloratadine 5mg', 'Desloratadin 5mg', 'דסלוראטדין 5 מ"ג',
    'Desloratadine', 'Desloratadin', 'דסלוראטדין',
    5, 'tablet', 'allergy',
    'Take 1 tablet once daily.',
    'Nehmen Sie 1 Tablette einmal täglich ein.',
    'קחו טבליה אחת פעם ביום.',
    'Long-acting, non-sedating antihistamine. Active metabolite of loratadine.',
    'Lang wirkendes, nicht sedierendes Antihistaminikum. Aktiver Metabolit von Loratadin.',
    'אנטיהיסטמין ארוך פעולה ללא הרדמה. מטבוליט פעיל של לוראטדין.',
    'Effective within 1 hour. Lasts 24 hours.',
    'Wirksam innerhalb 1 Stunde. Wirkt 24 Stunden.',
    'יעיל תוך שעה. פועל 24 שעות.',
    false, true, 200, 11.49,
    ARRAY['Very low sedation risk', 'Safe for most people'],
    ARRAY['Dry mouth', 'Fatigue (rare)', 'Headache'],
    ARRAY['allergy', 'allergic rhinitis', 'hives', 'urticaria', 'sneezing', 'itchy eyes', 'hay fever'],
    2, '5mg'
),

-- Desloratadin Sirup
(
    'Desloratadine Syrup 0.5mg/ml', 'Desloratadin Sirup 0,5mg/ml', 'סירופ דסלוראטדין 0.5מ"ג/מ"ל',
    'Desloratadine', 'Desloratadin', 'דסלוראטדין',
    0.5, 'syrup', 'allergy',
    'Children 1-5 years: 2.5ml daily. 6-11 years: 5ml daily.',
    'Kinder 1-5 Jahre: 2,5ml täglich. 6-11 Jahre: 5ml täglich.',
    'ילדים 1-5 שנים: 2.5 מ"ל ביום. 6-11 שנים: 5 מ"ל ביום.',
    'Child-friendly antihistamine syrup for allergies.',
    'Kinderfreundlicher Antihistamin-Sirup für Allergien.',
    'סירופ אנטיהיסטמין ידידותי לילדים לאלרגיות.',
    'Use measuring syringe provided. Can be taken with or without food.',
    'Beiliegende Dosierspritze verwenden. Kann mit oder ohne Nahrung eingenommen werden.',
    'השתמשו במזרק המדידה המצורף. ניתן לקחת עם או בלי אוכל.',
    false, true, 60, 13.99,
    ARRAY['For children over 1 year', 'Sugar-free formulation available'],
    ARRAY['Generally well tolerated'],
    ARRAY['children allergy', 'hay fever children', 'allergic rhinitis children', 'hives children'],
    1, '5ml'
),

-- Levocetirizin
(
    'Levocetirizine 5mg', 'Levocetirizin 5mg', 'לבוצטיריזין 5 מ"ג',
    'Levocetirizine dihydrochloride', 'Levocetirizindihydrochlorid', 'לבוצטיריזין דיהידרוכלוריד',
    5, 'tablet', 'allergy',
    'Take 1 tablet once daily in the evening.',
    'Nehmen Sie 1 Tablette einmal täglich am Abend ein.',
    'קחו טבליה אחת פעם ביום בערב.',
    'Active form of cetirizine. More potent at lower doses.',
    'Aktive Form von Cetirizin. Wirksamer bei niedrigeren Dosen.',
    'הצורה הפעילה של צטיריזין. יעיל יותר במינונים נמוכים.',
    'Evening dosing recommended as may cause mild drowsiness.',
    'Abendliche Einnahme empfohlen, da leichte Schläfrigkeit möglich.',
    'מומלץ לקחת בערב כי עלול לגרום לנמנום קל.',
    false, true, 180, 10.49,
    ARRAY['May cause drowsiness in some people', 'Avoid alcohol'],
    ARRAY['Drowsiness', 'Dry mouth', 'Fatigue'],
    ARRAY['allergy', 'hay fever', 'urticaria', 'allergic rhinitis', 'itching', 'sneezing'],
    6, '5mg'
),

-- Dimetinden Tropfen
(
    'Dimetindene Drops 1mg/ml', 'Fenistil Tropfen 1mg/ml', 'טיפות דימטינדן 1מ"ג/מ"ל',
    'Dimetindene maleate', 'Dimetindenmaleat', 'דימטינדן מאלאט',
    1, 'drops', 'allergy',
    'Adults: 20-40 drops 3 times daily. Children: See dosage table.',
    'Erwachsene: 20-40 Tropfen 3 mal täglich. Kinder: Siehe Dosierungstabelle.',
    'מבוגרים: 20-40 טיפות 3 פעמים ביום. ילדים: ראו טבלת מינון.',
    'First-generation antihistamine drops for various allergic conditions.',
    'Antihistamin-Tropfen der ersten Generation für verschiedene allergische Zustände.',
    'טיפות אנטיהיסטמין מהדור הראשון למצבי אלרגיה שונים.',
    'May be added to food or drink. Use dropper provided.',
    'Kann Speisen oder Getränken zugegeben werden. Beiliegenden Tropfer verwenden.',
    'ניתן להוסיף לאוכל או שתייה. השתמשו בטפטפת המצורפת.',
    false, true, 100, 8.99,
    ARRAY['Causes drowsiness', 'Do not drive', 'Avoid alcohol'],
    ARRAY['Drowsiness', 'Dry mouth', 'Dizziness'],
    ARRAY['allergy', 'itching', 'insect bites', 'urticaria', 'eczema', 'skin allergy'],
    1, '6mg'
),

-- Fenistil Gel
(
    'Dimetindene Gel 0.1%', 'Fenistil Gel 0,1%', 'ג''ל דימטינדן 0.1%',
    'Dimetindene maleate', 'Dimetindenmaleat', 'דימטינדן מאלאט',
    1, 'cream', 'allergy',
    'Apply a thin layer to affected area 2-4 times daily.',
    'Tragen Sie eine dünne Schicht 2-4 mal täglich auf die betroffene Stelle auf.',
    'מרחו שכבה דקה על האזור הפגוע 2-4 פעמים ביום.',
    'Topical antihistamine gel for itching and insect bites.',
    'Topisches Antihistamin-Gel gegen Juckreiz und Insektenstiche.',
    'ג''ל אנטיהיסטמין מקומי לגרד ועקיצות חרקים.',
    'For external use only. Avoid sun exposure on treated area.',
    'Nur zur äußerlichen Anwendung. Sonneneinstrahlung auf behandelter Stelle vermeiden.',
    'לשימוש חיצוני בלבד. הימנעו מחשיפה לשמש באזור המטופל.',
    false, true, 150, 7.99,
    ARRAY['Do not apply to large areas', 'Avoid broken skin', 'Photosensitivity possible'],
    ARRAY['Skin irritation', 'Dry skin'],
    ARRAY['itching', 'insect bites', 'sunburn', 'mild burns', 'skin allergy', 'urticaria'],
    0, 'Apply 2-4 times daily'
),

-- Cromoglicinsäure Nasenspray
(
    'Sodium Cromoglicate Nasal Spray', 'Cromoglicinsäure Nasenspray', 'תרסיס אף קרומוגליקט נתרן',
    'Sodium cromoglicate', 'Natriumcromoglicat', 'קרומוגליקט נתרן',
    20, 'nasal_spray', 'allergy',
    'Spray 1 spray in each nostril 4-6 times daily.',
    'Sprühen Sie 1 Sprühstoß in jedes Nasenloch 4-6 mal täglich.',
    'התזו התזה אחת בכל נחיר 4-6 פעמים ביום.',
    'Mast cell stabilizer for prevention of allergic rhinitis.',
    'Mastzellstabilisator zur Vorbeugung von allergischer Rhinitis.',
    'מייצב תאי פיטום למניעת נזלת אלרגית.',
    'Most effective when started before allergy season. Use regularly.',
    'Am wirksamsten, wenn vor der Allergiesaison begonnen. Regelmäßig anwenden.',
    'היעיל ביותר כשמתחילים לפני עונת האלרגיה. השתמשו באופן קבוע.',
    false, true, 80, 11.99,
    ARRAY['Preventive use - start before exposure', 'May take several days to reach full effect'],
    ARRAY['Nasal irritation', 'Sneezing after use'],
    ARRAY['hay fever prevention', 'allergic rhinitis', 'pollen allergy', 'dust allergy'],
    3, '6 sprays per nostril per day'
),

-- Cromoglicinsäure Augentropfen
(
    'Sodium Cromoglicate Eye Drops 2%', 'Cromoglicinsäure Augentropfen 2%', 'טיפות עיניים קרומוגליקט נתרן 2%',
    'Sodium cromoglicate', 'Natriumcromoglicat', 'קרומוגליקט נתרן',
    20, 'eye_drops', 'allergy',
    'Instill 1-2 drops in each eye 4 times daily.',
    'Träufeln Sie 1-2 Tropfen in jedes Auge 4 mal täglich ein.',
    'הטיפו 1-2 טיפות בכל עין 4 פעמים ביום.',
    'Mast cell stabilizer for allergic conjunctivitis.',
    'Mastzellstabilisator für allergische Konjunktivitis.',
    'מייצב תאי פיטום לדלקת עיניים אלרגית.',
    'Remove contact lenses before use. Wait 15 minutes before reinserting.',
    'Kontaktlinsen vor der Anwendung entfernen. 15 Minuten vor dem Wiedereinsetzen warten.',
    'הסירו עדשות מגע לפני השימוש. המתינו 15 דקות לפני הכנסה מחדש.',
    false, true, 70, 9.99,
    ARRAY['Preventive use', 'Remove contact lenses'],
    ARRAY['Temporary stinging', 'Blurred vision'],
    ARRAY['allergic conjunctivitis', 'itchy eyes', 'red eyes', 'hay fever eyes', 'pollen allergy'],
    4, '8 drops per eye per day'
),

-- Azelastin Nasenspray
(
    'Azelastine Nasal Spray 0.1%', 'Azelastin Nasenspray 0,1%', 'תרסיס אף אזלסטין 0.1%',
    'Azelastine hydrochloride', 'Azelastinhydrochlorid', 'אזלסטין הידרוכלוריד',
    1, 'nasal_spray', 'allergy',
    'Spray 1 spray in each nostril twice daily.',
    'Sprühen Sie 1 Sprühstoß in jedes Nasenloch 2 mal täglich.',
    'התזו התזה אחת בכל נחיר פעמיים ביום.',
    'Topical antihistamine nasal spray. Fast-acting local relief.',
    'Topisches Antihistamin-Nasenspray. Schnelle lokale Wirkung.',
    'תרסיס אף אנטיהיסטמין מקומי. הקלה מקומית מהירה.',
    'Do not sniff deeply after spraying.',
    'Nach dem Sprühen nicht tief einatmen.',
    'אל תשאפו עמוק אחרי ההתזה.',
    false, true, 90, 14.99,
    ARRAY['May cause bitter taste if sprayed too deeply', 'Can cause drowsiness'],
    ARRAY['Bitter taste', 'Drowsiness', 'Nasal irritation'],
    ARRAY['allergic rhinitis', 'hay fever', 'nasal allergy', 'sneezing', 'runny nose'],
    6, '2 sprays per nostril per day'
),

-- Azelastin + Fluticason Kombination
(
    'Azelastine/Fluticasone Nasal Spray', 'Azelastin/Fluticason Nasenspray', 'תרסיס אף אזלסטין/פלוטיקזון',
    'Azelastine hydrochloride, Fluticasone propionate', 'Azelastinhydrochlorid, Fluticasonpropionat', 'אזלסטין הידרוכלוריד, פלוטיקזון פרופיונאט',
    NULL, 'nasal_spray', 'allergy',
    'Spray 1 spray in each nostril twice daily.',
    'Sprühen Sie 1 Sprühstoß in jedes Nasenloch 2 mal täglich.',
    'התזו התזה אחת בכל נחיר פעמיים ביום.',
    'Combination antihistamine and corticosteroid for severe allergic rhinitis.',
    'Kombiniertes Antihistamin und Kortikosteroid für schwere allergische Rhinitis.',
    'שילוב אנטיהיסטמין וקורטיקוסטרואיד לנזלת אלרגית קשה.',
    'Shake well before use. Prime pump before first use.',
    'Vor Gebrauch gut schütteln. Pumpe vor erstem Gebrauch aktivieren.',
    'נערו היטב לפני השימוש. הפעילו את המשאבה לפני השימוש הראשון.',
    true, true, 50, 29.99,
    ARRAY['Prescription required', 'May cause drowsiness', 'Long-term use requires monitoring'],
    ARRAY['Bitter taste', 'Nosebleeds', 'Headache'],
    ARRAY['severe allergic rhinitis', 'hay fever', 'nasal polyps', 'chronic rhinitis'],
    12, '2 sprays per nostril per day'
),

-- Fluticason Nasenspray
(
    'Fluticasone Nasal Spray 50mcg', 'Fluticason Nasenspray 50µg', 'תרסיס אף פלוטיקזון 50 מק"ג',
    'Fluticasone propionate', 'Fluticasonpropionat', 'פלוטיקזון פרופיונאט',
    0.05, 'nasal_spray', 'allergy',
    'Adults: 2 sprays in each nostril once daily. May reduce to 1 spray.',
    'Erwachsene: 2 Sprühstöße in jedes Nasenloch einmal täglich. Kann auf 1 Sprühstoß reduziert werden.',
    'מבוגרים: 2 התזות בכל נחיר פעם ביום. ניתן להפחית להתזה אחת.',
    'Corticosteroid nasal spray for allergic and non-allergic rhinitis.',
    'Kortikosteroid-Nasenspray für allergische und nicht-allergische Rhinitis.',
    'תרסיס אף קורטיקוסטרואיד לנזלת אלרגית ולא אלרגית.',
    'May take 3-4 days for full effect. Use regularly.',
    'Es kann 3-4 Tage bis zur vollen Wirkung dauern. Regelmäßig anwenden.',
    'עלול לקחת 3-4 ימים להשפעה מלאה. השתמשו באופן קבוע.',
    false, true, 120, 16.99,
    ARRAY['Do not exceed recommended dose', 'Not for immediate relief', 'May affect growth in children with prolonged use'],
    ARRAY['Nosebleeds', 'Nasal dryness', 'Headache'],
    ARRAY['allergic rhinitis', 'hay fever', 'nasal polyps', 'non-allergic rhinitis', 'chronic congestion'],
    4, '200mcg per day'
),

-- Mometason Nasenspray
(
    'Mometasone Nasal Spray 50mcg', 'Mometason Nasenspray 50µg', 'תרסיס אף מומטזון 50 מק"ג',
    'Mometasone furoate', 'Mometasonfuroat', 'מומטזון פורואט',
    0.05, 'nasal_spray', 'allergy',
    'Adults and children over 12: 2 sprays in each nostril once daily.',
    'Erwachsene und Kinder über 12: 2 Sprühstöße in jedes Nasenloch einmal täglich.',
    'מבוגרים וילדים מעל 12: 2 התזות בכל נחיר פעם ביום.',
    'Once-daily corticosteroid nasal spray. Low systemic absorption.',
    'Einmal tägliches Kortikosteroid-Nasenspray. Geringe systemische Aufnahme.',
    'תרסיס אף קורטיקוסטרואיד פעם ביום. ספיגה מערכתית נמוכה.',
    'Best used in morning. Prime before first use.',
    'Am besten morgens anwenden. Vor dem ersten Gebrauch aktivieren.',
    'הכי טוב להשתמש בבוקר. הפעילו לפני השימוש הראשון.',
    false, true, 100, 18.99,
    ARRAY['May take 1-2 days for effect', 'Do not share with others'],
    ARRAY['Nosebleeds', 'Nasal irritation', 'Headache'],
    ARRAY['allergic rhinitis', 'hay fever', 'nasal congestion', 'seasonal allergy'],
    3, '200mcg per day'
),

-- Olopatadin Augentropfen
(
    'Olopatadine Eye Drops 0.1%', 'Olopatadin Augentropfen 0,1%', 'טיפות עיניים אולופטדין 0.1%',
    'Olopatadine hydrochloride', 'Olopatadinhydrochlorid', 'אולופטדין הידרוכלוריד',
    1, 'eye_drops', 'allergy',
    'Instill 1 drop in each affected eye twice daily (8 hours apart).',
    'Träufeln Sie 1 Tropfen in jedes betroffene Auge 2 mal täglich (8 Stunden Abstand).',
    'הטיפו טיפה אחת בכל עין פגועה פעמיים ביום (במרווח של 8 שעות).',
    'Dual-action antihistamine and mast cell stabilizer eye drops.',
    'Augentropfen mit doppelter Wirkung als Antihistamin und Mastzellstabilisator.',
    'טיפות עיניים בעלות פעולה כפולה כאנטיהיסטמין ומייצב תאי פיטום.',
    'Remove contact lenses before use. Wait 10 minutes to reinsert.',
    'Kontaktlinsen vor der Anwendung entfernen. 10 Minuten vor dem Wiedereinsetzen warten.',
    'הסירו עדשות מגע לפני השימוש. המתינו 10 דקות להכנסה מחדש.',
    false, true, 80, 19.99,
    ARRAY['Remove contact lenses', 'Do not touch dropper tip'],
    ARRAY['Headache', 'Burning/stinging', 'Dry eye'],
    ARRAY['allergic conjunctivitis', 'itchy eyes', 'red eyes', 'eye allergy', 'hay fever eyes'],
    3, '2 drops per eye per day'
),

-- Ketotifen Augentropfen
(
    'Ketotifen Eye Drops 0.025%', 'Ketotifen Augentropfen 0,025%', 'טיפות עיניים קטוטיפן 0.025%',
    'Ketotifen fumarate', 'Ketotifenfumarat', 'קטוטיפן פומראט',
    0.25, 'eye_drops', 'allergy',
    'Instill 1 drop in each affected eye twice daily (8-12 hours apart).',
    'Träufeln Sie 1 Tropfen in jedes betroffene Auge 2 mal täglich (8-12 Stunden Abstand).',
    'הטיפו טיפה אחת בכל עין פגועה פעמיים ביום (במרווח של 8-12 שעות).',
    'Antihistamine eye drops providing up to 12 hours relief.',
    'Antihistamin-Augentropfen mit bis zu 12 Stunden Wirkung.',
    'טיפות עיניים אנטיהיסטמין המספקות הקלה עד 12 שעות.',
    'Can be used with contact lenses. Wait 15 minutes after instillation.',
    'Kann mit Kontaktlinsen verwendet werden. 15 Minuten nach dem Einträufeln warten.',
    'ניתן להשתמש עם עדשות מגע. המתינו 15 דקות אחרי ההטפה.',
    false, true, 90, 14.99,
    ARRAY['Safe for contact lens wearers', 'May cause temporary blurred vision'],
    ARRAY['Eye irritation', 'Headache', 'Drowsiness (rare)'],
    ARRAY['allergic conjunctivitis', 'itchy eyes', 'eye allergy', 'seasonal allergy eyes'],
    3, '2 drops per eye per day'
),

-- Adrenalin Autoinjektor
(
    'Epinephrine Auto-injector 0.3mg', 'Adrenalin-Autoinjektor 0,3mg', 'מזרק אדרנלין אוטומטי 0.3 מ"ג',
    'Epinephrine (Adrenaline)', 'Epinephrin (Adrenalin)', 'אפינפרין (אדרנלין)',
    0.3, 'injection', 'allergy',
    'Inject into outer thigh. Call emergency services immediately after use.',
    'In äußeren Oberschenkel injizieren. Sofort Notdienst rufen nach Anwendung.',
    'הזריקו לירך החיצונית. התקשרו למד"א מיד אחרי השימוש.',
    'Emergency treatment for severe allergic reactions (anaphylaxis).',
    'Notfallbehandlung für schwere allergische Reaktionen (Anaphylaxie).',
    'טיפול חירום לתגובות אלרגיות חמורות (אנפילקסיס).',
    'Carry at all times if at risk. Check expiry date regularly.',
    'Bei Risiko immer bei sich tragen. Verfallsdatum regelmäßig überprüfen.',
    'נשאו תמיד אם יש סיכון. בדקו תאריך תפוגה באופן קבוע.',
    true, true, 20, 89.99,
    ARRAY['For emergency use only', 'Seek immediate medical attention after use', 'May cause rapid heartbeat'],
    ARRAY['Rapid heartbeat', 'Anxiety', 'Tremor', 'Headache'],
    ARRAY['anaphylaxis', 'severe allergy', 'bee sting allergy', 'food allergy emergency', 'allergic shock'],
    0, 'Emergency use only'
),

-- Adrenalin Autoinjektor Junior
(
    'Epinephrine Auto-injector Junior 0.15mg', 'Adrenalin-Autoinjektor Junior 0,15mg', 'מזרק אדרנלין אוטומטי ג''וניור 0.15 מ"ג',
    'Epinephrine (Adrenaline)', 'Epinephrin (Adrenalin)', 'אפינפרין (אדרנלין)',
    0.15, 'injection', 'allergy',
    'Inject into outer thigh. Call emergency services immediately after use.',
    'In äußeren Oberschenkel injizieren. Sofort Notdienst rufen nach Anwendung.',
    'הזריקו לירך החיצונית. התקשרו למד"א מיד אחרי השימוש.',
    'Emergency treatment for children 15-30kg with severe allergic reactions.',
    'Notfallbehandlung für Kinder 15-30kg mit schweren allergischen Reaktionen.',
    'טיפול חירום לילדים 15-30 ק"ג עם תגובות אלרגיות חמורות.',
    'For children weighing 15-30kg. Train child and caregivers on use.',
    'Für Kinder mit 15-30kg Gewicht. Kind und Betreuer im Gebrauch schulen.',
    'לילדים במשקל 15-30 ק"ג. הדריכו את הילד ואת המטפלים בשימוש.',
    true, true, 15, 89.99,
    ARRAY['For children 15-30kg only', 'Seek immediate medical attention after use'],
    ARRAY['Rapid heartbeat', 'Anxiety', 'Paleness'],
    ARRAY['anaphylaxis children', 'severe allergy children', 'nut allergy', 'food allergy emergency children'],
    0, 'Emergency use only'
),

-- Prednisolon
(
    'Prednisolone 5mg', 'Prednisolon 5mg', 'פרדניזולון 5 מ"ג',
    'Prednisolone', 'Prednisolon', 'פרדניזולון',
    5, 'tablet', 'allergy',
    'Dosage as prescribed by doctor. Usually 10-40mg daily.',
    'Dosierung wie vom Arzt verschrieben. Üblicherweise 10-40mg täglich.',
    'מינון לפי הוראת הרופא. בדרך כלל 10-40 מ"ג ביום.',
    'Oral corticosteroid for severe allergic reactions and inflammation.',
    'Orales Kortikosteroid für schwere allergische Reaktionen und Entzündungen.',
    'קורטיקוסטרואיד פומי לתגובות אלרגיות קשות ודלקת.',
    'Take with food. Do not stop suddenly - taper as directed.',
    'Mit Nahrung einnehmen. Nicht plötzlich absetzen - wie angewiesen ausschleichen.',
    'קחו עם אוכל. אל תפסיקו פתאום - הפחיתו בהדרגה לפי ההוראות.',
    true, true, 100, 8.99,
    ARRAY['Prescription required', 'Do not stop suddenly', 'May affect blood sugar', 'Increased infection risk'],
    ARRAY['Weight gain', 'Mood changes', 'Insomnia', 'Increased appetite'],
    ARRAY['severe allergy', 'asthma attack', 'inflammatory conditions', 'autoimmune disease'],
    0, 'As prescribed'
)

ON CONFLICT (name_en) DO NOTHING;
