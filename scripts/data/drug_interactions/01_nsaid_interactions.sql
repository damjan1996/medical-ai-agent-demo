-- =====================================================
-- DRUG INTERACTIONS: NSAIDs and Pain Medications
-- =====================================================

-- Create helper function for inserting drug interactions
CREATE OR REPLACE FUNCTION insert_drug_interaction(
    p_med1_name TEXT,
    p_med2_name TEXT,
    p_severity TEXT,
    p_description_en TEXT,
    p_description_de TEXT,
    p_description_he TEXT,
    p_recommendation_en TEXT,
    p_recommendation_de TEXT,
    p_recommendation_he TEXT
) RETURNS VOID AS $$
DECLARE
    v_med1_id TEXT;
    v_med2_id TEXT;
BEGIN
    SELECT id INTO v_med1_id FROM public.medications WHERE name_en = p_med1_name LIMIT 1;
    SELECT id INTO v_med2_id FROM public.medications WHERE name_en = p_med2_name LIMIT 1;

    IF v_med1_id IS NOT NULL AND v_med2_id IS NOT NULL THEN
        INSERT INTO public.drug_interactions (
            medication_1_id, medication_2_id, severity,
            description_en, description_de, description_he,
            recommendation_en, recommendation_de, recommendation_he
        ) VALUES (
            v_med1_id, v_med2_id, p_severity::"InteractionSeverity",
            p_description_en, p_description_de, p_description_he,
            p_recommendation_en, p_recommendation_de, p_recommendation_he
        ) ON CONFLICT (medication_1_id, medication_2_id) DO NOTHING;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- NSAID + NSAID INTERACTIONS (Severe - avoid combination)
-- =====================================================

SELECT insert_drug_interaction(
    'Ibuprofen 400mg', 'Aspirin 500mg', 'moderate',
    'Ibuprofen can reduce the cardioprotective effects of aspirin and increases the risk of gastrointestinal bleeding when used together.',
    'Ibuprofen kann die kardioprotektive Wirkung von Aspirin reduzieren und erhöht bei gemeinsamer Anwendung das Risiko von Magen-Darm-Blutungen.',
    'איבופרופן יכול להפחית את ההשפעות הקרדיו-פרוטקטיביות של אספירין ומגביר את הסיכון לדימום במערכת העיכול בשימוש משולב.',
    'If low-dose aspirin is needed for heart protection, take aspirin first, then wait at least 30 minutes before taking ibuprofen. Consider alternative pain relief like paracetamol.',
    'Wenn niedrig dosiertes Aspirin zum Herzschutz benötigt wird, nehmen Sie zuerst Aspirin und warten Sie mindestens 30 Minuten, bevor Sie Ibuprofen einnehmen. Erwägen Sie alternative Schmerzlinderung wie Paracetamol.',
    'אם יש צורך באספירין במינון נמוך להגנה על הלב, קחו אספירין קודם, ואז המתינו לפחות 30 דקות לפני נטילת איבופרופן. שקלו הקלת כאב חלופית כמו פרצטמול.'
);

SELECT insert_drug_interaction(
    'Ibuprofen 400mg', 'Naproxen 250mg', 'severe',
    'Taking two NSAIDs together significantly increases the risk of serious gastrointestinal bleeding, ulcers, and kidney damage.',
    'Die Einnahme von zwei NSAIDs zusammen erhöht das Risiko schwerer Magen-Darm-Blutungen, Geschwüre und Nierenschäden erheblich.',
    'נטילת שני NSAIDs יחד מגבירה משמעותית את הסיכון לדימום חמור במערכת העיכול, כיבים ונזק לכליות.',
    'Never take two different NSAIDs at the same time. Choose one NSAID and stick with it. If more pain relief is needed, add paracetamol.',
    'Nehmen Sie niemals zwei verschiedene NSAIDs gleichzeitig ein. Wählen Sie ein NSAID und bleiben Sie dabei. Wenn mehr Schmerzlinderung benötigt wird, fügen Sie Paracetamol hinzu.',
    'לעולם אל תקחו שני NSAIDs שונים באותו זמן. בחרו NSAID אחד והישארו איתו. אם יש צורך בהקלת כאב נוספת, הוסיפו פרצטמול.'
);

SELECT insert_drug_interaction(
    'Ibuprofen 400mg', 'Diclofenac 50mg', 'severe',
    'Combining ibuprofen with diclofenac dramatically increases gastrointestinal and cardiovascular risks.',
    'Die Kombination von Ibuprofen mit Diclofenac erhöht die gastrointestinalen und kardiovaskulären Risiken dramatisch.',
    'שילוב איבופרופן עם דיקלופנק מגביר באופן דרמטי סיכונים במערכת העיכול ובלב וכלי דם.',
    'This combination is contraindicated. Use only one NSAID. If one is not effective, consult a healthcare provider.',
    'Diese Kombination ist kontraindiziert. Verwenden Sie nur ein NSAID. Wenn eines nicht wirksam ist, konsultieren Sie einen Gesundheitsdienstleister.',
    'שילוב זה אסור. השתמשו רק ב-NSAID אחד. אם אחד לא יעיל, התייעצו עם ספק שירותי בריאות.'
);

SELECT insert_drug_interaction(
    'Aspirin 500mg', 'Naproxen 250mg', 'severe',
    'Both are NSAIDs. Combined use significantly increases bleeding risk, especially in the stomach.',
    'Beide sind NSAIDs. Die kombinierte Anwendung erhöht das Blutungsrisiko erheblich, besonders im Magen.',
    'שניהם NSAIDs. שימוש משולב מגביר משמעותית את סיכון הדימום, במיוחד בקיבה.',
    'Do not combine. If taking aspirin for heart protection, use paracetamol for pain relief instead of naproxen.',
    'Nicht kombinieren. Wenn Sie Aspirin zum Herzschutz nehmen, verwenden Sie Paracetamol zur Schmerzlinderung anstelle von Naproxen.',
    'אל תשלבו. אם לוקחים אספירין להגנה על הלב, השתמשו בפרצטמול להקלת כאב במקום נפרוקסן.'
);

-- =====================================================
-- NSAID + Paracetamol (Generally Safe)
-- =====================================================

SELECT insert_drug_interaction(
    'Ibuprofen 400mg', 'Paracetamol 500mg', 'mild',
    'This combination is generally safe and can provide better pain relief than either alone.',
    'Diese Kombination ist im Allgemeinen sicher und kann bessere Schmerzlinderung bieten als jedes Mittel allein.',
    'שילוב זה בטוח בדרך כלל ויכול לספק הקלת כאב טובה יותר מכל אחד לבדו.',
    'Can be taken together or alternated. Respect the maximum daily dose of each medication. Example: Ibuprofen at 12:00, then Paracetamol at 15:00.',
    'Kann zusammen eingenommen oder abgewechselt werden. Beachten Sie die maximale Tagesdosis jedes Medikaments. Beispiel: Ibuprofen um 12:00 Uhr, dann Paracetamol um 15:00 Uhr.',
    'ניתן לקחת יחד או לסירוגין. שמרו על המינון היומי המקסימלי של כל תרופה. דוגמה: איבופרופן ב-12:00, ואז פרצטמול ב-15:00.'
);

SELECT insert_drug_interaction(
    'Aspirin 500mg', 'Paracetamol 500mg', 'mild',
    'These can be used together but offer limited additional benefit.',
    'Diese können zusammen verwendet werden, bieten aber begrenzten zusätzlichen Nutzen.',
    'ניתן להשתמש בהם יחד אך הם מציעים תועלת נוספת מוגבלת.',
    'Generally prefer one or the other. If combining, do not exceed recommended doses of either.',
    'Im Allgemeinen eines der beiden bevorzugen. Bei Kombination die empfohlene Dosis keines der beiden überschreiten.',
    'בדרך כלל עדיף אחד או השני. בשילוב, אל תחרגו מהמינונים המומלצים של אף אחד.'
);

-- =====================================================
-- NSAID + Blood Thinners (Severe)
-- =====================================================

SELECT insert_drug_interaction(
    'Ibuprofen 400mg', 'Aspirin 500mg', 'moderate',
    'Aspirin has blood-thinning effects. Ibuprofen also affects blood clotting. Together they increase bleeding risk.',
    'Aspirin hat blutverdünnende Wirkung. Ibuprofen beeinflusst auch die Blutgerinnung. Zusammen erhöhen sie das Blutungsrisiko.',
    'לאספירין יש השפעות מדללות דם. גם איבופרופן משפיע על קרישת הדם. יחד הם מגבירים את סיכון הדימום.',
    'If you must use both, take aspirin 30 minutes before ibuprofen. Watch for signs of bleeding. Consider paracetamol as alternative.',
    'Wenn Sie beide verwenden müssen, nehmen Sie Aspirin 30 Minuten vor Ibuprofen. Achten Sie auf Anzeichen von Blutungen. Erwägen Sie Paracetamol als Alternative.',
    'אם חייבים להשתמש בשניהם, קחו אספירין 30 דקות לפני איבופרופן. עקבו אחר סימני דימום. שקלו פרצטמול כחלופה.'
);

-- =====================================================
-- NSAID + Stomach Protection (Beneficial)
-- =====================================================

SELECT insert_drug_interaction(
    'Ibuprofen 400mg', 'Omeprazole 20mg', 'mild',
    'Omeprazole protects the stomach from NSAID-induced damage. This is a beneficial combination for regular NSAID users.',
    'Omeprazol schützt den Magen vor NSAID-bedingten Schäden. Dies ist eine vorteilhafte Kombination für regelmäßige NSAID-Anwender.',
    'אומפרזול מגן על הקיבה מנזק הנגרם על ידי NSAID. זהו שילוב מועיל למשתמשים קבועים ב-NSAID.',
    'Take omeprazole 30-60 minutes before ibuprofen, preferably before breakfast. This is recommended for anyone taking NSAIDs regularly.',
    'Nehmen Sie Omeprazol 30-60 Minuten vor Ibuprofen, vorzugsweise vor dem Frühstück. Dies wird jedem empfohlen, der regelmäßig NSAIDs einnimmt.',
    'קחו אומפרזול 30-60 דקות לפני איבופרופן, רצוי לפני ארוחת הבוקר. זה מומלץ לכל מי שנוטל NSAIDs באופן קבוע.'
);

SELECT insert_drug_interaction(
    'Naproxen 250mg', 'Omeprazole 20mg', 'mild',
    'PPI protection is especially important with naproxen due to its longer action and higher GI risk.',
    'PPI-Schutz ist besonders wichtig bei Naproxen aufgrund seiner längeren Wirkung und des höheren GI-Risikos.',
    'הגנת PPI חשובה במיוחד עם נפרוקסן בשל פעולתו הארוכה יותר וסיכון GI גבוה יותר.',
    'Always take a PPI with regular naproxen use. This combination reduces ulcer risk by up to 80%.',
    'Nehmen Sie bei regelmäßiger Naproxen-Anwendung immer einen PPI ein. Diese Kombination reduziert das Ulkusrisiko um bis zu 80%.',
    'תמיד קחו PPI עם שימוש קבוע בנפרוקסן. שילוב זה מפחית את סיכון הכיב עד 80%.'
);

SELECT insert_drug_interaction(
    'Aspirin 500mg', 'Pantoprazole 20mg', 'mild',
    'Pantoprazole provides stomach protection when aspirin is used long-term.',
    'Pantoprazol bietet Magenschutz bei langfristiger Aspirin-Anwendung.',
    'פנטופרזול מספק הגנה לקיבה כאשר אספירין משמש לטווח ארוך.',
    'Recommended for anyone on long-term aspirin therapy, especially elderly patients.',
    'Empfohlen für jeden, der eine Langzeit-Aspirin-Therapie erhält, besonders ältere Patienten.',
    'מומלץ לכל מי שעובר טיפול אספירין ארוך טווח, במיוחד מטופלים קשישים.'
);

-- =====================================================
-- Opioid Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Tramadol 50mg', 'Paracetamol 500mg', 'mild',
    'This combination is often used therapeutically and is generally safe.',
    'Diese Kombination wird oft therapeutisch eingesetzt und ist im Allgemeinen sicher.',
    'שילוב זה משמש לעתים קרובות לטיפול ובטוח בדרך כלל.',
    'Combination provides enhanced pain relief. Monitor total paracetamol intake. Available as fixed-dose combination products.',
    'Die Kombination bietet verbesserte Schmerzlinderung. Überwachen Sie die Gesamtparacetamol-Aufnahme. Als Festdosis-Kombinationsprodukte erhältlich.',
    'השילוב מספק הקלת כאב משופרת. עקבו אחר צריכת הפרצטמול הכוללת. זמין כמוצרי שילוב במינון קבוע.'
);

SELECT insert_drug_interaction(
    'Tramadol 50mg', 'Ibuprofen 400mg', 'mild',
    'Can be combined for more comprehensive pain relief.',
    'Kann für umfassendere Schmerzlinderung kombiniert werden.',
    'ניתן לשלב להקלת כאב מקיפה יותר.',
    'This combination targets pain through different mechanisms. Use as prescribed.',
    'Diese Kombination zielt durch verschiedene Mechanismen auf Schmerzen ab. Wie verschrieben anwenden.',
    'שילוב זה מכוון לכאב דרך מנגנונים שונים. השתמשו לפי המרשם.'
);

SELECT insert_drug_interaction(
    'Paracetamol/Codeine 500/30mg', 'Tramadol 50mg', 'severe',
    'Both contain opioids. Combined use risks respiratory depression and overdose.',
    'Beide enthalten Opioide. Die kombinierte Anwendung birgt Risiken für Atemdepression und Überdosierung.',
    'שניהם מכילים אופיואידים. שימוש משולב מסכן בדיכוי נשימתי ומינון יתר.',
    'Never combine opioid medications without explicit medical supervision. Severe overdose can be life-threatening.',
    'Kombinieren Sie niemals Opioid-Medikamente ohne ausdrückliche ärztliche Überwachung. Eine schwere Überdosierung kann lebensbedrohlich sein.',
    'לעולם אל תשלבו תרופות אופיואידיות ללא פיקוח רפואי מפורש. מינון יתר חמור יכול להיות מסכן חיים.'
);

-- =====================================================
-- Muscle Relaxant Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Methocarbamol 750mg', 'Diphenhydramine 50mg', 'moderate',
    'Both cause sedation. Combined use can cause excessive drowsiness and impairment.',
    'Beide verursachen Sedierung. Die kombinierte Anwendung kann übermäßige Schläfrigkeit und Beeinträchtigung verursachen.',
    'שניהם גורמים להרגעה. שימוש משולב יכול לגרום לנמנום מוגזם ופגיעה.',
    'Avoid combining if possible. If both needed, do not drive or operate machinery. Be especially cautious in elderly.',
    'Nach Möglichkeit Kombination vermeiden. Wenn beides benötigt wird, nicht Auto fahren oder Maschinen bedienen. Besondere Vorsicht bei älteren Menschen.',
    'הימנעו משילוב אם אפשר. אם שניהם נדרשים, אל תנהגו או תפעילו מכונות. היזהרו במיוחד בקשישים.'
);

SELECT insert_drug_interaction(
    'Methocarbamol 750mg', 'Melatonin 3mg', 'moderate',
    'Both have sedative effects. Can enhance drowsiness.',
    'Beide haben sedierende Wirkung. Kann Schläfrigkeit verstärken.',
    'לשניהם יש השפעות מרדימות. יכול להגביר נמנום.',
    'If using together, take only at bedtime. Avoid daytime use of this combination.',
    'Bei gemeinsamer Anwendung nur zur Schlafenszeit einnehmen. Vermeiden Sie die Anwendung dieser Kombination tagsüber.',
    'אם משתמשים יחד, קחו רק לפני השינה. הימנעו משימוש יומי בשילוב זה.'
);
