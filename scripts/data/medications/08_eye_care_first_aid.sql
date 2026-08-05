-- =====================================================
-- MEDICATIONS: Eye Care & First Aid (Augenpflege & Erste Hilfe)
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

-- =====================================================
-- EYE CARE
-- =====================================================

-- Hypromellose Augentropfen
(
    'Hypromellose Eye Drops 0.3%', 'Hypromellose Augentropfen 0,3%', 'טיפות עיניים היפרומלוז 0.3%',
    'Hypromellose', 'Hypromellose', 'היפרומלוז',
    3, 'eye_drops', 'eye_care',
    'Instill 1-2 drops in affected eye(s) as needed.',
    'Träufeln Sie 1-2 Tropfen bei Bedarf in das betroffene Auge/die Augen.',
    'הטיפו 1-2 טיפות בעין/עיניים הפגועות לפי הצורך.',
    'Lubricating eye drops for dry eye relief.',
    'Befeuchtende Augentropfen zur Linderung bei trockenen Augen.',
    'טיפות עיניים מלחלחות להקלה מעיניים יבשות.',
    'Safe for frequent use. Compatible with contact lenses.',
    'Sicher für häufigen Gebrauch. Kompatibel mit Kontaktlinsen.',
    'בטוח לשימוש תכוף. מתאים לעדשות מגע.',
    false, true, 120, 6.99,
    ARRAY['May cause temporary blurred vision', 'Discard 28 days after opening'],
    ARRAY['Temporary blurred vision', 'Mild stinging'],
    ARRAY['dry eyes', 'eye fatigue', 'computer eye strain', 'contact lens comfort'],
    0, 'No limit'
),

-- Hyaluronsäure Augentropfen
(
    'Hyaluronic Acid Eye Drops 0.2%', 'Hyaluronsäure Augentropfen 0,2%', 'טיפות עיניים חומצה היאלורונית 0.2%',
    'Sodium hyaluronate', 'Natriumhyaluronat', 'נתרן היאלורונאט',
    2, 'eye_drops', 'eye_care',
    'Instill 1-2 drops in each eye as needed.',
    'Träufeln Sie 1-2 Tropfen bei Bedarf in jedes Auge.',
    'הטיפו 1-2 טיפות בכל עין לפי הצורך.',
    'Long-lasting moisturizing eye drops.',
    'Lang anhaltende befeuchtende Augentropfen.',
    'טיפות עיניים מלחלחות לאורך זמן.',
    'Preservative-free for sensitive eyes.',
    'Konservierungsmittelfrei für empfindliche Augen.',
    'ללא חומרים משמרים לעיניים רגישות.',
    false, true, 80, 11.99,
    ARRAY['Preservative-free formula', 'Discard single-use vials after use'],
    ARRAY['Temporary blurred vision'],
    ARRAY['dry eyes', 'severe dry eye', 'contact lens', 'LASIK aftercare'],
    0, 'No limit'
),

-- Gel Augentropfen (für Nacht)
(
    'Eye Gel Night Care', 'Augengel für die Nacht', 'ג''ל עיניים לטיפול לילי',
    'Carbomer 980, Polyacrylic acid', 'Carbomer 980, Polyacrylsäure', 'קרבומר 980, חומצה פוליאקרילית',
    NULL, 'eye_drops', 'eye_care',
    'Apply a small amount to lower eyelid before sleep.',
    'Tragen Sie eine kleine Menge vor dem Schlafen auf das untere Augenlid auf.',
    'מרחו כמות קטנה על העפעף התחתון לפני השינה.',
    'Thick gel for overnight dry eye protection.',
    'Dickes Gel für Schutz bei trockenen Augen über Nacht.',
    'ג''ל עבה להגנה על עיניים יבשות במהלך הלילה.',
    'Will blur vision - use at bedtime only.',
    'Macht Sicht verschwommen - nur zur Schlafenszeit verwenden.',
    'יטשטש את הראייה - לשימוש לפני השינה בלבד.',
    false, true, 60, 9.99,
    ARRAY['For nighttime use only', 'Causes blurred vision'],
    ARRAY['Blurred vision', 'Crusting on lashes'],
    ARRAY['severe dry eyes', 'nocturnal lagophthalmos', 'overnight eye protection'],
    0, 'Use at bedtime'
),

-- Antibiotic Eye Drops
(
    'Chloramphenicol Eye Drops 0.5%', 'Chloramphenicol Augentropfen 0,5%', 'טיפות עיניים כלורמפניקול 0.5%',
    'Chloramphenicol', 'Chloramphenicol', 'כלורמפניקול',
    5, 'eye_drops', 'eye_care',
    'Instill 1 drop every 2-4 hours for first 2 days, then 4x daily for 5 days.',
    'Träufeln Sie in den ersten 2 Tagen alle 2-4 Stunden 1 Tropfen, dann 4x täglich für 5 Tage.',
    'הטיפו טיפה אחת כל 2-4 שעות בשני הימים הראשונים, ואז 4 פעמים ביום למשך 5 ימים.',
    'Antibiotic eye drops for bacterial conjunctivitis.',
    'Antibiotische Augentropfen für bakterielle Bindehautentzündung.',
    'טיפות עיניים אנטיביוטיות לדלקת עיניים חיידקית.',
    'Complete full course. Do not share.',
    'Vollständigen Kurs beenden. Nicht teilen.',
    'השלימו את הטיפול המלא. אל תשתפו.',
    false, true, 50, 8.99,
    ARRAY['Complete full course', 'Not for viral conjunctivitis', 'Discard after treatment'],
    ARRAY['Temporary stinging', 'Transient blurred vision'],
    ARRAY['conjunctivitis', 'bacterial eye infection', 'pink eye', 'eye infection'],
    0, 'As directed for 7 days'
),

-- Augensalbe mit Antibiotikum
(
    'Chloramphenicol Eye Ointment 1%', 'Chloramphenicol Augensalbe 1%', 'משחת עיניים כלורמפניקול 1%',
    'Chloramphenicol', 'Chloramphenicol', 'כלורמפניקול',
    10, 'ointment', 'eye_care',
    'Apply a thin ribbon to inside of lower eyelid 3-4 times daily.',
    'Tragen Sie einen dünnen Streifen 3-4 mal täglich auf die Innenseite des unteren Augenlids auf.',
    'מרחו רצועה דקה לתוך העפעף התחתון 3-4 פעמים ביום.',
    'Antibiotic ointment for eye infections. Longer contact time.',
    'Antibiotische Salbe für Augeninfektionen. Längere Kontaktzeit.',
    'משחה אנטיביוטית לזיהומי עיניים. זמן מגע ארוך יותר.',
    'Apply before bedtime for overnight treatment.',
    'Vor dem Schlafengehen für Übernacht-Behandlung auftragen.',
    'מרחו לפני השינה לטיפול במהלך הלילה.',
    false, true, 40, 9.99,
    ARRAY['Blurs vision - good for nighttime use', 'Complete full course'],
    ARRAY['Blurred vision', 'Stinging'],
    ARRAY['eye infection', 'conjunctivitis', 'bacterial eye infection', 'stye'],
    0, 'Apply 3-4 times daily'
),

-- Antiallergische Augentropfen
(
    'Sodium Cromoglicate Eye Drops 2%', 'Natriumcromoglicat Augentropfen 2%', 'טיפות עיניים קרומוגליקט נתרן 2%',
    'Sodium cromoglicate', 'Natriumcromoglicat', 'קרומוגליקט נתרן',
    20, 'eye_drops', 'eye_care',
    'Instill 1-2 drops in each eye 4 times daily.',
    'Träufeln Sie 4 mal täglich 1-2 Tropfen in jedes Auge.',
    'הטיפו 1-2 טיפות בכל עין 4 פעמים ביום.',
    'Mast cell stabilizer for allergic eye conditions.',
    'Mastzellstabilisator für allergische Augenerkrankungen.',
    'מייצב תאי פיטום למצבי עיניים אלרגיים.',
    'Start before allergy season for best prevention.',
    'Für beste Vorbeugung vor der Allergiesaison beginnen.',
    'התחילו לפני עונת האלרגיה למניעה הטובה ביותר.',
    false, true, 70, 8.99,
    ARRAY['Preventive treatment - use regularly', 'Remove contact lenses'],
    ARRAY['Temporary stinging', 'Transient blurred vision'],
    ARRAY['allergic conjunctivitis', 'hay fever eyes', 'itchy eyes', 'allergic eyes'],
    3, '8 drops per eye per day'
),

-- Augentropfen gegen Rötung
(
    'Tetryzoline Eye Drops 0.05%', 'Tetryzolin Augentropfen 0,05%', 'טיפות עיניים טטריזולין 0.05%',
    'Tetryzoline hydrochloride', 'Tetryzolinhydrochlorid', 'טטריזולין הידרוכלוריד',
    0.5, 'eye_drops', 'eye_care',
    'Instill 1-2 drops in affected eye(s) up to 4 times daily.',
    'Träufeln Sie bis zu 4 mal täglich 1-2 Tropfen in das betroffene Auge/die Augen.',
    'הטיפו 1-2 טיפות בעין/עיניים הפגועות עד 4 פעמים ביום.',
    'Vasoconstrictor for red eye relief.',
    'Vasokonstriktor zur Linderung bei roten Augen.',
    'מכווץ כלי דם להקלה מעיניים אדומות.',
    'Not for more than 3 days. Rebound redness with overuse.',
    'Nicht länger als 3 Tage. Rebound-Rötung bei übermäßigem Gebrauch.',
    'לא יותר מ-3 ימים. אדמומיות מחודשת בשימוש יתר.',
    false, true, 60, 7.49,
    ARRAY['Maximum 3 days use', 'Rebound redness with overuse', 'Masks underlying conditions'],
    ARRAY['Stinging', 'Dilated pupils', 'Rebound redness'],
    ARRAY['red eyes', 'bloodshot eyes', 'eye redness', 'cosmetic eye whitening'],
    12, '4 applications per day'
),

-- Lidrandentzündung
(
    'Blepharitis Wipes', 'Lidrandreinigungstücher', 'מגבונים לדלקת עפעפיים',
    'Tea tree oil, Hyaluronic acid', 'Teebaumöl, Hyaluronsäure', 'שמן עץ התה, חומצה היאלורונית',
    NULL, 'other', 'eye_care',
    'Wipe each closed eyelid and lash line once or twice daily.',
    'Wischen Sie jedes geschlossene Augenlid und den Wimpernrand ein- bis zweimal täglich ab.',
    'נגבו כל עפעף סגור וקו הריסים פעם או פעמיים ביום.',
    'Pre-moistened wipes for eyelid hygiene.',
    'Vorbefeuchtete Tücher für Augenlidhygiene.',
    'מגבונים לחים מראש להיגיינת עפעפיים.',
    'Gently scrub lash line with closed eyes.',
    'Wimpernrand bei geschlossenen Augen sanft abreiben.',
    'שפשפו בעדינות קו הריסים עם עיניים עצומות.',
    false, true, 50, 12.99,
    ARRAY['For external use on eyelids', 'Avoid contact with eye surface'],
    ARRAY['Mild stinging'],
    ARRAY['blepharitis', 'eyelid hygiene', 'crusty eyelids', 'meibomian gland dysfunction'],
    0, 'Use 1-2 times daily'
),

-- =====================================================
-- FIRST AID
-- =====================================================

-- Wundpflaster wasserfest
(
    'Waterproof Adhesive Bandages', 'Wasserfeste Pflaster', 'פלסטרים עמידים למים',
    'N/A - Medical device', 'N/A - Medizinprodukt', 'לא ישים - מכשיר רפואי',
    NULL, 'other', 'first_aid',
    'Clean wound, apply plaster, change daily or when wet.',
    'Wunde reinigen, Pflaster auftragen, täglich oder bei Nässe wechseln.',
    'נקו את הפצע, הדביקו פלסטר, החליפו יומית או כשרטוב.',
    'Waterproof adhesive bandages in assorted sizes.',
    'Wasserfeste Pflaster in verschiedenen Größen.',
    'פלסטרים עמידים למים במגוון גדלים.',
    'Protect wounds while showering or swimming.',
    'Schützen Sie Wunden beim Duschen oder Schwimmen.',
    'הגנו על פצעים בזמן מקלחת או שחייה.',
    false, true, 200, 4.99,
    ARRAY['Change if bandage becomes wet or loose', 'Single use only'],
    ARRAY['Skin irritation from adhesive (rare)'],
    ARRAY['minor cuts', 'scrapes', 'wound protection', 'waterproof bandage'],
    0, 'Change daily'
),

-- Sterile Kompressen
(
    'Sterile Gauze Pads 10x10cm', 'Sterile Kompressen 10x10cm', 'רפידות גזה סטריליות 10x10 ס"מ',
    'N/A - Medical device', 'N/A - Medizinprodukt', 'לא ישים - מכשיר רפואי',
    NULL, 'other', 'first_aid',
    'Open sterile pack, apply to wound, secure with tape or bandage.',
    'Sterile Packung öffnen, auf Wunde legen, mit Tape oder Binde sichern.',
    'פתחו אריזה סטרילית, הניחו על הפצע, אבטחו עם דבק או תחבושת.',
    'Sterile non-adherent gauze pads for wound care.',
    'Sterile, nicht haftende Kompressen für die Wundversorgung.',
    'רפידות גזה סטריליות שאינן נדבקות לטיפול בפצעים.',
    'Keep sealed until use.',
    'Bis zur Verwendung versiegelt aufbewahren.',
    'שמרו אטום עד לשימוש.',
    false, true, 150, 5.99,
    ARRAY['Maintain sterility', 'Single use'],
    ARRAY['None'],
    ARRAY['wound dressing', 'wound care', 'wound cleaning', 'first aid'],
    0, 'Use as needed'
),

-- Wundversorgungsset
(
    'First Aid Wound Care Kit', 'Erste-Hilfe-Wundversorgungsset', 'ערכת עזרה ראשונה לטיפול בפצעים',
    'N/A - Medical device kit', 'N/A - Medizinprodukt-Set', 'לא ישים - ערכת מכשיר רפואי',
    NULL, 'other', 'first_aid',
    'Use contents as needed for minor injuries.',
    'Inhalt nach Bedarf für leichte Verletzungen verwenden.',
    'השתמשו בתכולה לפי הצורך לפציעות קלות.',
    'Complete kit: antiseptic, bandages, gauze, tape, scissors, tweezers.',
    'Komplettes Set: Antiseptikum, Pflaster, Kompressen, Tape, Schere, Pinzette.',
    'ערכה מלאה: חומר חיטוי, פלסטרים, גזה, דבק, מספריים, פינצטה.',
    'Check contents regularly. Replace expired items.',
    'Inhalt regelmäßig überprüfen. Abgelaufene Artikel ersetzen.',
    'בדקו תכולה באופן קבוע. החליפו פריטים שפג תוקפם.',
    false, true, 30, 24.99,
    ARRAY['Check expiry dates', 'Store in dry place'],
    ARRAY['N/A'],
    ARRAY['first aid kit', 'emergency supplies', 'wound care', 'home safety'],
    0, 'N/A'
),

-- Kühlgel / Kühlpack
(
    'Instant Cold Pack', 'Sofort-Kältepack', 'שקית קירור מיידי',
    'Ammonium nitrate, Water (activated when squeezed)', 'Ammoniumnitrat, Wasser (aktiviert durch Drücken)', 'אמוניום ניטראט, מים (מופעל בלחיצה)',
    NULL, 'other', 'first_aid',
    'Squeeze to activate. Apply to injury for 15-20 minutes.',
    'Drücken zum Aktivieren. 15-20 Minuten auf die Verletzung auflegen.',
    'לחצו להפעלה. הניחו על הפציעה למשך 15-20 דקות.',
    'Single-use instant cold therapy for injuries.',
    'Einweg-Sofort-Kältetherapie für Verletzungen.',
    'טיפול קור מיידי חד-פעמי לפציעות.',
    'Place cloth between pack and skin. Do not apply directly.',
    'Tuch zwischen Pack und Haut legen. Nicht direkt auftragen.',
    'הניחו בד בין השקית לעור. אל תניחו ישירות.',
    false, true, 80, 3.99,
    ARRAY['Do not apply directly to skin', 'Single use only', 'Do not refreeze'],
    ARRAY['Frostbite if applied directly to skin'],
    ARRAY['sprain', 'strain', 'bruise', 'swelling', 'sports injury', 'cold therapy'],
    0, '20 minutes'
),

-- Wärmepflaster
(
    'Heat Therapy Patches', 'Wärmepflaster', 'מדבקות חימום טיפוליות',
    'Iron powder, Activated charcoal, Salt, Water', 'Eisenpulver, Aktivkohle, Salz, Wasser', 'אבקת ברזל, פחם פעיל, מלח, מים',
    NULL, 'patch', 'first_aid',
    'Apply to affected area. Provides up to 8 hours of heat.',
    'Auf die betroffene Stelle auftragen. Liefert bis zu 8 Stunden Wärme.',
    'הניחו על האזור הפגוע. מספק עד 8 שעות חום.',
    'Self-heating patches for muscle pain and stiffness.',
    'Selbstheizende Pflaster für Muskelschmerzen und Steifheit.',
    'מדבקות מתחממות עצמאית לכאבי שרירים ונוקשות.',
    'Avoid during sleep. Do not use on broken skin.',
    'Während des Schlafs vermeiden. Nicht auf verletzter Haut anwenden.',
    'הימנעו במהלך השינה. אל תשתמשו על עור פגום.',
    false, true, 100, 8.99,
    ARRAY['Risk of burns if used during sleep', 'Do not use on broken skin'],
    ARRAY['Skin irritation', 'Burns (if left too long)'],
    ARRAY['muscle pain', 'back pain', 'neck pain', 'muscle stiffness', 'heat therapy'],
    12, '1-2 patches'
),

-- Verbandmull
(
    'Conforming Bandage Roll 8cm', 'Fixierbinde 8cm', 'גליל תחבושת גמיש 8 ס"מ',
    'N/A - Medical device', 'N/A - Medizinprodukt', 'לא ישים - מכשיר רפואי',
    NULL, 'other', 'first_aid',
    'Wrap around wound dressing, secure with tape.',
    'Um Wundauflage wickeln, mit Tape sichern.',
    'עטפו סביב תחבושת הפצע, אבטחו עם דבק.',
    'Stretchy conforming bandage for holding dressings in place.',
    'Dehnbare Fixierbinde zum Halten von Verbänden.',
    'תחבושת גמישה להחזקת תחבושות במקום.',
    'Wrap firmly but not too tight.',
    'Fest, aber nicht zu eng wickeln.',
    'עטפו היטב אך לא חזק מדי.',
    false, true, 120, 3.49,
    ARRAY['Do not wrap too tightly', 'Check circulation'],
    ARRAY['None'],
    ARRAY['wound bandage', 'dressing retention', 'first aid'],
    0, 'Use as needed'
),

-- Elastische Binde
(
    'Elastic Compression Bandage 10cm', 'Elastische Binde 10cm', 'תחבושת דחיסה אלסטית 10 ס"מ',
    'N/A - Medical device', 'N/A - Medizinprodukt', 'לא ישים - מכשיר רפואי',
    NULL, 'other', 'first_aid',
    'Wrap from furthest point toward heart. Overlap by half.',
    'Von der entferntesten Stelle zum Herzen hin wickeln. Zur Hälfte überlappen.',
    'עטפו מהנקודה הרחוקה ביותר לכיוון הלב. חפיפה של חצי.',
    'Reusable elastic bandage for sprains and support.',
    'Wiederverwendbare elastische Binde für Verstauchungen und Stütze.',
    'תחבושת אלסטית לשימוש חוזר לנקעים ותמיכה.',
    'Washable and reusable. Check tightness regularly.',
    'Waschbar und wiederverwendbar. Regelmäßig Straffheit überprüfen.',
    'ניתן לכביסה ולשימוש חוזר. בדקו הידוק באופן קבוע.',
    false, true, 80, 4.99,
    ARRAY['Do not wrap too tightly', 'Check for numbness or tingling'],
    ARRAY['None if used correctly'],
    ARRAY['sprain', 'strain', 'joint support', 'compression bandage', 'ankle support'],
    0, 'Use as needed'
),

-- Pflasterkleber
(
    'Surgical Tape 2.5cm', 'Heftpflaster 2,5cm', 'דבק רפואי 2.5 ס"מ',
    'N/A - Medical device', 'N/A - Medizinprodukt', 'לא ישים - מכשיר רפואי',
    NULL, 'other', 'first_aid',
    'Cut to size and apply to secure dressings.',
    'Auf Größe schneiden und zum Sichern von Verbänden auftragen.',
    'חתכו לגודל והניחו לאבטחת תחבושות.',
    'Hypoallergenic surgical tape for sensitive skin.',
    'Hypoallergenes Heftpflaster für empfindliche Haut.',
    'דבק רפואי היפואלרגני לעור רגיש.',
    'For securing gauze and bandages.',
    'Zum Befestigen von Gaze und Verbänden.',
    'לאבטחת גזה ותחבושות.',
    false, true, 150, 3.99,
    ARRAY['Hypoallergenic but test if very sensitive', 'Remove gently'],
    ARRAY['Skin irritation (rare)'],
    ARRAY['wound tape', 'dressing tape', 'first aid tape'],
    0, 'Use as needed'
),

-- Desinfektionstücher
(
    'Antiseptic Wipes (Alcohol-Free)', 'Desinfektionstücher (alkoholfrei)', 'מגבונים אנטיספטיים (ללא אלכוהול)',
    'Benzalkonium chloride', 'Benzalkoniumchlorid', 'בנזלקוניום כלוריד',
    NULL, 'other', 'first_aid',
    'Wipe wound from center outward. Single use.',
    'Wunde von der Mitte nach außen abwischen. Einmalgebrauch.',
    'נגבו את הפצע מהמרכז החוצה. שימוש חד פעמי.',
    'Alcohol-free wound cleaning wipes.',
    'Alkoholfreie Wundreinigungstücher.',
    'מגבוני ניקוי פצעים ללא אלכוהול.',
    'Less sting than alcohol wipes.',
    'Brennt weniger als Alkoholtücher.',
    'פחות צורב ממגבוני אלכוהול.',
    false, true, 100, 5.99,
    ARRAY['For external use only', 'Single use'],
    ARRAY['Mild stinging'],
    ARRAY['wound cleaning', 'antiseptic', 'first aid wipes', 'wound care'],
    0, 'Use as needed'
),

-- Dreieckstuch
(
    'Triangular Bandage (Sling)', 'Dreiecktuch', 'תחבושת משולשת (קלע)',
    'N/A - Medical device', 'N/A - Medizinprodukt', 'לא ישים - מכשיר רפואי',
    NULL, 'other', 'first_aid',
    'Fold to use as arm sling or pressure bandage.',
    'Falten zur Verwendung als Armschlinge oder Druckverband.',
    'קפלו לשימוש כקלע לזרוע או תחבושת לחץ.',
    'Versatile triangular bandage for slings and dressings.',
    'Vielseitiges Dreiecktuch für Schlingen und Verbände.',
    'תחבושת משולשת רב-תכליתית לקלעות ותחבושות.',
    'Multiple first aid uses.',
    'Vielfältige Erste-Hilfe-Anwendungen.',
    'שימושי עזרה ראשונה מרובים.',
    false, true, 50, 4.49,
    ARRAY['Learn proper sling technique', 'Reusable after washing'],
    ARRAY['None'],
    ARRAY['arm sling', 'fracture support', 'first aid', 'pressure bandage'],
    0, 'Use as needed'
),

-- Burn Gel
(
    'Burn Gel Sachet', 'Brandwundengel', 'ג''ל לכוויות',
    'Water-based gel with tea tree oil, Aloe vera', 'Wassergel mit Teebaumöl, Aloe vera', 'ג''ל על בסיס מים עם שמן עץ התה, אלוורה',
    NULL, 'cream', 'first_aid',
    'Apply generously to burn. Cover with non-stick dressing.',
    'Großzügig auf die Verbrennung auftragen. Mit nicht haftendem Verband abdecken.',
    'מרחו בשפע על הכוויה. כסו עם תחבושת שאינה נדבקת.',
    'Cooling gel for minor burns and scalds.',
    'Kühlendes Gel für leichte Verbrennungen und Verbrühungen.',
    'ג''ל מקרר לכוויות קלות וכוויות מחום.',
    'Cool burn under running water first for 10-20 minutes.',
    'Verbrennung zuerst 10-20 Minuten unter fließendem Wasser kühlen.',
    'קררו את הכוויה תחת מים זורמים תחילה למשך 10-20 דקות.',
    false, true, 80, 6.99,
    ARRAY['For minor burns only', 'Cool with water first', 'Seek medical help for severe burns'],
    ARRAY['Mild stinging'],
    ARRAY['minor burns', 'scalds', 'sunburn', 'burn treatment', 'first degree burn'],
    0, 'Apply as needed'
),

-- Butterfly Closures
(
    'Butterfly Wound Closures', 'Klammerpflaster', 'סטריפים לסגירת פצעים',
    'N/A - Medical device', 'N/A - Medizinprodukt', 'לא ישים - מכשיר רפואי',
    NULL, 'other', 'first_aid',
    'Apply across wound edges to hold closed. Do not apply to wound.',
    'Über die Wundränder aufbringen, um sie geschlossen zu halten. Nicht auf die Wunde auftragen.',
    'הניחו לרוחב קצוות הפצע כדי להחזיקו סגור. אל תניחו על הפצע עצמו.',
    'Adhesive strips for closing minor cuts without stitches.',
    'Klebende Streifen zum Schließen kleiner Schnitte ohne Nähen.',
    'רצועות דביקות לסגירת חתכים קלים ללא תפרים.',
    'For clean cuts with edges that can be brought together.',
    'Für saubere Schnitte, deren Ränder zusammengeführt werden können.',
    'לחתכים נקיים שניתן לקרב את קצותיהם.',
    false, true, 100, 4.99,
    ARRAY['Not for deep or wide wounds', 'Clean wound first'],
    ARRAY['None'],
    ARRAY['minor cuts', 'wound closure', 'first aid', 'laceration'],
    0, 'Use as needed'
)

ON CONFLICT (name_en) DO NOTHING;
