-- =====================================================
-- MEDICATIONS: Pain Relief (Schmerzmittel)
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

-- Ibuprofen 200mg (niedrige Dosis)
(
    'Ibuprofen 200mg', 'Ibuprofen 200mg', 'איבופרופן 200 מ"ג',
    'Ibuprofen', 'Ibuprofen', 'איבופרופן',
    200, 'tablet', 'pain_relief',
    'Take 1-2 tablets every 4-6 hours with food. Do not exceed 6 tablets in 24 hours.',
    'Nehmen Sie 1-2 Tabletten alle 4-6 Stunden mit dem Essen ein. Überschreiten Sie nicht 6 Tabletten in 24 Stunden.',
    'קחו 1-2 טבליות כל 4-6 שעות עם אוכל. אל תעברו על 6 טבליות ב-24 שעות.',
    'Low-dose NSAID for mild pain and fever. Suitable for occasional use.',
    'Niedrig dosiertes NSAR für leichte Schmerzen und Fieber. Geeignet für gelegentliche Anwendung.',
    'NSAID במינון נמוך לכאב קל וחום. מתאים לשימוש מזדמן.',
    'Take with food or milk to reduce stomach upset. Swallow whole with water.',
    'Mit Nahrung oder Milch einnehmen, um Magenbeschwerden zu reduzieren. Ganz mit Wasser schlucken.',
    'קחו עם אוכל או חלב להפחתת אי נוחות בקיבה. בלעו שלם עם מים.',
    false, true, 400, 5.99,
    ARRAY['Do not use if allergic to NSAIDs', 'Avoid if you have stomach ulcers', 'Not for use in last trimester of pregnancy'],
    ARRAY['Stomach upset', 'Nausea', 'Dizziness', 'Headache'],
    ARRAY['pain', 'headache', 'mild pain', 'toothache', 'menstrual pain', 'fever'],
    6, '1200mg'
),

-- Ibuprofen 600mg (hohe Dosis - rezeptpflichtig in DE)
(
    'Ibuprofen 600mg', 'Ibuprofen 600mg', 'איבופרופן 600 מ"ג',
    'Ibuprofen', 'Ibuprofen', 'איבופרופן',
    600, 'tablet', 'pain_relief',
    'Take 1 tablet every 6-8 hours with food. Do not exceed 3 tablets in 24 hours.',
    'Nehmen Sie 1 Tablette alle 6-8 Stunden mit dem Essen ein. Überschreiten Sie nicht 3 Tabletten in 24 Stunden.',
    'קחו טבליה אחת כל 6-8 שעות עם אוכל. אל תעברו על 3 טבליות ב-24 שעות.',
    'High-dose NSAID for moderate to severe pain and inflammation.',
    'Hochdosiertes NSAR für mittlere bis starke Schmerzen und Entzündungen.',
    'NSAID במינון גבוה לכאב בינוני עד חמור ודלקת.',
    'Take with food or milk. Do not crush or chew.',
    'Mit Nahrung oder Milch einnehmen. Nicht zerdrücken oder kauen.',
    'קחו עם אוכל או חלב. אל תרסקו או תלעסו.',
    true, true, 150, 12.99,
    ARRAY['Prescription required', 'Do not use if allergic to NSAIDs', 'Risk of cardiovascular events with long-term use'],
    ARRAY['Stomach upset', 'Nausea', 'Dizziness', 'Increased blood pressure', 'Kidney effects'],
    ARRAY['severe pain', 'arthritis', 'back pain', 'inflammation', 'post-operative pain'],
    18, '1800mg'
),

-- Ibuprofen Saft für Kinder
(
    'Ibuprofen Children Syrup 100mg/5ml', 'Ibuprofen Kindersaft 100mg/5ml', 'סירופ איבופרופן לילדים 100מ"ג/5מ"ל',
    'Ibuprofen', 'Ibuprofen', 'איבופרופן',
    100, 'syrup', 'pain_relief',
    'Dosage by weight: 5-10mg/kg every 6-8 hours. Use measuring syringe provided.',
    'Dosierung nach Gewicht: 5-10mg/kg alle 6-8 Stunden. Verwenden Sie die beiliegende Dosierspritze.',
    'מינון לפי משקל: 5-10מ"ג/ק"ג כל 6-8 שעות. השתמשו במזרק המדידה המצורף.',
    'Sugar-free strawberry flavored syrup for children. Fever and pain relief.',
    'Zuckerfreier Sirup mit Erdbeergeschmack für Kinder. Fieber- und Schmerzlinderung.',
    'סירופ בטעם תות ללא סוכר לילדים. להורדת חום והקלת כאב.',
    'Shake well before use. Can be given with or without food.',
    'Vor Gebrauch gut schütteln. Kann mit oder ohne Nahrung gegeben werden.',
    'נערו היטב לפני השימוש. ניתן לתת עם או בלי אוכל.',
    false, true, 80, 8.99,
    ARRAY['Not for infants under 3 months', 'Consult doctor for children under 6 months', 'Do not exceed recommended dose'],
    ARRAY['Stomach upset', 'Nausea', 'Rash (rare)'],
    ARRAY['children fever', 'children pain', 'teething pain', 'ear pain', 'vaccination fever'],
    0, 'Based on weight'
),

-- Paracetamol 1000mg
(
    'Paracetamol 1000mg', 'Paracetamol 1000mg', 'פרצטמול 1000 מ"ג',
    'Paracetamol (Acetaminophen)', 'Paracetamol (Acetaminophen)', 'פרצטמול (אצטמינופן)',
    1000, 'tablet', 'pain_relief',
    'Take 1 tablet every 4-6 hours. Do not exceed 4 tablets in 24 hours.',
    'Nehmen Sie 1 Tablette alle 4-6 Stunden ein. Überschreiten Sie nicht 4 Tabletten in 24 Stunden.',
    'קחו טבליה אחת כל 4-6 שעות. אל תעברו על 4 טבליות ב-24 שעות.',
    'High-strength paracetamol for moderate pain and high fever.',
    'Hochdosiertes Paracetamol für mittlere Schmerzen und hohes Fieber.',
    'פרצטמול במינון גבוה לכאב בינוני וחום גבוה.',
    'Can be taken with or without food. Swallow whole with water.',
    'Kann mit oder ohne Nahrung eingenommen werden. Ganz mit Wasser schlucken.',
    'ניתן לקחת עם או בלי אוכל. בלעו שלם עם מים.',
    false, true, 300, 6.99,
    ARRAY['Do not exceed 4000mg daily', 'Avoid alcohol - risk of liver damage', 'Check other medications for paracetamol content'],
    ARRAY['Rarely causes side effects when used correctly', 'Allergic reactions (rare)', 'Liver damage with overdose'],
    ARRAY['pain', 'headache', 'fever', 'migraine', 'moderate pain', 'post-operative pain'],
    12, '4000mg'
),

-- Paracetamol Zäpfchen für Kinder
(
    'Paracetamol Suppository 125mg', 'Paracetamol Zäpfchen 125mg', 'פתילות פרצטמול 125 מ"ג',
    'Paracetamol (Acetaminophen)', 'Paracetamol (Acetaminophen)', 'פרצטמול (אצטמינופן)',
    125, 'suppository', 'pain_relief',
    'Insert 1 suppository rectally every 4-6 hours. For children 1-5 years.',
    'Führen Sie 1 Zäpfchen rektal alle 4-6 Stunden ein. Für Kinder 1-5 Jahre.',
    'הכניסו פתילה אחת דרך פי הטבעת כל 4-6 שעות. לילדים בגילאי 1-5.',
    'Rectal paracetamol for children who cannot take oral medication.',
    'Rektales Paracetamol für Kinder, die keine orale Medikation einnehmen können.',
    'פרצטמול רקטלי לילדים שאינם יכולים ליטול תרופות דרך הפה.',
    'Store in refrigerator. Allow to warm slightly before use.',
    'Im Kühlschrank aufbewahren. Vor Gebrauch leicht erwärmen lassen.',
    'אחסנו במקרר. אפשרו להתחמם מעט לפני השימוש.',
    false, true, 60, 7.49,
    ARRAY['For rectal use only', 'Do not exceed recommended dose', 'Consult doctor for prolonged use'],
    ARRAY['Local irritation (rare)', 'Allergic reactions (very rare)'],
    ARRAY['children fever', 'vomiting child', 'unable to swallow', 'infant fever'],
    0, '60mg/kg/day'
),

-- Paracetamol Zäpfchen 250mg
(
    'Paracetamol Suppository 250mg', 'Paracetamol Zäpfchen 250mg', 'פתילות פרצטמול 250 מ"ג',
    'Paracetamol (Acetaminophen)', 'Paracetamol (Acetaminophen)', 'פרצטמול (אצטמינופן)',
    250, 'suppository', 'pain_relief',
    'Insert 1 suppository rectally every 4-6 hours. For children 5-12 years.',
    'Führen Sie 1 Zäpfchen rektal alle 4-6 Stunden ein. Für Kinder 5-12 Jahre.',
    'הכניסו פתילה אחת דרך פי הטבעת כל 4-6 שעות. לילדים בגילאי 5-12.',
    'Rectal paracetamol for older children who cannot take oral medication.',
    'Rektales Paracetamol für ältere Kinder, die keine orale Medikation einnehmen können.',
    'פרצטמול רקטלי לילדים גדולים יותר שאינם יכולים ליטול תרופות דרך הפה.',
    'Store in refrigerator. Allow to warm slightly before use.',
    'Im Kühlschrank aufbewahren. Vor Gebrauch leicht erwärmen lassen.',
    'אחסנו במקרר. אפשרו להתחמם מעט לפני השימוש.',
    false, true, 50, 8.49,
    ARRAY['For rectal use only', 'Do not exceed recommended dose'],
    ARRAY['Local irritation (rare)'],
    ARRAY['children fever', 'vomiting child', 'unable to swallow', 'child pain'],
    0, '60mg/kg/day'
),

-- Naproxen
(
    'Naproxen 250mg', 'Naproxen 250mg', 'נפרוקסן 250 מ"ג',
    'Naproxen sodium', 'Naproxen-Natrium', 'נפרוקסן נתרן',
    250, 'tablet', 'pain_relief',
    'Take 1 tablet every 8-12 hours with food. Maximum 3 tablets per day.',
    'Nehmen Sie 1 Tablette alle 8-12 Stunden mit dem Essen ein. Maximal 3 Tabletten pro Tag.',
    'קחו טבליה אחת כל 8-12 שעות עם אוכל. מקסימום 3 טבליות ליום.',
    'Long-acting NSAID for pain, inflammation, and fever. Lasts longer than ibuprofen.',
    'Lang wirkendes NSAR für Schmerzen, Entzündungen und Fieber. Wirkt länger als Ibuprofen.',
    'NSAID ארוך טווח לכאב, דלקת וחום. פועל יותר זמן מאיבופרופן.',
    'Take with food or milk. Do not lie down for 30 minutes after taking.',
    'Mit Nahrung oder Milch einnehmen. Legen Sie sich 30 Minuten nach der Einnahme nicht hin.',
    'קחו עם אוכל או חלב. אל תשכבו במשך 30 דקות אחרי הנטילה.',
    false, true, 100, 9.99,
    ARRAY['Not for children under 12', 'Avoid if allergic to NSAIDs', 'Increased cardiovascular risk'],
    ARRAY['Stomach upset', 'Heartburn', 'Dizziness', 'Drowsiness'],
    ARRAY['menstrual pain', 'arthritis', 'muscle pain', 'back pain', 'gout', 'tendinitis'],
    12, '750mg'
),

-- Naproxen 500mg
(
    'Naproxen 500mg', 'Naproxen 500mg', 'נפרוקסן 500 מ"ג',
    'Naproxen sodium', 'Naproxen-Natrium', 'נפרוקסן נתרן',
    500, 'tablet', 'pain_relief',
    'Take 1 tablet every 12 hours with food. Maximum 2 tablets per day.',
    'Nehmen Sie 1 Tablette alle 12 Stunden mit dem Essen ein. Maximal 2 Tabletten pro Tag.',
    'קחו טבליה אחת כל 12 שעות עם אוכל. מקסימום 2 טבליות ליום.',
    'Strong, long-acting NSAID for moderate to severe pain.',
    'Starkes, lang wirkendes NSAR für mittlere bis starke Schmerzen.',
    'NSAID חזק וארוך טווח לכאב בינוני עד חמור.',
    'Take with full glass of water. Avoid alcohol.',
    'Mit vollem Glas Wasser einnehmen. Alkohol vermeiden.',
    'קחו עם כוס מים מלאה. הימנעו מאלכוהול.',
    true, true, 80, 14.99,
    ARRAY['Prescription only', 'Increased GI bleeding risk', 'Not for long-term use without supervision'],
    ARRAY['Stomach ulcers', 'Kidney problems', 'High blood pressure', 'Edema'],
    ARRAY['severe arthritis', 'chronic pain', 'rheumatoid arthritis', 'ankylosing spondylitis'],
    18, '1000mg'
),

-- Diclofenac Gel
(
    'Diclofenac Gel 1%', 'Diclofenac Gel 1%', 'ג''ל דיקלופנק 1%',
    'Diclofenac sodium', 'Diclofenac-Natrium', 'דיקלופנק נתרן',
    10, 'cream', 'pain_relief',
    'Apply 2-4g to affected area 3-4 times daily. Massage gently.',
    'Tragen Sie 2-4g auf die betroffene Stelle 3-4 mal täglich auf. Sanft einmassieren.',
    'מרחו 2-4 גרם על האזור הפגוע 3-4 פעמים ביום. עסו בעדינות.',
    'Topical NSAID for localized muscle and joint pain.',
    'Topisches NSAR für lokalisierte Muskel- und Gelenkschmerzen.',
    'NSAID מקומי לכאבי שרירים ומפרקים מקומיים.',
    'Wash hands after application. Do not apply to broken skin.',
    'Nach dem Auftragen Hände waschen. Nicht auf offene Haut auftragen.',
    'שטפו ידיים אחרי המריחה. אל תמרחו על עור פגוע.',
    false, true, 120, 11.99,
    ARRAY['For external use only', 'Avoid eyes and mucous membranes', 'Do not use with occlusive dressings'],
    ARRAY['Local skin reactions', 'Rash', 'Itching'],
    ARRAY['muscle pain', 'joint pain', 'sports injury', 'sprain', 'strain', 'localized pain'],
    14, '16g per joint per day'
),

-- Diclofenac Tabletten
(
    'Diclofenac 50mg', 'Diclofenac 50mg', 'דיקלופנק 50 מ"ג',
    'Diclofenac sodium', 'Diclofenac-Natrium', 'דיקלופנק נתרן',
    50, 'tablet', 'pain_relief',
    'Take 1 tablet 2-3 times daily with food.',
    'Nehmen Sie 1 Tablette 2-3 mal täglich mit dem Essen ein.',
    'קחו טבליה אחת 2-3 פעמים ביום עם אוכל.',
    'Potent NSAID for inflammatory conditions and moderate to severe pain.',
    'Wirksames NSAR für entzündliche Erkrankungen und mittlere bis starke Schmerzen.',
    'NSAID יעיל למצבים דלקתיים וכאב בינוני עד חמור.',
    'Swallow whole with water. Take with food to reduce stomach irritation.',
    'Ganz mit Wasser schlucken. Mit Nahrung einnehmen, um Magenreizung zu reduzieren.',
    'בלעו שלם עם מים. קחו עם אוכל להפחתת גירוי בקיבה.',
    true, true, 90, 15.99,
    ARRAY['Prescription required', 'Highest cardiovascular risk among NSAIDs', 'Contraindicated in heart failure'],
    ARRAY['Stomach ulcers', 'Liver problems', 'Kidney problems', 'Cardiovascular events'],
    ARRAY['arthritis', 'gout', 'post-operative pain', 'dental pain', 'migraine'],
    18, '150mg'
),

-- Metamizol (Novalgin)
(
    'Metamizole 500mg', 'Metamizol 500mg (Novalgin)', 'מטמיזול 500 מ"ג',
    'Metamizole sodium', 'Metamizol-Natrium', 'מטמיזול נתרן',
    500, 'tablet', 'pain_relief',
    'Take 1-2 tablets up to 4 times daily. Maximum 4g per day.',
    'Nehmen Sie 1-2 Tabletten bis zu 4 mal täglich ein. Maximal 4g pro Tag.',
    'קחו 1-2 טבליות עד 4 פעמים ביום. מקסימום 4 גרם ליום.',
    'Strong analgesic and antipyretic. Not an NSAID.',
    'Starkes Schmerzmittel und Fiebersenker. Kein NSAR.',
    'משכך כאבים ומוריד חום חזק. אינו NSAID.',
    'Take with water. Can be taken with or without food.',
    'Mit Wasser einnehmen. Kann mit oder ohne Nahrung eingenommen werden.',
    'קחו עם מים. ניתן לקחת עם או בלי אוכל.',
    true, true, 60, 8.99,
    ARRAY['Risk of agranulocytosis (rare but serious)', 'Not available in some countries (UK, USA)', 'Monitor for signs of infection'],
    ARRAY['Low blood pressure', 'Allergic reactions', 'Blood disorders (rare)'],
    ARRAY['colic', 'severe pain', 'high fever', 'post-operative pain', 'tumor pain'],
    15, '4000mg'
),

-- Tramadol
(
    'Tramadol 50mg', 'Tramadol 50mg', 'טרמדול 50 מ"ג',
    'Tramadol hydrochloride', 'Tramadolhydrochlorid', 'טרמדול הידרוכלוריד',
    50, 'capsule', 'pain_relief',
    'Take 1-2 capsules every 4-6 hours as needed. Maximum 400mg per day.',
    'Nehmen Sie 1-2 Kapseln alle 4-6 Stunden nach Bedarf. Maximal 400mg pro Tag.',
    'קחו 1-2 כמוסות כל 4-6 שעות לפי הצורך. מקסימום 400 מ"ג ליום.',
    'Opioid-like pain reliever for moderate to moderately severe pain.',
    'Opioidähnliches Schmerzmittel für mittlere bis mäßig starke Schmerzen.',
    'משכך כאבים דמוי אופיואיד לכאב בינוני עד בינוני-חמור.',
    'Can cause drowsiness. Do not drive or operate machinery.',
    'Kann Schläfrigkeit verursachen. Nicht Auto fahren oder Maschinen bedienen.',
    'עלול לגרום לנמנום. אין לנהוג או להפעיל מכונות.',
    true, true, 30, 24.99,
    ARRAY['Controlled substance', 'Risk of dependence', 'Do not combine with alcohol', 'Seizure risk'],
    ARRAY['Nausea', 'Dizziness', 'Constipation', 'Drowsiness', 'Headache'],
    ARRAY['moderate pain', 'chronic pain', 'post-operative pain', 'cancer pain'],
    18, '400mg'
),

-- Tilidin
(
    'Tilidine/Naloxone 50/4mg', 'Tilidin/Naloxon 50/4mg', 'טילידין/נלוקסון 50/4 מ"ג',
    'Tilidine + Naloxone', 'Tilidin + Naloxon', 'טילידין + נלוקסון',
    50, 'tablet', 'pain_relief',
    'Take 1 tablet every 6 hours as prescribed. Do not exceed prescribed dose.',
    'Nehmen Sie 1 Tablette alle 6 Stunden wie verschrieben ein. Überschreiten Sie nicht die verschriebene Dosis.',
    'קחו טבליה אחת כל 6 שעות לפי המרשם. אל תחרגו מהמינון שנקבע.',
    'Opioid analgesic combined with naloxone to prevent misuse.',
    'Opioid-Schmerzmittel kombiniert mit Naloxon zur Missbrauchsprävention.',
    'משכך כאבים אופיואידי משולב עם נלוקסון למניעת שימוש לרעה.',
    'Swallow whole. Do not crush or chew.',
    'Ganz schlucken. Nicht zerdrücken oder kauen.',
    'בלעו שלם. אל תרסקו או תלעסו.',
    true, true, 20, 29.99,
    ARRAY['Strict prescription required (BTM in Germany)', 'Risk of dependence', 'Do not combine with other opioids'],
    ARRAY['Nausea', 'Vomiting', 'Dizziness', 'Sweating', 'Constipation'],
    ARRAY['severe pain', 'chronic pain', 'cancer pain', 'post-surgical pain'],
    18, '600mg Tilidine'
),

-- Muskelrelaxans
(
    'Methocarbamol 750mg', 'Methocarbamol 750mg', 'מתוקרבמול 750 מ"ג',
    'Methocarbamol', 'Methocarbamol', 'מתוקרבמול',
    750, 'tablet', 'pain_relief',
    'Take 2 tablets 4 times daily initially, then 1 tablet 4 times daily.',
    'Nehmen Sie anfangs 2 Tabletten 4 mal täglich, dann 1 Tablette 4 mal täglich.',
    'קחו 2 טבליות 4 פעמים ביום בהתחלה, ואז טבליה אחת 4 פעמים ביום.',
    'Muscle relaxant for acute musculoskeletal pain and muscle spasms.',
    'Muskelrelaxans für akute muskuloskelettale Schmerzen und Muskelkrämpfe.',
    'מרפה שרירים לכאבי שרירים ושלד חריפים ועוויתות שרירים.',
    'May cause drowsiness. Use caution when driving.',
    'Kann Schläfrigkeit verursachen. Vorsicht beim Autofahren.',
    'עלול לגרום לנמנום. נקטו זהירות בנהיגה.',
    true, true, 40, 18.99,
    ARRAY['Prescription required', 'Do not combine with alcohol', 'May affect coordination'],
    ARRAY['Drowsiness', 'Dizziness', 'Nausea', 'Blurred vision'],
    ARRAY['muscle spasm', 'back spasm', 'neck pain', 'muscle stiffness', 'whiplash'],
    18, '6000mg'
),

-- Kombinationspräparat
(
    'Paracetamol/Codeine 500/30mg', 'Paracetamol/Codein 500/30mg', 'פרצטמול/קודאין 500/30 מ"ג',
    'Paracetamol + Codeine phosphate', 'Paracetamol + Codeinphosphat', 'פרצטמול + קודאין פוספט',
    500, 'tablet', 'pain_relief',
    'Take 1-2 tablets every 4-6 hours. Maximum 8 tablets per day.',
    'Nehmen Sie 1-2 Tabletten alle 4-6 Stunden ein. Maximal 8 Tabletten pro Tag.',
    'קחו 1-2 טבליות כל 4-6 שעות. מקסימום 8 טבליות ליום.',
    'Combination analgesic for moderate to severe pain when paracetamol alone is insufficient.',
    'Kombinationsschmerzmittel für mittlere bis starke Schmerzen, wenn Paracetamol allein nicht ausreicht.',
    'משכך כאבים משולב לכאב בינוני עד חמור כאשר פרצטמול לבד אינו מספיק.',
    'May cause drowsiness and constipation. Drink plenty of fluids.',
    'Kann Schläfrigkeit und Verstopfung verursachen. Viel Flüssigkeit trinken.',
    'עלול לגרום לנמנום ועצירות. שתו הרבה נוזלים.',
    true, true, 25, 16.99,
    ARRAY['Contains opioid', 'Risk of dependence with prolonged use', 'Do not exceed paracetamol limit'],
    ARRAY['Constipation', 'Drowsiness', 'Nausea', 'Dizziness'],
    ARRAY['moderate pain', 'dental pain', 'post-operative pain', 'injury pain', 'back pain'],
    18, '8 tablets'
),

-- Topisches Präparat mit Capsaicin
(
    'Capsaicin Cream 0.025%', 'Capsaicin-Creme 0,025%', 'קרם קפסאיצין 0.025%',
    'Capsaicin', 'Capsaicin', 'קפסאיצין',
    0.25, 'cream', 'pain_relief',
    'Apply a thin layer to affected area 3-4 times daily.',
    'Tragen Sie eine dünne Schicht 3-4 mal täglich auf die betroffene Stelle auf.',
    'מרחו שכבה דקה על האזור הפגוע 3-4 פעמים ביום.',
    'Natural pain relief from chili peppers. Works by depleting substance P.',
    'Natürliche Schmerzlinderung aus Chilischoten. Wirkt durch Abbau von Substanz P.',
    'הקלת כאב טבעית מפלפל חריף. פועל על ידי דלדול חומר P.',
    'Wash hands thoroughly after application. Avoid eyes and mucous membranes.',
    'Hände nach dem Auftragen gründlich waschen. Kontakt mit Augen und Schleimhäuten vermeiden.',
    'שטפו ידיים היטב אחרי המריחה. הימנעו מעיניים וריריות.',
    false, true, 70, 14.99,
    ARRAY['Initial burning sensation is normal', 'Do not use on broken skin', 'Do not apply heat to treated area'],
    ARRAY['Burning sensation', 'Redness', 'Stinging'],
    ARRAY['arthritis', 'neuropathic pain', 'joint pain', 'muscle pain', 'diabetic neuropathy'],
    18, 'Apply 3-4 times daily'
),

-- Menthol-Salbe
(
    'Menthol Pain Relief Balm', 'Menthol-Schmerzbalsam', 'משחת מנטול להקלת כאב',
    'Menthol, Camphor, Eucalyptus oil', 'Menthol, Campher, Eukalyptusöl', 'מנטול, קמפור, שמן אקליפטוס',
    NULL, 'ointment', 'pain_relief',
    'Apply to affected area and massage gently. Use up to 4 times daily.',
    'Auf die betroffene Stelle auftragen und sanft einmassieren. Bis zu 4 mal täglich anwenden.',
    'מרחו על האזור הפגוע ועסו בעדינות. השתמשו עד 4 פעמים ביום.',
    'Cooling pain relief balm for muscles and joints.',
    'Kühlender Schmerzbalsam für Muskeln und Gelenke.',
    'משחת הקלת כאב מקררת לשרירים ומפרקים.',
    'For external use only. Avoid contact with eyes.',
    'Nur zur äußerlichen Anwendung. Kontakt mit Augen vermeiden.',
    'לשימוש חיצוני בלבד. הימנעו ממגע עם עיניים.',
    false, true, 150, 8.99,
    ARRAY['Do not apply to wounds or irritated skin', 'Do not use with heating pads'],
    ARRAY['Skin irritation', 'Allergic reaction (rare)'],
    ARRAY['muscle ache', 'sports injury', 'joint stiffness', 'minor sprains', 'back pain'],
    6, 'Apply up to 4 times daily'
)

ON CONFLICT (name_en) DO NOTHING;
