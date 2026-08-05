-- =====================================================
-- MEDICATIONS: Skin Care (Hautpflege)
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

-- Hydrocortison 0.5%
(
    'Hydrocortisone Cream 0.5%', 'Hydrocortison-Creme 0,5%', 'קרם הידרוקורטיזון 0.5%',
    'Hydrocortisone', 'Hydrocortison', 'הידרוקורטיזון',
    5, 'cream', 'skin_care',
    'Apply a thin layer to affected area 1-2 times daily.',
    'Tragen Sie eine dünne Schicht 1-2 mal täglich auf die betroffene Stelle auf.',
    'מרחו שכבה דקה על האזור הפגוע 1-2 פעמים ביום.',
    'Low-strength corticosteroid for mild skin irritation.',
    'Niedrig dosiertes Kortikosteroid für leichte Hautreizungen.',
    'קורטיקוסטרואיד במינון נמוך לגירוי עור קל.',
    'Do not use for more than 7 days without medical advice.',
    'Nicht länger als 7 Tage ohne ärztlichen Rat anwenden.',
    'אל תשתמשו יותר מ-7 ימים ללא ייעוץ רפואי.',
    false, true, 100, 6.49,
    ARRAY['Not for infected skin', 'Not for face unless directed', 'Avoid long-term use'],
    ARRAY['Skin thinning with prolonged use', 'Burning sensation'],
    ARRAY['mild eczema', 'insect bites', 'mild rash', 'skin irritation', 'itching'],
    0, 'Apply 1-2 times daily'
),

-- Betamethason
(
    'Betamethasone Cream 0.1%', 'Betamethason-Creme 0,1%', 'קרם בטמתזון 0.1%',
    'Betamethasone valerate', 'Betamethasonvalerat', 'בטמתזון ואלראט',
    1, 'cream', 'skin_care',
    'Apply a thin layer to affected area 1-2 times daily.',
    'Tragen Sie eine dünne Schicht 1-2 mal täglich auf die betroffene Stelle auf.',
    'מרחו שכבה דקה על האזור הפגוע 1-2 פעמים ביום.',
    'Medium-potency corticosteroid for inflammatory skin conditions.',
    'Mittelstarkes Kortikosteroid für entzündliche Hauterkrankungen.',
    'קורטיקוסטרואיד בעוצמה בינונית למצבי עור דלקתיים.',
    'Use the minimum amount for the shortest time possible.',
    'Verwenden Sie die minimale Menge für die kürzestmögliche Zeit.',
    'השתמשו בכמות המינימלית לזמן הקצר ביותר האפשרי.',
    true, true, 60, 12.99,
    ARRAY['Prescription required', 'Not for face', 'May cause skin atrophy'],
    ARRAY['Skin thinning', 'Stretch marks', 'Increased hair growth'],
    ARRAY['eczema', 'psoriasis', 'dermatitis', 'severe rash', 'allergic skin reaction'],
    12, 'Apply 1-2 times daily'
),

-- Clotrimazol
(
    'Clotrimazole Cream 1%', 'Clotrimazol-Creme 1%', 'קרם קלוטרימזול 1%',
    'Clotrimazole', 'Clotrimazol', 'קלוטרימזול',
    10, 'cream', 'skin_care',
    'Apply to affected area 2-3 times daily for 2-4 weeks.',
    'Tragen Sie 2-3 mal täglich für 2-4 Wochen auf die betroffene Stelle auf.',
    'מרחו על האזור הפגוע 2-3 פעמים ביום במשך 2-4 שבועות.',
    'Antifungal cream for skin fungal infections.',
    'Antimykotische Creme für Pilzinfektionen der Haut.',
    'קרם נוגד פטריות לזיהומים פטרייתיים בעור.',
    'Continue treatment for 2 weeks after symptoms clear.',
    'Behandlung 2 Wochen nach Abklingen der Symptome fortsetzen.',
    'המשיכו טיפול שבועיים אחרי שהתסמינים נעלמים.',
    false, true, 120, 7.99,
    ARRAY['Complete full course of treatment', 'Keep area dry'],
    ARRAY['Local burning', 'Redness', 'Skin irritation'],
    ARRAY['athlete foot', 'ringworm', 'jock itch', 'fungal infection', 'tinea', 'candida skin'],
    0, 'Apply 2-3 times daily'
),

-- Clotrimazol Vaginaltabletten
(
    'Clotrimazole Vaginal Tablet 500mg', 'Clotrimazol Vaginaltabletten 500mg', 'טבליות וגינליות קלוטרימזול 500 מ"ג',
    'Clotrimazole', 'Clotrimazol', 'קלוטרימזול',
    500, 'tablet', 'skin_care',
    'Insert 1 tablet deep into vagina at bedtime. Single-dose treatment.',
    'Führen Sie 1 Tablette tief in die Vagina vor dem Schlafengehen ein. Einmaldosis.',
    'הכניסו טבליה אחת עמוק לנרתיק לפני השינה. טיפול חד פעמי.',
    'Single-dose antifungal treatment for vaginal thrush.',
    'Einmaldosis-Antimykotikum für Scheidenpilz.',
    'טיפול נוגד פטריות חד פעמי לזיהום פטרייתי בנרתיק.',
    'Insert at bedtime. May use applicator if provided.',
    'Vor dem Schlafengehen einführen. Ggf. Applikator verwenden.',
    'הכניסו לפני השינה. ניתן להשתמש באפליקטור אם מצורף.',
    false, true, 50, 14.99,
    ARRAY['For vaginal use only', 'Consult doctor if first infection', 'Avoid during menstruation'],
    ARRAY['Local irritation', 'Burning'],
    ARRAY['vaginal thrush', 'yeast infection', 'vaginal candida', 'vaginal itching'],
    12, '500mg single dose'
),

-- Miconazol
(
    'Miconazole Cream 2%', 'Miconazol-Creme 2%', 'קרם מיקונזול 2%',
    'Miconazole nitrate', 'Miconazolnitrat', 'מיקונזול ניטראט',
    20, 'cream', 'skin_care',
    'Apply to affected area twice daily.',
    'Tragen Sie zweimal täglich auf die betroffene Stelle auf.',
    'מרחו על האזור הפגוע פעמיים ביום.',
    'Antifungal cream also effective against some bacteria.',
    'Antimykotische Creme, auch wirksam gegen einige Bakterien.',
    'קרם נוגד פטריות יעיל גם נגד חיידקים מסוימים.',
    'Can be used for nappy rash with fungal component.',
    'Kann bei Windelausschlag mit Pilzkomponente verwendet werden.',
    'ניתן להשתמש לפריחת חיתול עם מרכיב פטרייתי.',
    false, true, 90, 8.49,
    ARRAY['Continue for 7 days after symptoms clear', 'Keep area dry'],
    ARRAY['Skin irritation', 'Redness'],
    ARRAY['fungal infection', 'nappy rash', 'intertrigo', 'skin fold infection'],
    0, 'Apply twice daily'
),

-- Terbinafin
(
    'Terbinafine Cream 1%', 'Terbinafin-Creme 1%', 'קרם טרבינפין 1%',
    'Terbinafine hydrochloride', 'Terbinafinhydrochlorid', 'טרבינפין הידרוכלוריד',
    10, 'cream', 'skin_care',
    'Apply once or twice daily for 1-2 weeks.',
    'Einmal oder zweimal täglich für 1-2 Wochen auftragen.',
    'מרחו פעם או פעמיים ביום במשך 1-2 שבועות.',
    'Highly effective antifungal with short treatment duration.',
    'Hochwirksames Antimykotikum mit kurzer Behandlungsdauer.',
    'נוגד פטריות יעיל מאוד עם משך טיפול קצר.',
    'Clean and dry area before application.',
    'Stelle vor dem Auftragen reinigen und trocknen.',
    'נקו ויבשו את האזור לפני המריחה.',
    false, true, 70, 11.99,
    ARRAY['Shorter treatment than other antifungals', 'Avoid eyes'],
    ARRAY['Redness', 'Itching', 'Burning'],
    ARRAY['athlete foot', 'ringworm', 'fungal infection', 'jock itch'],
    12, 'Apply 1-2 times daily'
),

-- Fusidinsäure
(
    'Fusidic Acid Cream 2%', 'Fucidine-Creme 2%', 'קרם חומצה פוסידית 2%',
    'Fusidic acid', 'Fusidinsäure', 'חומצה פוסידית',
    20, 'cream', 'skin_care',
    'Apply to affected area 3-4 times daily.',
    'Tragen Sie 3-4 mal täglich auf die betroffene Stelle auf.',
    'מרחו על האזור הפגוע 3-4 פעמים ביום.',
    'Topical antibiotic for skin infections.',
    'Topisches Antibiotikum für Hautinfektionen.',
    'אנטיביוטיקה מקומית לזיהומי עור.',
    'Complete the full course. Cover with sterile dressing if needed.',
    'Die vollständige Behandlung abschließen. Bei Bedarf mit sterilem Verband abdecken.',
    'השלימו את הטיפול המלא. כסו בתחבושת סטרילית במידת הצורך.',
    true, true, 50, 13.99,
    ARRAY['Prescription required', 'Complete full course', 'Avoid resistance development'],
    ARRAY['Skin irritation', 'Rash'],
    ARRAY['impetigo', 'infected eczema', 'wound infection', 'folliculitis', 'skin infection'],
    0, 'Apply 3-4 times daily'
),

-- Mupirocin
(
    'Mupirocin Ointment 2%', 'Mupirocin-Salbe 2%', 'משחת מופירוצין 2%',
    'Mupirocin', 'Mupirocin', 'מופירוצין',
    20, 'ointment', 'skin_care',
    'Apply to affected area 3 times daily for up to 10 days.',
    'Tragen Sie 3 mal täglich für bis zu 10 Tage auf die betroffene Stelle auf.',
    'מרחו על האזור הפגוע 3 פעמים ביום עד 10 ימים.',
    'Topical antibiotic for MRSA and skin infections.',
    'Topisches Antibiotikum für MRSA und Hautinfektionen.',
    'אנטיביוטיקה מקומית ל-MRSA ולזיהומי עור.',
    'May be covered with dressing. Avoid contact with eyes.',
    'Kann mit Verband abgedeckt werden. Kontakt mit Augen vermeiden.',
    'ניתן לכסות בתחבושת. הימנעו ממגע עם עיניים.',
    true, true, 40, 15.99,
    ARRAY['Prescription required', 'Do not use for more than 10 days', 'Effective against MRSA'],
    ARRAY['Burning', 'Itching', 'Rash'],
    ARRAY['impetigo', 'MRSA', 'skin infection', 'wound infection', 'infected cuts'],
    0, 'Apply 3 times daily'
),

-- Aciclovir
(
    'Aciclovir Cream 5%', 'Aciclovir-Creme 5%', 'קרם אציקלוביר 5%',
    'Aciclovir', 'Aciclovir', 'אציקלוביר',
    50, 'cream', 'skin_care',
    'Apply 5 times daily every 4 hours (omit night dose) for 5-10 days.',
    'Tragen Sie 5 mal täglich alle 4 Stunden (Nachtdosis auslassen) für 5-10 Tage auf.',
    'מרחו 5 פעמים ביום כל 4 שעות (דלגו על מנה לילית) במשך 5-10 ימים.',
    'Antiviral cream for cold sores (herpes labialis).',
    'Antivirale Creme für Lippenherpes (Herpes labialis).',
    'קרם אנטי-ויראלי להרפס בשפתיים.',
    'Start at first tingling. More effective if started early.',
    'Bei erstem Kribbeln beginnen. Wirksamer bei frühem Beginn.',
    'התחילו בתחושת הדגדוג הראשונה. יעיל יותר אם מתחילים מוקדם.',
    false, true, 80, 9.99,
    ARRAY['Most effective when started early', 'Do not use on genital herpes without advice'],
    ARRAY['Burning', 'Stinging', 'Dry skin'],
    ARRAY['cold sore', 'herpes labialis', 'fever blister', 'lip herpes'],
    12, 'Apply 5 times daily'
),

-- Penciclovir
(
    'Penciclovir Cream 1%', 'Penciclovir-Creme 1%', 'קרם פנציקלוביר 1%',
    'Penciclovir', 'Penciclovir', 'פנציקלוביר',
    10, 'cream', 'skin_care',
    'Apply every 2 hours during waking hours for 4 days.',
    'Alle 2 Stunden während der Wachstunden für 4 Tage auftragen.',
    'מרחו כל שעתיים בזמן ערות במשך 4 ימים.',
    'Antiviral cream for cold sores. Shorter treatment than aciclovir.',
    'Antivirale Creme für Lippenherpes. Kürzere Behandlung als Aciclovir.',
    'קרם אנטי-ויראלי להרפס בשפתיים. טיפול קצר יותר מאציקלוביר.',
    'Apply at first sign of cold sore.',
    'Bei ersten Anzeichen eines Lippenherpes auftragen.',
    'מרחו בסימן הראשון של הרפס בשפתיים.',
    false, true, 60, 12.99,
    ARRAY['4-day treatment course', 'Start at first symptoms'],
    ARRAY['Application site reactions'],
    ARRAY['cold sore', 'herpes labialis', 'lip blister'],
    12, 'Apply every 2 hours'
),

-- Zinkoxid Salbe
(
    'Zinc Oxide Paste 25%', 'Zinksalbe 25%', 'משחת תחמוצת אבץ 25%',
    'Zinc oxide', 'Zinkoxid', 'תחמוצת אבץ',
    250, 'ointment', 'skin_care',
    'Apply liberally to affected area as needed.',
    'Großzügig auf die betroffene Stelle auftragen, nach Bedarf.',
    'מרחו בשפע על האזור הפגוע לפי הצורך.',
    'Barrier cream for skin protection and wound healing.',
    'Barrierecreme zum Hautschutz und zur Wundheilung.',
    'קרם מחסום להגנה על העור וריפוי פצעים.',
    'Creates protective barrier. Safe for sensitive skin.',
    'Bildet eine Schutzbarriere. Sicher für empfindliche Haut.',
    'יוצר מחסום מגן. בטוח לעור רגיש.',
    false, true, 150, 5.99,
    ARRAY['For external use only', 'Very safe'],
    ARRAY['None common'],
    ARRAY['nappy rash', 'diaper rash', 'skin protection', 'minor wounds', 'bed sores prevention'],
    0, 'Apply as needed'
),

-- Dexpanthenol
(
    'Dexpanthenol Cream 5%', 'Bepanthen-Creme 5%', 'קרם דקספנתנול 5%',
    'Dexpanthenol', 'Dexpanthenol', 'דקספנתנול',
    50, 'cream', 'skin_care',
    'Apply to affected area several times daily.',
    'Mehrmals täglich auf die betroffene Stelle auftragen.',
    'מרחו על האזור הפגוע מספר פעמים ביום.',
    'Skin healing cream. Provitamin B5 for wound healing.',
    'Wundheilungscreme. Provitamin B5 für die Wundheilung.',
    'קרם לריפוי העור. פרוויטמין B5 לריפוי פצעים.',
    'Suitable for babies and breastfeeding. Very gentle.',
    'Geeignet für Babys und Stillende. Sehr sanft.',
    'מתאים לתינוקות ולמניקות. עדין מאוד.',
    false, true, 200, 8.99,
    ARRAY['Very safe', 'Suitable for nipple care during breastfeeding'],
    ARRAY['Rare allergic reactions'],
    ARRAY['dry skin', 'cracked skin', 'nappy rash', 'nipple care', 'minor burns', 'wound healing'],
    0, 'Apply as needed'
),

-- Dexpanthenol Nasenspray
(
    'Dexpanthenol Nasal Spray', 'Bepanthen Nasensalbe/Spray', 'תרסיס אף דקספנתנול',
    'Dexpanthenol', 'Dexpanthenol', 'דקספנתנול',
    50, 'nasal_spray', 'skin_care',
    'Apply thin layer inside nostrils or spray as needed.',
    'Dünne Schicht in die Nasenlöcher auftragen oder nach Bedarf sprühen.',
    'מרחו שכבה דקה בתוך הנחיריים או התיזו לפי הצורך.',
    'Nasal moisturizer for dry, irritated nasal passages.',
    'Nasenbefeuchtung für trockene, gereizte Nasenschleimhäute.',
    'לחלוח אף לנחיריים יבשים ומגורים.',
    'Can be used long-term. Safe for daily use.',
    'Kann langfristig angewendet werden. Sicher für tägliche Anwendung.',
    'ניתן להשתמש לאורך זמן. בטוח לשימוש יומי.',
    false, true, 80, 7.99,
    ARRAY['No drug interactions', 'Very safe'],
    ARRAY['None known'],
    ARRAY['dry nose', 'nasal irritation', 'nose care', 'after nasal spray overuse'],
    0, 'Use as needed'
),

-- Urea Creme
(
    'Urea Cream 10%', 'Urea-Creme 10%', 'קרם אוראה 10%',
    'Urea', 'Harnstoff (Urea)', 'אוראה',
    100, 'cream', 'skin_care',
    'Apply to dry skin areas twice daily.',
    'Zweimal täglich auf trockene Hautstellen auftragen.',
    'מרחו על אזורי עור יבשים פעמיים ביום.',
    'Intensive moisturizer for very dry, rough, or cracked skin.',
    'Intensivpflege für sehr trockene, raue oder rissige Haut.',
    'קרם לחות אינטנסיבי לעור יבש, מחוספס או סדוק מאוד.',
    'May sting on broken skin. Start with lower concentration if sensitive.',
    'Kann auf offener Haut brennen. Bei empfindlicher Haut mit niedrigerer Konzentration beginnen.',
    'עלול לצרוב על עור פגום. התחילו עם ריכוז נמוך יותר אם רגישים.',
    false, true, 100, 9.99,
    ARRAY['May sting on broken skin', 'Available in different concentrations'],
    ARRAY['Temporary stinging'],
    ARRAY['dry skin', 'cracked heels', 'keratosis pilaris', 'ichthyosis', 'psoriasis scales'],
    0, 'Apply twice daily'
),

-- Permethrin
(
    'Permethrin Cream 5%', 'Permethrin-Creme 5%', 'קרם פרמתרין 5%',
    'Permethrin', 'Permethrin', 'פרמתרין',
    50, 'cream', 'skin_care',
    'Apply to entire body from neck down. Wash off after 8-14 hours.',
    'Auf den gesamten Körper vom Hals abwärts auftragen. Nach 8-14 Stunden abwaschen.',
    'מרחו על כל הגוף מהצוואר ומטה. שטפו אחרי 8-14 שעות.',
    'Treatment for scabies and lice.',
    'Behandlung für Krätze und Läuse.',
    'טיפול בגרב וכינים.',
    'Treat all household contacts simultaneously. Wash all bedding.',
    'Alle Haushaltskontakte gleichzeitig behandeln. Gesamte Bettwäsche waschen.',
    'טפלו בכל אנשי הבית בו זמנית. כבסו את כל מצעי המיטה.',
    false, true, 30, 16.99,
    ARRAY['Treat all family members', 'May need second treatment after 7 days'],
    ARRAY['Itching (can worsen initially)', 'Burning', 'Tingling'],
    ARRAY['scabies', 'lice', 'head lice', 'pubic lice', 'mites'],
    2, 'Single application, repeat if needed'
),

-- Aloe Vera Gel
(
    'Aloe Vera Gel 99%', 'Aloe Vera Gel 99%', 'ג''ל אלוורה 99%',
    'Aloe barbadensis leaf extract', 'Aloe barbadensis Blattextrakt', 'תמצית עלי אלוורה ברבדנסיס',
    NULL, 'cream', 'skin_care',
    'Apply liberally to affected area as needed.',
    'Großzügig auf die betroffene Stelle auftragen, nach Bedarf.',
    'מרחו בשפע על האזור הפגוע לפי הצורך.',
    'Natural soothing gel for burns, sunburn, and skin irritation.',
    'Natürliches beruhigendes Gel für Verbrennungen, Sonnenbrand und Hautreizungen.',
    'ג''ל מרגיע טבעי לכוויות, כוויות שמש וגירוי בעור.',
    'Store in refrigerator for cooling effect. Natural product.',
    'Für kühlende Wirkung im Kühlschrank aufbewahren. Naturprodukt.',
    'אחסנו במקרר להשפעה מקררת. מוצר טבעי.',
    false, true, 150, 7.99,
    ARRAY['Natural product', 'Check for aloe allergy'],
    ARRAY['Allergic reaction (rare)'],
    ARRAY['sunburn', 'minor burns', 'skin irritation', 'after sun', 'skin soothing'],
    0, 'Apply as needed'
),

-- Sonnenschutz
(
    'Sunscreen SPF 50+ Water Resistant', 'Sonnenschutz LSF 50+ wasserfest', 'קרם הגנה SPF 50+ עמיד למים',
    'UV filters (Avobenzone, Octocrylene, Tinosorb)', 'UV-Filter (Avobenzon, Octocrylen, Tinosorb)', 'מסנני UV (אבובנזון, אוקטוקרילן, טינוסורב)',
    NULL, 'cream', 'skin_care',
    'Apply generously 15-30 minutes before sun exposure. Reapply every 2 hours.',
    'Großzügig 15-30 Minuten vor Sonneneinstrahlung auftragen. Alle 2 Stunden erneuern.',
    'מרחו בשפע 15-30 דקות לפני חשיפה לשמש. מרחו מחדש כל שעתיים.',
    'High protection sunscreen for face and body.',
    'Hochschutz-Sonnencreme für Gesicht und Körper.',
    'קרם הגנה גבוהה לפנים ולגוף.',
    'Reapply after swimming or sweating.',
    'Nach dem Schwimmen oder Schwitzen erneut auftragen.',
    'מרחו מחדש אחרי שחייה או הזעה.',
    false, true, 100, 14.99,
    ARRAY['Not a total sunblock', 'Avoid eyes', 'Reapply frequently'],
    ARRAY['Skin irritation (rare)', 'Eye irritation if contact'],
    ARRAY['sun protection', 'sunburn prevention', 'UV protection'],
    0, 'Apply before sun exposure'
),

-- After Sun
(
    'After Sun Cooling Lotion', 'After Sun Kühllotion', 'קרם אחרי שמש מקרר',
    'Aloe vera, Panthenol, Allantoin', 'Aloe vera, Panthenol, Allantoin', 'אלוורה, פנתנול, אלנטואין',
    NULL, 'cream', 'skin_care',
    'Apply generously after sun exposure. Can be reapplied as needed.',
    'Großzügig nach Sonneneinstrahlung auftragen. Kann nach Bedarf erneut aufgetragen werden.',
    'מרחו בשפע אחרי חשיפה לשמש. ניתן למרוח מחדש לפי הצורך.',
    'Moisturizing and cooling lotion for sun-exposed skin.',
    'Feuchtigkeitsspendende und kühlende Lotion für sonnenexponierte Haut.',
    'קרם לחות ומקרר לעור שנחשף לשמש.',
    'Store in refrigerator for enhanced cooling effect.',
    'Im Kühlschrank aufbewahren für verstärkte Kühlwirkung.',
    'אחסנו במקרר להשפעה מקררת משופרת.',
    false, true, 80, 9.99,
    ARRAY['For external use only', 'Not a treatment for severe sunburn'],
    ARRAY['None common'],
    ARRAY['sunburn relief', 'after sun', 'sun-exposed skin', 'skin cooling'],
    0, 'Apply as needed'
),

-- Wunddesinfektion
(
    'Povidone Iodine Solution 10%', 'Povidon-Iod Lösung 10% (Betaisodona)', 'תמיסת פוביון יוד 10%',
    'Povidone-iodine', 'Povidon-Iod', 'פוביון-יוד',
    100, 'drops', 'skin_care',
    'Apply to wound using cotton ball or gauze. May dilute for irrigation.',
    'Mit Wattebausch oder Gaze auf Wunde auftragen. Kann zur Spülung verdünnt werden.',
    'מרחו על פצע באמצעות צמר גפן או גזה. ניתן לדלל לשטיפה.',
    'Broad-spectrum antiseptic for wound care.',
    'Breitbandantiseptikum zur Wundversorgung.',
    'חומר חיטוי רחב טווח לטיפול בפצעים.',
    'May stain skin and fabric brown. Staining fades.',
    'Kann Haut und Stoff braun färben. Färbung verblasst.',
    'עלול להכתים עור ובד בחום. הכתם נעלם.',
    false, true, 100, 6.99,
    ARRAY['Stains skin brown', 'Avoid in thyroid disorders', 'Not for deep wounds'],
    ARRAY['Skin irritation', 'Staining'],
    ARRAY['wound care', 'cut', 'scrape', 'wound disinfection', 'antiseptic'],
    0, 'Apply as needed'
),

-- Octenisept
(
    'Octenidine Wound Spray', 'Octenisept Spray', 'תרסיס פצעים אוקטנידין',
    'Octenidine dihydrochloride, Phenoxyethanol', 'Octenidindihydrochlorid, Phenoxyethanol', 'אוקטנידין דיהידרוכלוריד, פנוקסיאתנול',
    NULL, 'spray', 'skin_care',
    'Spray on wound from 10-20cm distance. Let dry.',
    'Aus 10-20cm Entfernung auf Wunde sprühen. Trocknen lassen.',
    'התיזו על הפצע ממרחק 10-20 ס"מ. תנו לייבוש.',
    'Non-staining antiseptic wound spray.',
    'Nicht färbendes antiseptisches Wundspray.',
    'תרסיס חיטוי לפצעים שאינו מכתים.',
    'Does not sting. Does not stain. Fast-acting.',
    'Brennt nicht. Färbt nicht. Schnell wirkend.',
    'לא צורב. לא מכתים. מהיר פעולה.',
    false, true, 80, 11.99,
    ARRAY['Colorless', 'Does not sting', 'Safe for children'],
    ARRAY['None common'],
    ARRAY['wound care', 'wound disinfection', 'minor wounds', 'cuts', 'grazes'],
    0, 'Apply as needed'
)

ON CONFLICT (name_en) DO NOTHING;
