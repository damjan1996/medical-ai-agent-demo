-- =====================================================
-- MEDICATIONS: Sleep & Mental Health (Schlaf & psychische Gesundheit)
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

-- Melatonin 1mg
(
    'Melatonin 1mg', 'Melatonin 1mg', 'מלטונין 1 מ"ג',
    'Melatonin', 'Melatonin', 'מלטונין',
    1, 'tablet', 'sleep',
    'Take 1 tablet 30-60 minutes before bedtime.',
    'Nehmen Sie 1 Tablette 30-60 Minuten vor dem Schlafengehen ein.',
    'קחו טבליה אחת 30-60 דקות לפני השינה.',
    'Low-dose melatonin for mild sleep difficulties.',
    'Niedrig dosiertes Melatonin für leichte Schlafstörungen.',
    'מלטונין במינון נמוך לקשיי שינה קלים.',
    'Start with low dose. Avoid bright screens before bed.',
    'Mit niedriger Dosis beginnen. Helle Bildschirme vor dem Schlafengehen vermeiden.',
    'התחילו עם מינון נמוך. הימנעו ממסכים בהירים לפני השינה.',
    false, true, 150, 8.99,
    ARRAY['May cause next-day drowsiness', 'Not for long-term use without advice', 'May interact with blood thinners'],
    ARRAY['Drowsiness', 'Headache', 'Dizziness', 'Vivid dreams'],
    ARRAY['mild insomnia', 'jet lag', 'shift work', 'sleep onset', 'circadian rhythm'],
    18, '5mg'
),

-- Melatonin 5mg
(
    'Melatonin 5mg', 'Melatonin 5mg', 'מלטונין 5 מ"ג',
    'Melatonin', 'Melatonin', 'מלטונין',
    5, 'tablet', 'sleep',
    'Take 1 tablet 30-60 minutes before bedtime.',
    'Nehmen Sie 1 Tablette 30-60 Minuten vor dem Schlafengehen ein.',
    'קחו טבליה אחת 30-60 דקות לפני השינה.',
    'Standard dose melatonin for sleep difficulties.',
    'Standarddosis Melatonin für Schlafstörungen.',
    'מלטונין במינון סטנדרטי לקשיי שינה.',
    'Higher dose for those who don''t respond to lower doses.',
    'Höhere Dosis für Personen, die nicht auf niedrigere Dosen ansprechen.',
    'מינון גבוה יותר למי שלא מגיב למינונים נמוכים יותר.',
    false, true, 100, 12.99,
    ARRAY['May cause morning grogginess', 'Avoid alcohol'],
    ARRAY['Drowsiness', 'Headache', 'Nausea'],
    ARRAY['insomnia', 'jet lag', 'delayed sleep phase', 'sleep problems'],
    18, '10mg'
),

-- Melatonin Spray
(
    'Melatonin Spray 1.5mg/spray', 'Melatonin Spray 1,5mg/Sprühstoß', 'תרסיס מלטונין 1.5 מ"ג/התזה',
    'Melatonin', 'Melatonin', 'מלטונין',
    1.5, 'spray', 'sleep',
    'Spray 1-2 times under tongue 30 minutes before bed.',
    'Sprühen Sie 1-2 mal unter die Zunge 30 Minuten vor dem Schlafengehen.',
    'התזו 1-2 פעמים מתחת ללשון 30 דקות לפני השינה.',
    'Fast-acting sublingual melatonin spray.',
    'Schnell wirkendes sublinguales Melatonin-Spray.',
    'תרסיס מלטונין תת-לשוני מהיר פעולה.',
    'Hold under tongue for 30 seconds before swallowing.',
    '30 Sekunden unter der Zunge halten, bevor Sie schlucken.',
    'החזיקו מתחת ללשון 30 שניות לפני הבליעה.',
    false, true, 60, 14.99,
    ARRAY['Faster absorption than tablets', 'Adjust dose as needed'],
    ARRAY['Drowsiness', 'Headache'],
    ARRAY['insomnia', 'trouble falling asleep', 'jet lag', 'fast acting sleep'],
    18, '6mg'
),

-- Baldrian Hopfen Kombination
(
    'Valerian & Hops Combination', 'Baldrian-Hopfen-Kombination', 'שילוב ולריאן וכשות',
    'Valeriana officinalis, Humulus lupulus', 'Valeriana officinalis, Humulus lupulus', 'ולריאנה אופיצינליס, הומולוס לופולוס',
    NULL, 'tablet', 'sleep',
    'Take 2 tablets 30-60 minutes before bedtime.',
    'Nehmen Sie 2 Tabletten 30-60 Minuten vor dem Schlafengehen ein.',
    'קחו 2 טבליות 30-60 דקות לפני השינה.',
    'Traditional herbal combination for restful sleep.',
    'Traditionelle pflanzliche Kombination für erholsamen Schlaf.',
    'שילוב צמחי מסורתי לשינה מרגיעה.',
    'May take 2-4 weeks for full effect. Natural approach.',
    'Kann 2-4 Wochen bis zur vollen Wirkung dauern. Natürlicher Ansatz.',
    'עשוי לקחת 2-4 שבועות להשפעה מלאה. גישה טבעית.',
    false, true, 80, 13.99,
    ARRAY['Allow time for effect', 'May interact with sedatives', 'Avoid alcohol'],
    ARRAY['Morning drowsiness', 'Headache', 'Stomach upset'],
    ARRAY['insomnia', 'restlessness', 'anxiety', 'natural sleep aid', 'difficulty sleeping'],
    18, '4 tablets'
),

-- Passionsblume
(
    'Passionflower Extract 500mg', 'Passionsblume-Extrakt 500mg', 'תמצית פסיפלורה 500 מ"ג',
    'Passiflora incarnata extract', 'Passiflora incarnata Extrakt', 'תמצית פסיפלורה אינקרנטה',
    500, 'capsule', 'sleep',
    'Take 1-2 capsules 30 minutes before bedtime.',
    'Nehmen Sie 1-2 Kapseln 30 Minuten vor dem Schlafengehen ein.',
    'קחו 1-2 כמוסות 30 דקות לפני השינה.',
    'Calming herb for sleep and anxiety support.',
    'Beruhigendes Kraut zur Unterstützung bei Schlaf und Angst.',
    'צמח מרגיע לתמיכה בשינה וחרדה.',
    'Can be used during daytime for anxiety.',
    'Kann tagsüber bei Angst verwendet werden.',
    'ניתן להשתמש במהלך היום לחרדה.',
    false, true, 90, 11.99,
    ARRAY['May interact with sedatives', 'Avoid with MAOIs'],
    ARRAY['Drowsiness', 'Dizziness', 'Confusion (rare)'],
    ARRAY['anxiety', 'sleep', 'restlessness', 'nervousness', 'stress'],
    18, '1000mg'
),

-- Lavendel
(
    'Lavender Oil Capsules 80mg', 'Lavendelöl-Kapseln 80mg', 'כמוסות שמן לבנדר 80 מ"ג',
    'Lavandula angustifolia oil (Silexan)', 'Lavandula angustifolia Öl (Silexan)', 'שמן לבנדולה אנגוסטיפוליה (סילקסן)',
    80, 'capsule', 'sleep',
    'Take 1 capsule daily, preferably in the evening.',
    'Nehmen Sie 1 Kapsel täglich ein, vorzugsweise abends.',
    'קחו כמוסה אחת ביום, רצוי בערב.',
    'Clinically studied lavender oil for anxiety and sleep.',
    'Klinisch untersuchtes Lavendelöl für Angst und Schlaf.',
    'שמן לבנדר שנחקר קלינית לחרדה ושינה.',
    'Pharmaceutical-grade lavender oil. Non-sedating anxiolytic.',
    'Lavendelöl in pharmazeutischer Qualität. Nicht sedierendes Anxiolytikum.',
    'שמן לבנדר בדרגה פרמצבטית. נוגד חרדה ללא הרדמה.',
    false, true, 70, 18.99,
    ARRAY['May cause burping with lavender taste', 'Well-studied for safety'],
    ARRAY['Lavender-scented burps', 'Nausea (rare)'],
    ARRAY['anxiety', 'restlessness', 'mild anxiety disorder', 'sleep quality'],
    18, '160mg'
),

-- L-Tryptophan
(
    'L-Tryptophan 500mg', 'L-Tryptophan 500mg', 'L-טריפטופן 500 מ"ג',
    'L-Tryptophan', 'L-Tryptophan', 'L-טריפטופן',
    500, 'capsule', 'sleep',
    'Take 1-2 capsules before bedtime on empty stomach.',
    'Nehmen Sie 1-2 Kapseln vor dem Schlafengehen auf nüchternen Magen ein.',
    'קחו 1-2 כמוסות לפני השינה על קיבה ריקה.',
    'Amino acid precursor to serotonin and melatonin.',
    'Aminosäure-Vorläufer von Serotonin und Melatonin.',
    'חומצת אמינו מקדימה לסרוטונין ומלטונין.',
    'Take away from protein meals for best absorption.',
    'Getrennt von proteinhaltigen Mahlzeiten für beste Aufnahme.',
    'קחו בנפרד מארוחות עשירות בחלבון לספיגה מיטבית.',
    false, true, 80, 16.99,
    ARRAY['Do not combine with SSRIs', 'Serotonin syndrome risk with certain medications'],
    ARRAY['Drowsiness', 'Nausea', 'Headache'],
    ARRAY['sleep', 'mood', 'serotonin support', 'insomnia', 'depression support'],
    18, '1500mg'
),

-- 5-HTP
(
    '5-HTP 100mg', '5-HTP 100mg', '5-HTP 100 מ"ג',
    '5-Hydroxytryptophan', '5-Hydroxytryptophan', '5-הידרוקסי טריפטופן',
    100, 'capsule', 'sleep',
    'Take 1 capsule before bedtime or as directed.',
    'Nehmen Sie 1 Kapsel vor dem Schlafengehen oder wie angewiesen ein.',
    'קחו כמוסה אחת לפני השינה או לפי הנחיה.',
    'Direct serotonin precursor for mood and sleep support.',
    'Direkter Serotonin-Vorläufer für Stimmung und Schlafunterstützung.',
    'מקדים ישיר לסרוטונין לתמיכה במצב רוח ושינה.',
    'Avoid with SSRIs and MAOIs. Natural source from Griffonia.',
    'Mit SSRIs und MAOIs vermeiden. Natürliche Quelle aus Griffonia.',
    'הימנעו עם SSRIs ו-MAOIs. מקור טבעי מגריפוניה.',
    false, true, 60, 19.99,
    ARRAY['Serious interaction risk with antidepressants', 'Do not combine with SSRIs, SNRIs, MAOIs'],
    ARRAY['Nausea', 'Drowsiness', 'Heartburn'],
    ARRAY['sleep', 'mood', 'depression support', 'anxiety', 'serotonin'],
    18, '300mg'
),

-- Diphenhydramin (schlafförderndes Antihistamin)
(
    'Diphenhydramine 50mg', 'Diphenhydramin 50mg', 'דיפנהידרמין 50 מ"ג',
    'Diphenhydramine hydrochloride', 'Diphenhydraminhydrochlorid', 'דיפנהידרמין הידרוכלוריד',
    50, 'tablet', 'sleep',
    'Take 1 tablet 30 minutes before bedtime.',
    'Nehmen Sie 1 Tablette 30 Minuten vor dem Schlafengehen ein.',
    'קחו טבליה אחת 30 דקות לפני השינה.',
    'First-generation antihistamine used as sleep aid.',
    'Antihistamin der ersten Generation als Schlafmittel.',
    'אנטיהיסטמין מהדור הראשון המשמש כתרופת שינה.',
    'Not for regular use. Tolerance develops quickly.',
    'Nicht zur regelmäßigen Anwendung. Toleranz entwickelt sich schnell.',
    'לא לשימוש קבוע. סבילות מתפתחת מהר.',
    false, true, 50, 6.99,
    ARRAY['Tolerance develops', 'Not for elderly', 'Causes significant drowsiness'],
    ARRAY['Next-day drowsiness', 'Dry mouth', 'Urinary retention', 'Confusion (elderly)'],
    ARRAY['occasional insomnia', 'sleep aid', 'antihistamine sleep'],
    18, '50mg'
),

-- Doxylamin
(
    'Doxylamine 25mg', 'Doxylamin 25mg', 'דוקסילמין 25 מ"ג',
    'Doxylamine succinate', 'Doxylaminsuccinat', 'דוקסילמין סוקצינאט',
    25, 'tablet', 'sleep',
    'Take 1 tablet 30 minutes before bedtime.',
    'Nehmen Sie 1 Tablette 30 Minuten vor dem Schlafengehen ein.',
    'קחו טבליה אחת 30 דקות לפני השינה.',
    'Sedating antihistamine for short-term insomnia.',
    'Sedierendes Antihistamin für kurzfristige Schlaflosigkeit.',
    'אנטיהיסטמין מרדים לנדודי שינה קצרי טווח.',
    'Short-term use only. May cause hangover effect.',
    'Nur zur kurzfristigen Anwendung. Kann Kater-Effekt verursachen.',
    'לשימוש קצר טווח בלבד. עלול לגרום לאפקט הנגאובר.',
    false, true, 60, 7.99,
    ARRAY['Short-term use only', 'Not for elderly', 'Tolerance develops'],
    ARRAY['Drowsiness', 'Dry mouth', 'Dizziness', 'Constipation'],
    ARRAY['short-term insomnia', 'sleep aid', 'occasional sleeplessness'],
    18, '25mg'
),

-- Johanniskraut
(
    'St. John''s Wort 300mg', 'Johanniskraut 300mg', 'סנט ג''ונס וורט 300 מ"ג',
    'Hypericum perforatum extract', 'Hypericum perforatum Extrakt', 'תמצית היפריקום פרפוראטום',
    300, 'tablet', 'mental_health',
    'Take 1 tablet 3 times daily with meals.',
    'Nehmen Sie 1 Tablette 3 mal täglich mit den Mahlzeiten ein.',
    'קחו טבליה אחת 3 פעמים ביום עם ארוחות.',
    'Herbal antidepressant for mild to moderate depression.',
    'Pflanzliches Antidepressivum für leichte bis mittelschwere Depressionen.',
    'נוגד דיכאון צמחי לדיכאון קל עד בינוני.',
    'Takes 4-6 weeks for effect. Many drug interactions!',
    'Dauert 4-6 Wochen bis zur Wirkung. Viele Arzneimittelwechselwirkungen!',
    'לוקח 4-6 שבועות להשפעה. הרבה אינטראקציות עם תרופות!',
    false, true, 90, 14.99,
    ARRAY['Many drug interactions - check with pharmacist!', 'Causes photosensitivity', 'Do not combine with antidepressants'],
    ARRAY['Photosensitivity', 'Stomach upset', 'Anxiety (initial)'],
    ARRAY['mild depression', 'low mood', 'seasonal affective disorder', 'anxiety'],
    18, '900mg'
),

-- GABA
(
    'GABA 500mg', 'GABA 500mg', 'GABA 500 מ"ג',
    'Gamma-Aminobutyric Acid', 'Gamma-Aminobuttersäure', 'גמא-אמינובוטירית אסיד',
    500, 'capsule', 'mental_health',
    'Take 1 capsule 1-2 times daily.',
    'Nehmen Sie 1 Kapsel 1-2 mal täglich ein.',
    'קחו כמוסה אחת 1-2 פעמים ביום.',
    'Calming neurotransmitter supplement.',
    'Beruhigendes Neurotransmitter-Präparat.',
    'תוסף נוירוטרנסמיטר מרגיע.',
    'May cause temporary tingling. Start with lower dose.',
    'Kann vorübergehendes Kribbeln verursachen. Mit niedrigerer Dosis beginnen.',
    'עלול לגרום לנימול זמני. התחילו עם מינון נמוך יותר.',
    false, true, 70, 15.99,
    ARRAY['Limited evidence for oral absorption', 'May cause tingling'],
    ARRAY['Tingling sensation', 'Drowsiness'],
    ARRAY['anxiety', 'stress', 'relaxation', 'calm', 'sleep support'],
    18, '1500mg'
),

-- L-Theanin
(
    'L-Theanine 200mg', 'L-Theanin 200mg', 'L-תיאנין 200 מ"ג',
    'L-Theanine', 'L-Theanin', 'L-תיאנין',
    200, 'capsule', 'mental_health',
    'Take 1-2 capsules as needed for calm focus.',
    'Nehmen Sie 1-2 Kapseln nach Bedarf für ruhige Konzentration.',
    'קחו 1-2 כמוסות לפי הצורך לריכוז רגוע.',
    'Amino acid from tea for calm alertness without drowsiness.',
    'Aminosäure aus Tee für ruhige Wachsamkeit ohne Schläfrigkeit.',
    'חומצת אמינו מתה לערנות רגועה ללא נמנום.',
    'Can be combined with caffeine for focused energy.',
    'Kann mit Koffein für fokussierte Energie kombiniert werden.',
    'ניתן לשלב עם קפאין לאנרגיה ממוקדת.',
    false, true, 100, 16.99,
    ARRAY['Very safe', 'No significant interactions known'],
    ARRAY['Generally very well tolerated'],
    ARRAY['stress', 'focus', 'relaxation', 'anxiety', 'calm energy'],
    12, '400mg'
),

-- Ashwagandha
(
    'Ashwagandha Extract 600mg', 'Ashwagandha-Extrakt 600mg', 'תמצית אשוגנדה 600 מ"ג',
    'Withania somnifera root extract (KSM-66)', 'Withania somnifera Wurzelextrakt (KSM-66)', 'תמצית שורש ויתניה סומניפרה (KSM-66)',
    600, 'capsule', 'mental_health',
    'Take 1 capsule 1-2 times daily with food.',
    'Nehmen Sie 1 Kapsel 1-2 mal täglich mit Nahrung ein.',
    'קחו כמוסה אחת 1-2 פעמים ביום עם אוכל.',
    'Adaptogenic herb for stress and energy balance.',
    'Adaptogenes Kraut für Stress- und Energiegleichgewicht.',
    'צמח אדפטוגני לאיזון לחץ ואנרגיה.',
    'Full benefits may take 4-8 weeks.',
    'Volle Wirkung kann 4-8 Wochen dauern.',
    'הטבות מלאות עשויות לקחת 4-8 שבועות.',
    false, true, 80, 21.99,
    ARRAY['Avoid in thyroid conditions', 'Avoid during pregnancy', 'May affect thyroid hormones'],
    ARRAY['Stomach upset', 'Drowsiness', 'Thyroid changes'],
    ARRAY['stress', 'cortisol', 'energy', 'anxiety', 'adaptogen', 'fatigue'],
    18, '1200mg'
),

-- Rhodiola
(
    'Rhodiola Rosea Extract 500mg', 'Rhodiola-Rosea-Extrakt 500mg', 'תמצית רודיולה רוזאה 500 מ"ג',
    'Rhodiola rosea root extract', 'Rhodiola rosea Wurzelextrakt', 'תמצית שורש רודיולה רוזאה',
    500, 'capsule', 'mental_health',
    'Take 1 capsule in the morning before breakfast.',
    'Nehmen Sie 1 Kapsel morgens vor dem Frühstück ein.',
    'קחו כמוסה אחת בבוקר לפני ארוחת הבוקר.',
    'Adaptogenic herb for mental and physical stamina.',
    'Adaptogenes Kraut für geistige und körperliche Ausdauer.',
    'צמח אדפטוגני לסיבולת נפשית וגופנית.',
    'Take in morning - may be too stimulating at night.',
    'Morgens einnehmen - kann abends zu stimulierend sein.',
    'קחו בבוקר - עלול להיות מעורר מדי בלילה.',
    false, true, 70, 19.99,
    ARRAY['May be stimulating - take in morning', 'Avoid with bipolar disorder'],
    ARRAY['Insomnia if taken late', 'Dizziness', 'Dry mouth'],
    ARRAY['fatigue', 'stress', 'mental performance', 'physical endurance', 'adaptogen'],
    18, '600mg'
),

-- Zopiclon (rezeptpflichtig)
(
    'Zopiclone 7.5mg', 'Zopiclon 7,5mg', 'זופיקלון 7.5 מ"ג',
    'Zopiclone', 'Zopiclon', 'זופיקלון',
    7.5, 'tablet', 'sleep',
    'Take 1 tablet immediately before bed. Maximum 4 weeks use.',
    'Nehmen Sie 1 Tablette unmittelbar vor dem Schlafengehen ein. Maximal 4 Wochen.',
    'קחו טבליה אחת מיד לפני השינה. מקסימום 4 שבועות שימוש.',
    'Prescription sleeping pill for short-term insomnia.',
    'Verschreibungspflichtiges Schlafmittel für kurzfristige Schlaflosigkeit.',
    'כדור שינה במרשם לנדודי שינה קצרי טווח.',
    'Do not drive. Causes dependence. Short-term only.',
    'Nicht Auto fahren. Verursacht Abhängigkeit. Nur kurzfristig.',
    'אין לנהוג. גורם לתלות. לטווח קצר בלבד.',
    true, true, 30, 18.99,
    ARRAY['Prescription required', 'Causes dependence', 'Short-term use only', 'Do not drive'],
    ARRAY['Metallic taste', 'Drowsiness', 'Memory problems', 'Dependence'],
    ARRAY['insomnia', 'severe sleep disorder', 'prescription sleep aid'],
    18, '7.5mg'
),

-- Zolpidem (rezeptpflichtig)
(
    'Zolpidem 10mg', 'Zolpidem 10mg', 'זולפידם 10 מ"ג',
    'Zolpidem tartrate', 'Zolpidemtartrat', 'זולפידם טרטראט',
    10, 'tablet', 'sleep',
    'Take 1 tablet immediately before bed. Ensure 7-8 hours sleep time.',
    'Nehmen Sie 1 Tablette unmittelbar vor dem Schlafengehen ein. 7-8 Stunden Schlafzeit sicherstellen.',
    'קחו טבליה אחת מיד לפני השינה. וודאו זמן שינה של 7-8 שעות.',
    'Short-acting prescription sleeping pill.',
    'Kurz wirkendes verschreibungspflichtiges Schlafmittel.',
    'כדור שינה קצר פעולה במרשם.',
    'May cause complex sleep behaviors. Short-term use only.',
    'Kann komplexe Schlafverhaltensweisen verursachen. Nur kurzfristig.',
    'עלול לגרום להתנהגויות שינה מורכבות. לטווח קצר בלבד.',
    true, true, 25, 21.99,
    ARRAY['Prescription required', 'Risk of complex behaviors', 'Dependence potential', 'Short-term only'],
    ARRAY['Drowsiness', 'Dizziness', 'Amnesia', 'Sleepwalking risk'],
    ARRAY['insomnia', 'severe insomnia', 'prescription sleep aid'],
    18, '10mg'
)

ON CONFLICT (name_en) DO NOTHING;
