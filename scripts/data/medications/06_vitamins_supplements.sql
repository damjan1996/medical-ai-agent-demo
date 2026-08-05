-- =====================================================
-- MEDICATIONS: Vitamins & Supplements (Vitamine & Nahrungsergänzung)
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

-- Multivitamin
(
    'Multivitamin A-Z Complete', 'Multivitamin A-Z Komplett', 'מולטיויטמין A-Z מלא',
    'Vitamins A, B-complex, C, D, E, K + minerals', 'Vitamine A, B-Komplex, C, D, E, K + Mineralien', 'ויטמינים A, קומפלקס B, C, D, E, K + מינרלים',
    NULL, 'tablet', 'vitamins',
    'Take 1 tablet daily with a meal.',
    'Nehmen Sie 1 Tablette täglich zu einer Mahlzeit ein.',
    'קחו טבליה אחת ביום עם ארוחה.',
    'Complete daily vitamin and mineral supplement.',
    'Vollständige tägliche Vitamin- und Mineralstoffergänzung.',
    'תוסף ויטמינים ומינרלים יומי מלא.',
    'Take with food for best absorption.',
    'Mit Nahrung für beste Aufnahme einnehmen.',
    'קחו עם אוכל לספיגה מיטבית.',
    false, true, 200, 14.99,
    ARRAY['Do not exceed recommended dose', 'May interact with certain medications'],
    ARRAY['Stomach upset if taken on empty stomach'],
    ARRAY['vitamin deficiency', 'general health', 'nutritional support', 'immune support', 'energy'],
    12, '1 tablet'
),

-- Vitamin B-Komplex
(
    'Vitamin B Complex', 'Vitamin B-Komplex', 'קומפלקס ויטמין B',
    'B1, B2, B3, B5, B6, B7, B9, B12', 'B1, B2, B3, B5, B6, B7, B9, B12', 'B1, B2, B3, B5, B6, B7, B9, B12',
    NULL, 'tablet', 'vitamins',
    'Take 1 tablet daily with a meal.',
    'Nehmen Sie 1 Tablette täglich zu einer Mahlzeit ein.',
    'קחו טבליה אחת ביום עם ארוחה.',
    'Complete B-vitamin complex for energy and nervous system.',
    'Vollständiger B-Vitamin-Komplex für Energie und Nervensystem.',
    'קומפלקס ויטמין B מלא לאנרגיה ולמערכת העצבים.',
    'May cause bright yellow urine - this is normal.',
    'Kann leuchtend gelben Urin verursachen - das ist normal.',
    'עלול לגרום לשתן צהוב בהיר - זה נורמלי.',
    false, true, 150, 11.99,
    ARRAY['May turn urine bright yellow (harmless)', 'High doses of B6 can cause nerve problems'],
    ARRAY['Nausea (if taken without food)', 'Yellow urine'],
    ARRAY['energy', 'fatigue', 'nerve health', 'metabolism', 'stress support', 'B vitamin'],
    12, '1 tablet'
),

-- Vitamin B12
(
    'Vitamin B12 1000mcg', 'Vitamin B12 1000µg', 'ויטמין B12 1000 מק"ג',
    'Cyanocobalamin', 'Cyanocobalamin', 'ציאנוקובלמין',
    1, 'tablet', 'vitamins',
    'Take 1 tablet daily. Dissolve under tongue for best absorption.',
    'Nehmen Sie 1 Tablette täglich ein. Unter der Zunge auflösen für beste Aufnahme.',
    'קחו טבליה אחת ביום. המיסו מתחת ללשון לספיגה מיטבית.',
    'Essential for nerve function and blood cell formation.',
    'Essentiell für Nervenfunktion und Blutbildung.',
    'חיוני לתפקוד העצבים וליצירת תאי דם.',
    'Sublingual form for better absorption.',
    'Sublinguale Form für bessere Aufnahme.',
    'צורה תת-לשונית לספיגה טובה יותר.',
    false, true, 180, 9.99,
    ARRAY['Essential for vegans and vegetarians', 'May need higher doses if deficient'],
    ARRAY['Generally very safe', 'Mild diarrhea (high doses)'],
    ARRAY['B12 deficiency', 'vegan', 'vegetarian', 'anemia', 'fatigue', 'nerve function', 'energy'],
    0, '1000mcg'
),

-- Folsäure
(
    'Folic Acid 400mcg', 'Folsäure 400µg', 'חומצה פולית 400 מק"ג',
    'Folic acid', 'Folsäure', 'חומצה פולית',
    0.4, 'tablet', 'vitamins',
    'Take 1 tablet daily.',
    'Nehmen Sie 1 Tablette täglich ein.',
    'קחו טבליה אחת ביום.',
    'Essential B vitamin for cell division and pregnancy.',
    'Essentielles B-Vitamin für Zellteilung und Schwangerschaft.',
    'ויטמין B חיוני לחלוקת תאים ולהריון.',
    'Especially important before and during early pregnancy.',
    'Besonders wichtig vor und in der frühen Schwangerschaft.',
    'חשוב במיוחד לפני ובמהלך ההריון המוקדם.',
    false, true, 200, 6.99,
    ARRAY['Essential for pregnancy', 'May mask B12 deficiency at high doses'],
    ARRAY['Generally very safe'],
    ARRAY['pregnancy', 'prenatal', 'fertility', 'cell division', 'anemia'],
    0, '400mcg'
),

-- Folsäure 5mg (therapeutisch)
(
    'Folic Acid 5mg', 'Folsäure 5mg', 'חומצה פולית 5 מ"ג',
    'Folic acid', 'Folsäure', 'חומצה פולית',
    5, 'tablet', 'vitamins',
    'Take 1 tablet daily as directed by doctor.',
    'Nehmen Sie 1 Tablette täglich nach ärztlicher Anweisung ein.',
    'קחו טבליה אחת ביום לפי הנחיות הרופא.',
    'High-dose folic acid for deficiency or pregnancy with neural tube defect risk.',
    'Hochdosierte Folsäure für Mangel oder Schwangerschaft mit Neuralrohrdefektrisiko.',
    'חומצה פולית במינון גבוה לחסר או הריון עם סיכון לליקוי בצינור העצבי.',
    'Prescription dose. For specific medical conditions.',
    'Verschreibungsdosis. Für spezifische medizinische Zustände.',
    'מינון מרשם. למצבים רפואיים ספציפיים.',
    true, true, 80, 8.99,
    ARRAY['Prescription required', 'May mask B12 deficiency'],
    ARRAY['Generally safe at prescribed doses'],
    ARRAY['folate deficiency', 'methotrexate', 'high risk pregnancy', 'epilepsy pregnancy'],
    0, '5mg'
),

-- Eisen
(
    'Iron 100mg (Ferrous Fumarate)', 'Eisen 100mg (Eisenfumarat)', 'ברזל 100 מ"ג (פומראט ברזל)',
    'Ferrous fumarate', 'Eisen(II)-fumarat', 'פומראט ברזל',
    100, 'tablet', 'vitamins',
    'Take 1 tablet daily on empty stomach with vitamin C.',
    'Nehmen Sie 1 Tablette täglich auf nüchternen Magen mit Vitamin C ein.',
    'קחו טבליה אחת ביום על קיבה ריקה עם ויטמין C.',
    'Iron supplement for iron deficiency anemia.',
    'Eisenergänzung für Eisenmangelanämie.',
    'תוסף ברזל לאנמיה מחוסר ברזל.',
    'Take 2 hours away from antacids. May cause dark stools.',
    '2 Stunden Abstand zu Antazida. Kann dunklen Stuhl verursachen.',
    'קחו במרווח של שעתיים מנוגדי חומצה. עלול לגרום לצואה כהה.',
    false, true, 120, 8.99,
    ARRAY['Keep away from children - toxic in overdose', 'May cause dark stools', 'Constipation common'],
    ARRAY['Constipation', 'Nausea', 'Stomach upset', 'Dark stools'],
    ARRAY['iron deficiency', 'anemia', 'fatigue', 'heavy periods', 'vegetarian', 'pregnancy'],
    12, '100mg'
),

-- Eisen flüssig
(
    'Iron Liquid 5mg/ml', 'Eisen Saft 5mg/ml', 'ברזל נוזלי 5מ"ג/מ"ל',
    'Iron polymaltose', 'Eisen-Polymaltose', 'פולימלטוז ברזל',
    5, 'syrup', 'vitamins',
    'Adults: 10-20ml daily. Children: by weight.',
    'Erwachsene: 10-20ml täglich. Kinder: nach Gewicht.',
    'מבוגרים: 10-20 מ"ל ביום. ילדים: לפי משקל.',
    'Better tolerated liquid iron for adults and children.',
    'Besser verträgliches flüssiges Eisen für Erwachsene und Kinder.',
    'ברזל נוזלי הנסבל טוב יותר למבוגרים ולילדים.',
    'Use straw to prevent tooth staining. Mix with juice.',
    'Strohhalm verwenden, um Zahnverfärbung zu verhindern. Mit Saft mischen.',
    'השתמשו בקשית למניעת הכתמת שיניים. ערבבו עם מיץ.',
    false, true, 60, 14.99,
    ARRAY['Use straw for teeth protection', 'May stain teeth'],
    ARRAY['Less constipation than tablets', 'Tooth staining'],
    ARRAY['iron deficiency children', 'anemia children', 'cannot swallow tablets'],
    0, 'Based on weight'
),

-- Calcium + D3
(
    'Calcium 600mg + Vitamin D3 400IU', 'Calcium 600mg + Vitamin D3 400IE', 'סידן 600 מ"ג + ויטמין D3 400 יחב"ל',
    'Calcium carbonate, Cholecalciferol', 'Calciumcarbonat, Cholecalciferol', 'קלציום קרבונט, כולקלציפרול',
    600, 'tablet', 'vitamins',
    'Take 1 tablet 1-2 times daily with food.',
    'Nehmen Sie 1 Tablette 1-2 mal täglich mit Nahrung ein.',
    'קחו טבליה אחת 1-2 פעמים ביום עם אוכל.',
    'Calcium and vitamin D for bone health.',
    'Calcium und Vitamin D für Knochengesundheit.',
    'סידן וויטמין D לבריאות העצמות.',
    'Take at different time from iron. Take with meals.',
    'Getrennt von Eisen einnehmen. Mit Mahlzeiten einnehmen.',
    'קחו בזמן שונה מברזל. קחו עם ארוחות.',
    false, true, 150, 12.99,
    ARRAY['Take 2 hours apart from iron', 'May cause kidney stones at high doses'],
    ARRAY['Constipation', 'Gas', 'Bloating'],
    ARRAY['bone health', 'osteoporosis prevention', 'calcium deficiency', 'menopause', 'elderly'],
    12, '1500mg calcium'
),

-- Vitamin D3 2000 IE
(
    'Vitamin D3 2000 IU', 'Vitamin D3 2000 IE', 'ויטמין D3 2000 יחב"ל',
    'Cholecalciferol (Vitamin D3)', 'Cholecalciferol (Vitamin D3)', 'כולקלציפרול (ויטמין D3)',
    NULL, 'capsule', 'vitamins',
    'Take 1 capsule daily with a fatty meal.',
    'Nehmen Sie 1 Kapsel täglich mit einer fetthaltigen Mahlzeit ein.',
    'קחו כמוסה אחת ביום עם ארוחה שמנה.',
    'Higher dose vitamin D for those with deficiency or limited sun exposure.',
    'Höher dosiertes Vitamin D für Personen mit Mangel oder begrenzter Sonneneinstrahlung.',
    'ויטמין D במינון גבוה יותר לאנשים עם חסר או חשיפה מוגבלת לשמש.',
    'Best absorbed with fatty food.',
    'Wird am besten mit fetthaltiger Nahrung aufgenommen.',
    'נספג בצורה הטובה ביותר עם אוכל שמני.',
    false, true, 180, 11.99,
    ARRAY['Monitor blood levels with very high doses', 'Can accumulate'],
    ARRAY['Usually well tolerated'],
    ARRAY['vitamin D deficiency', 'bone health', 'immune support', 'winter', 'indoor lifestyle'],
    0, '4000 IU'
),

-- Vitamin D3 4000 IE
(
    'Vitamin D3 4000 IU', 'Vitamin D3 4000 IE', 'ויטמין D3 4000 יחב"ל',
    'Cholecalciferol (Vitamin D3)', 'Cholecalciferol (Vitamin D3)', 'כולקלציפרול (ויטמין D3)',
    NULL, 'capsule', 'vitamins',
    'Take 1 capsule daily with a fatty meal.',
    'Nehmen Sie 1 Kapsel täglich mit einer fetthaltigen Mahlzeit ein.',
    'קחו כמוסה אחת ביום עם ארוחה שמנה.',
    'High-dose vitamin D for severe deficiency (under medical supervision).',
    'Hochdosiertes Vitamin D für schweren Mangel (unter ärztlicher Aufsicht).',
    'ויטמין D במינון גבוה לחסר חמור (תחת פיקוח רפואי).',
    'Consider blood level monitoring.',
    'Blutspiegel-Monitoring in Betracht ziehen.',
    'שקלו ניטור רמות בדם.',
    false, true, 100, 14.99,
    ARRAY['High dose - monitor blood levels', 'Consult doctor for long-term use'],
    ARRAY['Hypercalcemia if overdosed'],
    ARRAY['severe vitamin D deficiency', 'obesity', 'malabsorption', 'dark skin'],
    18, '4000 IU'
),

-- Omega-3
(
    'Omega-3 Fish Oil 1000mg', 'Omega-3 Fischöl 1000mg', 'שמן דגים אומגה-3 1000 מ"ג',
    'EPA 180mg, DHA 120mg', 'EPA 180mg, DHA 120mg', 'EPA 180 מ"ג, DHA 120 מ"ג',
    1000, 'capsule', 'vitamins',
    'Take 1-3 capsules daily with meals.',
    'Nehmen Sie 1-3 Kapseln täglich mit den Mahlzeiten ein.',
    'קחו 1-3 כמוסות ביום עם ארוחות.',
    'Essential fatty acids for heart and brain health.',
    'Essentielle Fettsäuren für Herz- und Gehirngesundheit.',
    'חומצות שומן חיוניות לבריאות הלב והמוח.',
    'Store in refrigerator. Take with food to reduce fishy aftertaste.',
    'Im Kühlschrank aufbewahren. Mit Nahrung einnehmen, um fischigen Nachgeschmack zu reduzieren.',
    'אחסנו במקרר. קחו עם אוכל להפחתת טעם דגים.',
    false, true, 120, 16.99,
    ARRAY['May increase bleeding with anticoagulants', 'Check for fish allergy'],
    ARRAY['Fishy burps', 'Stomach upset'],
    ARRAY['heart health', 'brain health', 'omega-3', 'cholesterol', 'joint health', 'dry eyes'],
    12, '3000mg'
),

-- Omega-3 vegan
(
    'Omega-3 Algae Oil DHA', 'Omega-3 Algenöl DHA', 'שמן אצות אומגה-3 DHA',
    'DHA from algae', 'DHA aus Algen', 'DHA מאצות',
    500, 'capsule', 'vitamins',
    'Take 1-2 capsules daily with a meal.',
    'Nehmen Sie 1-2 Kapseln täglich mit einer Mahlzeit ein.',
    'קחו 1-2 כמוסות ביום עם ארוחה.',
    'Plant-based omega-3 source from algae. Suitable for vegans.',
    'Pflanzliche Omega-3-Quelle aus Algen. Für Veganer geeignet.',
    'מקור אומגה-3 צמחי מאצות. מתאים לטבעונים.',
    'Vegan and sustainable source of DHA.',
    'Vegane und nachhaltige DHA-Quelle.',
    'מקור DHA טבעוני ובר קיימא.',
    false, true, 80, 24.99,
    ARRAY['Vegan-friendly', 'Sustainable source'],
    ARRAY['Usually well tolerated'],
    ARRAY['vegan omega-3', 'brain health', 'pregnancy DHA', 'plant based'],
    0, '1000mg DHA'
),

-- Zink
(
    'Zinc 25mg', 'Zink 25mg', 'אבץ 25 מ"ג',
    'Zinc gluconate', 'Zinkgluconat', 'גלוקונט אבץ',
    25, 'tablet', 'vitamins',
    'Take 1 tablet daily with food.',
    'Nehmen Sie 1 Tablette täglich mit Nahrung ein.',
    'קחו טבליה אחת ביום עם אוכל.',
    'Essential mineral for immune function and wound healing.',
    'Essentielles Mineral für Immunfunktion und Wundheilung.',
    'מינרל חיוני לתפקוד חיסוני וריפוי פצעים.',
    'Take with food. Do not take with iron at same time.',
    'Mit Nahrung einnehmen. Nicht gleichzeitig mit Eisen einnehmen.',
    'קחו עם אוכל. אל תקחו עם ברזל באותו זמן.',
    false, true, 150, 8.99,
    ARRAY['May interfere with copper absorption at high doses', 'Take 2 hours from iron'],
    ARRAY['Nausea if taken without food', 'Metallic taste'],
    ARRAY['immune support', 'cold prevention', 'wound healing', 'skin health', 'zinc deficiency'],
    12, '40mg'
),

-- Zink Lutschtabletten
(
    'Zinc Lozenges 5mg', 'Zink Lutschtabletten 5mg', 'לכסניות אבץ 5 מ"ג',
    'Zinc gluconate', 'Zinkgluconat', 'גלוקונט אבץ',
    5, 'tablet', 'vitamins',
    'Dissolve 1 lozenge in mouth every 2-3 hours during cold symptoms.',
    'Alle 2-3 Stunden 1 Tablette im Mund auflösen bei Erkältungssymptomen.',
    'המיסו לכסנית אחת בפה כל 2-3 שעות במהלך תסמיני הצטננות.',
    'Zinc for local throat and immune support during colds.',
    'Zink zur lokalen Unterstützung von Hals und Immunsystem bei Erkältungen.',
    'אבץ לתמיכה מקומית בגרון ובחיסון במהלך הצטננות.',
    'Most effective if started within 24 hours of cold symptoms.',
    'Am wirksamsten, wenn innerhalb von 24 Stunden nach Erkältungssymptomen begonnen.',
    'היעיל ביותר אם מתחילים תוך 24 שעות מתסמיני הצטננות.',
    false, true, 100, 7.99,
    ARRAY['Maximum 5 days use', 'May affect copper levels'],
    ARRAY['Nausea', 'Bad taste'],
    ARRAY['cold', 'sore throat', 'immune boost', 'cold duration'],
    6, '100mg per day for 5 days max'
),

-- Selen
(
    'Selenium 200mcg', 'Selen 200µg', 'סלניום 200 מק"ג',
    'Selenium (from L-selenomethionine)', 'Selen (aus L-Selenomethionin)', 'סלניום (מ-L-סלנומתיונין)',
    0.2, 'tablet', 'vitamins',
    'Take 1 tablet daily with food.',
    'Nehmen Sie 1 Tablette täglich mit Nahrung ein.',
    'קחו טבליה אחת ביום עם אוכל.',
    'Trace mineral supporting thyroid and immune function.',
    'Spurenelement zur Unterstützung von Schilddrüse und Immunfunktion.',
    'מינרל עקבות התומך בתפקוד בלוטת התריס והחיסון.',
    'Organic form better absorbed.',
    'Organische Form besser aufgenommen.',
    'הצורה האורגנית נספגת טוב יותר.',
    false, true, 100, 10.99,
    ARRAY['Do not exceed 400mcg daily', 'Toxic in high doses'],
    ARRAY['Generally well tolerated'],
    ARRAY['thyroid support', 'immune support', 'antioxidant', 'selenium deficiency'],
    18, '200mcg'
),

-- Biotin
(
    'Biotin 5000mcg', 'Biotin 5000µg', 'ביוטין 5000 מק"ג',
    'Biotin (Vitamin B7)', 'Biotin (Vitamin B7)', 'ביוטין (ויטמין B7)',
    5, 'tablet', 'vitamins',
    'Take 1 tablet daily.',
    'Nehmen Sie 1 Tablette täglich ein.',
    'קחו טבליה אחת ביום.',
    'B vitamin for hair, skin, and nail health.',
    'B-Vitamin für Haar-, Haut- und Nagelgesundheit.',
    'ויטמין B לבריאות השיער, העור והציפורניים.',
    'May take 3-6 months to see results for hair and nails.',
    'Es kann 3-6 Monate dauern, bis Ergebnisse für Haare und Nägel sichtbar werden.',
    'עשוי לקחת 3-6 חודשים לראות תוצאות לשיער ולציפורניים.',
    false, true, 120, 12.99,
    ARRAY['May interfere with lab tests - inform healthcare provider', 'Results take months'],
    ARRAY['Generally very well tolerated'],
    ARRAY['hair growth', 'nail health', 'skin health', 'hair loss', 'brittle nails'],
    18, '5000mcg'
),

-- Kollagen
(
    'Collagen Peptides Powder', 'Kollagen-Peptide Pulver', 'אבקת פפטידי קולגן',
    'Hydrolyzed collagen peptides', 'Hydrolysierte Kollagen-Peptide', 'פפטידי קולגן מהודרלזים',
    NULL, 'powder', 'vitamins',
    'Mix 1 scoop (10g) in water, coffee, or smoothie daily.',
    'Mischen Sie 1 Messlöffel (10g) täglich in Wasser, Kaffee oder Smoothie.',
    'ערבבו כף אחת (10 גרם) במים, קפה או שייק יומי.',
    'Collagen for skin elasticity, joint, and bone support.',
    'Kollagen für Hautelastizität, Gelenk- und Knochenunterstützung.',
    'קולגן לגמישות העור, תמיכה במפרקים ובעצמות.',
    'Unflavored and dissolves easily. Take consistently for best results.',
    'Geschmacksneutral und leicht löslich. Für beste Ergebnisse regelmäßig einnehmen.',
    'ללא טעם ונמס בקלות. קחו באופן עקבי לתוצאות הטובות ביותר.',
    false, true, 60, 29.99,
    ARRAY['Results take 8-12 weeks', 'Not suitable for vegetarians (animal source)'],
    ARRAY['Bloating initially', 'Mild digestive upset'],
    ARRAY['skin elasticity', 'joint health', 'anti-aging', 'wrinkles', 'bone health'],
    18, '10-20g'
),

-- Hyaluronsäure
(
    'Hyaluronic Acid 120mg', 'Hyaluronsäure 120mg', 'חומצה היאלורונית 120 מ"ג',
    'Hyaluronic acid', 'Hyaluronsäure', 'חומצה היאלורונית',
    120, 'capsule', 'vitamins',
    'Take 1 capsule daily with water.',
    'Nehmen Sie 1 Kapsel täglich mit Wasser ein.',
    'קחו כמוסה אחת ביום עם מים.',
    'Supports skin hydration and joint lubrication.',
    'Unterstützt Hautfeuchtigkeit und Gelenkschmierung.',
    'תומך בלחות העור ובשימון המפרקים.',
    'Drink plenty of water for best results.',
    'Für beste Ergebnisse viel Wasser trinken.',
    'שתו הרבה מים לתוצאות הטובות ביותר.',
    false, true, 60, 24.99,
    ARRAY['Stay well hydrated', 'Results take time'],
    ARRAY['Generally well tolerated'],
    ARRAY['skin hydration', 'joint health', 'dry skin', 'wrinkles', 'anti-aging'],
    18, '200mg'
),

-- Coenzym Q10
(
    'Coenzyme Q10 100mg', 'Coenzym Q10 100mg', 'קואנזים Q10 100 מ"ג',
    'Ubiquinone (Coenzyme Q10)', 'Ubichinon (Coenzym Q10)', 'יוביקינון (קואנזים Q10)',
    100, 'capsule', 'vitamins',
    'Take 1 capsule daily with a fatty meal.',
    'Nehmen Sie 1 Kapsel täglich mit einer fetthaltigen Mahlzeit ein.',
    'קחו כמוסה אחת ביום עם ארוחה שמנה.',
    'Antioxidant supporting cellular energy and heart health.',
    'Antioxidans zur Unterstützung von Zellenergie und Herzgesundheit.',
    'נוגד חמצון התומך באנרגיה התאית ובבריאות הלב.',
    'Especially important for those on statins.',
    'Besonders wichtig für Personen, die Statine einnehmen.',
    'חשוב במיוחד לנוטלי סטטינים.',
    false, true, 80, 22.99,
    ARRAY['May reduce statin side effects', 'Fat-soluble - take with fatty food'],
    ARRAY['Mild insomnia', 'Digestive upset'],
    ARRAY['heart health', 'statin use', 'energy', 'antioxidant', 'muscle pain from statins'],
    18, '300mg'
),

-- Kurkuma
(
    'Turmeric Curcumin 500mg', 'Kurkuma Curcumin 500mg', 'כורכום קורקומין 500 מ"ג',
    'Curcumin extract with piperine', 'Curcumin-Extrakt mit Piperin', 'תמצית קורקומין עם פיפרין',
    500, 'capsule', 'vitamins',
    'Take 1-2 capsules daily with meals.',
    'Nehmen Sie 1-2 Kapseln täglich mit den Mahlzeiten ein.',
    'קחו 1-2 כמוסות ביום עם ארוחות.',
    'Anti-inflammatory supplement for joint and digestive health.',
    'Entzündungshemmende Ergänzung für Gelenk- und Verdauungsgesundheit.',
    'תוסף נוגד דלקת לבריאות המפרקים והעיכול.',
    'Contains piperine for better absorption.',
    'Enthält Piperin für bessere Aufnahme.',
    'מכיל פיפרין לספיגה טובה יותר.',
    false, true, 100, 18.99,
    ARRAY['May interact with blood thinners', 'Avoid before surgery'],
    ARRAY['Digestive upset', 'Yellow stool'],
    ARRAY['joint pain', 'inflammation', 'arthritis', 'antioxidant', 'digestive health'],
    18, '1500mg'
),

-- Glucosamin + Chondroitin
(
    'Glucosamine Chondroitin Complex', 'Glucosamin Chondroitin Komplex', 'קומפלקס גלוקוזאמין כונדרויטין',
    'Glucosamine sulfate, Chondroitin sulfate, MSM', 'Glucosaminsulfat, Chondroitinsulfat, MSM', 'גלוקוזאמין סולפט, כונדרויטין סולפט, MSM',
    NULL, 'tablet', 'vitamins',
    'Take 2 tablets daily with food.',
    'Nehmen Sie 2 Tabletten täglich mit Nahrung ein.',
    'קחו 2 טבליות ביום עם אוכל.',
    'Joint support combination for cartilage health.',
    'Gelenkunterstützungs-Kombination für Knorpelgesundheit.',
    'שילוב תמיכה במפרקים לבריאות הסחוס.',
    'Allow 4-8 weeks for full effect.',
    '4-8 Wochen für volle Wirkung einplanen.',
    'אפשרו 4-8 שבועות להשפעה מלאה.',
    false, true, 80, 26.99,
    ARRAY['May affect blood sugar', 'Shellfish allergy - check source', 'Takes weeks to work'],
    ARRAY['Digestive upset', 'Headache'],
    ARRAY['joint health', 'arthritis', 'cartilage', 'joint pain', 'knee pain', 'osteoarthritis'],
    18, '1500mg glucosamine'
)

ON CONFLICT (name_en) DO NOTHING;
