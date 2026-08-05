-- =====================================================
-- DRUG INTERACTIONS: Digestive Medications
-- =====================================================

-- =====================================================
-- Antacid Absorption Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Maalox Suspension', 'Iron Supplement 100mg', 'moderate',
    'Antacids significantly reduce iron absorption.',
    'Antazida reduzieren die Eisenaufnahme erheblich.',
    'נוגדי חומצה מפחיתים משמעותית את ספיגת הברזל.',
    'Take iron 2 hours before or 4 hours after antacids.',
    'Eisen 2 Stunden vor oder 4 Stunden nach Antazida einnehmen.',
    'קחו ברזל שעתיים לפני או 4 שעות אחרי נוגדי חומצה.'
);

SELECT insert_drug_interaction(
    'Rennie Antacid', 'Calcium + Vitamin D3 600mg/400IU', 'mild',
    'Rennie contains calcium. Combined with calcium supplements may exceed daily needs.',
    'Rennie enthält Calcium. Kombiniert mit Calciumpräparaten kann der Tagesbedarf überschritten werden.',
    'רני מכיל סידן. בשילוב עם תוספי סידן עלול לחרוג מהצרכים היומיים.',
    'Count Rennie tablets toward daily calcium intake (200mg per tablet).',
    'Rennie-Tabletten zur täglichen Calciumaufnahme zählen (200mg pro Tablette).',
    'ספרו טבליות רני לצריכת הסידן היומית (200mg לטבליה).'
);

SELECT insert_drug_interaction(
    'Maalox Suspension', 'Fexofenadine 180mg', 'moderate',
    'Aluminum and magnesium in Maalox reduce fexofenadine absorption.',
    'Aluminium und Magnesium in Maalox reduzieren die Fexofenadin-Absorption.',
    'אלומיניום ומגנזיום במאלוקס מפחיתים את ספיגת הפקסופנדין.',
    'Take fexofenadine 2 hours before or 4 hours after Maalox.',
    'Fexofenadin 2 Stunden vor oder 4 Stunden nach Maalox einnehmen.',
    'קחו פקסופנדין שעתיים לפני או 4 שעות אחרי מאלוקס.'
);

-- =====================================================
-- Laxative Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Bisacodyl 5mg', 'Lactulose 10ml', 'moderate',
    'Using two laxatives together can cause severe diarrhea and electrolyte imbalance.',
    'Die Verwendung von zwei Abführmitteln zusammen kann schweren Durchfall und Elektrolytstörungen verursachen.',
    'שימוש בשני משלשלים יחד יכול לגרום לשלשול חמור וחוסר איזון אלקטרוליטים.',
    'Use one laxative at a time. If ineffective, try a different type rather than combining.',
    'Jeweils nur ein Abführmittel verwenden. Bei Unwirksamkeit einen anderen Typ versuchen, anstatt zu kombinieren.',
    'השתמשו במשלשל אחד בכל פעם. אם לא יעיל, נסו סוג אחר במקום לשלב.'
);

SELECT insert_drug_interaction(
    'Macrogol 3350 Sachet', 'Bisacodyl 5mg', 'moderate',
    'Both are laxatives. Combination increases dehydration and cramping risk.',
    'Beide sind Abführmittel. Kombination erhöht das Risiko für Dehydrierung und Krämpfe.',
    'שניהם משלשלים. שילוב מגביר סיכון להתייבשות והתכווצויות.',
    'Macrogol is gentler. Try it alone for 2-3 days before adding stimulant laxative.',
    'Macrogol ist sanfter. 2-3 Tage allein versuchen, bevor stimulierendes Abführmittel hinzugefügt wird.',
    'מקרוגול עדין יותר. נסו אותו לבד למשך 2-3 ימים לפני הוספת משלשל ממריץ.'
);

SELECT insert_drug_interaction(
    'Psyllium Husk 3.5g', 'Iron Supplement 100mg', 'moderate',
    'Fiber supplements can reduce iron absorption.',
    'Ballaststoffpräparate können die Eisenaufnahme reduzieren.',
    'תוספי סיבים יכולים להפחית ספיגת ברזל.',
    'Take iron supplement at least 2 hours apart from fiber.',
    'Eisenpräparat mindestens 2 Stunden getrennt von Ballaststoffen einnehmen.',
    'קחו תוסף ברזל לפחות שעתיים בנפרד מסיבים.'
);

SELECT insert_drug_interaction(
    'Psyllium Husk 3.5g', 'Paracetamol 500mg', 'mild',
    'Fiber may slightly delay medication absorption but does not reduce it significantly.',
    'Ballaststoffe können die Medikamentenaufnahme leicht verzögern, aber nicht signifikant reduzieren.',
    'סיבים עשויים לעכב מעט את ספיגת התרופה אך לא להפחית אותה באופן משמעותי.',
    'Can take together. Paracetamol may work slightly slower but still effective.',
    'Können zusammen eingenommen werden. Paracetamol kann etwas langsamer wirken, ist aber dennoch wirksam.',
    'ניתן לקחת יחד. פרצטמול עשוי לעבוד קצת יותר לאט אבל עדיין יעיל.'
);

-- =====================================================
-- Anti-Diarrheal Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Loperamide 2mg', 'Activated Charcoal 250mg', 'moderate',
    'Charcoal may absorb loperamide and reduce its effectiveness.',
    'Kohle kann Loperamid absorbieren und seine Wirksamkeit reduzieren.',
    'פחם עשוי לספוג לופרמיד ולהפחית את יעילותו.',
    'Take loperamide 2 hours before or after activated charcoal.',
    'Loperamid 2 Stunden vor oder nach Aktivkohle einnehmen.',
    'קחו לופרמיד שעתיים לפני או אחרי פחם פעיל.'
);

SELECT insert_drug_interaction(
    'Loperamide 2mg', 'Probiotics', 'mild',
    'No negative interaction. Probiotics may help restore gut flora after diarrhea.',
    'Keine negative Wechselwirkung. Probiotika können helfen, die Darmflora nach Durchfall wiederherzustellen.',
    'אין אינטראקציה שלילית. פרוביוטיקה עשויה לעזור לשקם את פלורת המעי אחרי שלשול.',
    'Good combination for recovery. Take probiotics after acute diarrhea phase.',
    'Gute Kombination zur Erholung. Probiotika nach der akuten Durchfallphase einnehmen.',
    'שילוב טוב להתאוששות. קחו פרוביוטיקה אחרי שלב השלשול החריף.'
);

-- =====================================================
-- Anti-Nausea Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Dimenhydrinate 50mg', 'Diphenhydramine 50mg', 'severe',
    'Dimenhydrinate is a combination that includes diphenhydramine. Do not combine.',
    'Dimenhydrinat ist eine Kombination, die Diphenhydramin enthält. Nicht kombinieren.',
    'דימנהידרינט הוא שילוב הכולל דיפנהידרמין. אל תשלבו.',
    'Never take together. Both cause sedation and anticholinergic effects.',
    'Niemals zusammen einnehmen. Beide verursachen Sedierung und anticholinerge Wirkungen.',
    'לעולם אל תקחו יחד. שניהם גורמים להרגעה והשפעות אנטיכולינרגיות.'
);

SELECT insert_drug_interaction(
    'Dimenhydrinate 50mg', 'Melatonin 3mg', 'moderate',
    'Both cause drowsiness. Combined use leads to excessive sedation.',
    'Beide verursachen Schläfrigkeit. Kombinierte Anwendung führt zu übermäßiger Sedierung.',
    'שניהם גורמים לנמנום. שימוש משולב מוביל להרגעה מוגזמת.',
    'If using dimenhydrinate for travel sickness, skip melatonin that night.',
    'Bei Verwendung von Dimenhydrinat gegen Reisekrankheit Melatonin an diesem Abend auslassen.',
    'אם משתמשים בדימנהידרינט למחלת תנועה, דלגו על מלטונין באותו לילה.'
);

SELECT insert_drug_interaction(
    'Ondansetron 4mg', 'Tramadol 50mg', 'moderate',
    'Both can prolong QT interval on ECG. Use with caution.',
    'Beide können das QT-Intervall im EKG verlängern. Mit Vorsicht anwenden.',
    'שניהם יכולים להאריך מרווח QT ב-ECG. השתמשו בזהירות.',
    'This combination requires monitoring. Inform healthcare provider if using both.',
    'Diese Kombination erfordert Überwachung. Gesundheitsdienstleister informieren, wenn beides verwendet wird.',
    'שילוב זה דורש מעקב. יידעו ספק שירותי בריאות אם משתמשים בשניהם.'
);

SELECT insert_drug_interaction(
    'Metoclopramide 10mg', 'Diphenhydramine 50mg', 'moderate',
    'Both can cause movement disorders. Combined use increases risk.',
    'Beide können Bewegungsstörungen verursachen. Kombinierte Anwendung erhöht das Risiko.',
    'שניהם יכולים לגרום להפרעות תנועה. שימוש משולב מגביר את הסיכון.',
    'Avoid combination if possible. If needed, use lowest doses for shortest time.',
    'Kombination nach Möglichkeit vermeiden. Bei Bedarf niedrigste Dosen für kürzeste Zeit verwenden.',
    'הימנעו משילוב אם אפשר. אם צריך, השתמשו במינונים הנמוכים ביותר לזמן הקצר ביותר.'
);

-- =====================================================
-- Anti-Gas and Bloating
-- =====================================================

SELECT insert_drug_interaction(
    'Simethicone 80mg', 'Omeprazole 20mg', 'mild',
    'No interaction. Often used together for comprehensive digestive relief.',
    'Keine Wechselwirkung. Oft zusammen für umfassende Verdauungslinderung verwendet.',
    'אין אינטראקציה. לעתים קרובות משמשים יחד להקלה עיכולית מקיפה.',
    'Safe combination. Simethicone helps with bloating while PPI reduces acid.',
    'Sichere Kombination. Simethicon hilft bei Blähungen, während PPI Säure reduziert.',
    'שילוב בטוח. סימתיקון עוזר עם נפיחות בעוד PPI מפחית חומצה.'
);

SELECT insert_drug_interaction(
    'Simethicone 80mg', 'Maalox Suspension', 'mild',
    'Some antacids contain simethicone. Check labels to avoid doubling up.',
    'Einige Antazida enthalten Simethicon. Etiketten prüfen, um Verdoppelung zu vermeiden.',
    'חלק מנוגדי החומצה מכילים סימתיקון. בדקו תוויות כדי להימנע מהכפלה.',
    'Check if your antacid already contains simethicone before adding separate product.',
    'Prüfen Sie, ob Ihr Antazidum bereits Simethicon enthält, bevor Sie ein separates Produkt hinzufügen.',
    'בדקו אם נוגד החומצה שלכם כבר מכיל סימתיקון לפני הוספת מוצר נפרד.'
);

SELECT insert_drug_interaction(
    'Simethicone 80mg', 'Activated Charcoal 250mg', 'mild',
    'Both help with gas. Charcoal absorbs gas, simethicone breaks up bubbles.',
    'Beide helfen bei Gas. Kohle absorbiert Gas, Simethicon zerteilt Blasen.',
    'שניהם עוזרים עם גזים. פחם סופג גז, סימתיקון מפרק בועות.',
    'Can use together for severe bloating. Space doses by 1-2 hours.',
    'Können zusammen bei starken Blähungen verwendet werden. Dosen um 1-2 Stunden versetzen.',
    'ניתן להשתמש יחד לנפיחות חמורה. שמרו מרווח של 1-2 שעות בין מינונים.'
);

-- =====================================================
-- Antispasmodic Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Butylscopolamine 10mg', 'Diphenhydramine 50mg', 'severe',
    'Both have anticholinergic effects. Combined use can cause confusion, urinary retention, severe dry mouth.',
    'Beide haben anticholinerge Wirkungen. Kombinierte Anwendung kann Verwirrung, Harnverhalt, starke Mundtrockenheit verursachen.',
    'לשניהם יש השפעות אנטיכולינרגיות. שימוש משולב יכול לגרום לבלבול, אצירת שתן, יובש פה חמור.',
    'Avoid this combination, especially in elderly. Choose one based on primary symptom.',
    'Diese Kombination vermeiden, besonders bei älteren Menschen. Eines basierend auf dem Hauptsymptom wählen.',
    'הימנעו משילוב זה, במיוחד בקשישים. בחרו אחד בהתאם לתסמין העיקרי.'
);

SELECT insert_drug_interaction(
    'Butylscopolamine 10mg', 'Melatonin 3mg', 'mild',
    'Minor interaction. May enhance sedation slightly.',
    'Geringe Wechselwirkung. Kann die Sedierung leicht verstärken.',
    'אינטראקציה קטנה. עשויה להגביר מעט את ההרגעה.',
    'If taking buscopan for cramps, can still use melatonin for sleep.',
    'Bei Buscopan-Einnahme gegen Krämpfe kann dennoch Melatonin zum Schlafen verwendet werden.',
    'אם לוקחים בוסקופן להתכווצויות, ניתן עדיין להשתמש במלטונין לשינה.'
);

SELECT insert_drug_interaction(
    'Butylscopolamine 10mg', 'Ibuprofen 400mg', 'mild',
    'Often used together for menstrual cramps. No significant interaction.',
    'Oft zusammen bei Menstruationsbeschwerden verwendet. Keine signifikante Wechselwirkung.',
    'לעתים קרובות משמשים יחד להתכווצויות מחזור. אין אינטראקציה משמעותית.',
    'Good combination for period pain. Ibuprofen reduces inflammation, buscopan reduces spasm.',
    'Gute Kombination bei Regelschmerzen. Ibuprofen reduziert Entzündung, Buscopan reduziert Krampf.',
    'שילוב טוב לכאבי מחזור. איבופרופן מפחית דלקת, בוסקופן מפחית עווית.'
);

-- =====================================================
-- Probiotic Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Probiotics', 'Omeprazole 20mg', 'mild',
    'PPIs may reduce stomach acid that would kill some probiotic organisms.',
    'PPIs können die Magensäure reduzieren, die einige probiotische Organismen abtöten würde.',
    'PPIs עשויים להפחית חומצת קיבה שהייתה הורגת חלק מהאורגניזמים הפרוביוטיים.',
    'This is actually beneficial - more probiotics survive to reach the intestine.',
    'Dies ist tatsächlich vorteilhaft - mehr Probiotika überleben, um den Darm zu erreichen.',
    'זה למעשה מועיל - יותר פרוביוטיקה שורדת כדי להגיע למעי.'
);

SELECT insert_drug_interaction(
    'Probiotics', 'Activated Charcoal 250mg', 'moderate',
    'Charcoal can adsorb probiotic bacteria, reducing their effectiveness.',
    'Kohle kann probiotische Bakterien adsorbieren und ihre Wirksamkeit reduzieren.',
    'פחם יכול לספוח חיידקים פרוביוטיים, מה שמפחית את יעילותם.',
    'Take probiotics at least 2 hours apart from activated charcoal.',
    'Probiotika mindestens 2 Stunden getrennt von Aktivkohle einnehmen.',
    'קחו פרוביוטיקה לפחות שעתיים בנפרד מפחם פעיל.'
);

SELECT insert_drug_interaction(
    'Probiotics', 'Ibuprofen 400mg', 'mild',
    'NSAIDs can disrupt gut flora. Probiotics may help protect gut lining.',
    'NSAIDs können die Darmflora stören. Probiotika können helfen, die Darmschleimhaut zu schützen.',
    'NSAIDs יכולים להפריע לפלורת המעי. פרוביוטיקה עשויה לעזור להגן על רירית המעי.',
    'Consider taking probiotics when using NSAIDs regularly to support gut health.',
    'Erwägen Sie die Einnahme von Probiotika bei regelmäßiger NSAID-Anwendung zur Unterstützung der Darmgesundheit.',
    'שקלו לקחת פרוביוטיקה בעת שימוש קבוע ב-NSAIDs לתמיכה בבריאות המעי.'
);

-- =====================================================
-- Digestive Enzymes
-- =====================================================

SELECT insert_drug_interaction(
    'Digestive Enzymes', 'Omeprazole 20mg', 'mild',
    'PPIs reduce acid but enzymes still work in intestine. Safe combination.',
    'PPIs reduzieren Säure, aber Enzyme wirken noch im Darm. Sichere Kombination.',
    'PPIs מפחיתים חומצה אבל אנזימים עדיין עובדים במעי. שילוב בטוח.',
    'Take enzymes with food as directed. PPIs don''t affect their intestinal action.',
    'Enzyme wie angewiesen mit Essen einnehmen. PPIs beeinflussen ihre Darmwirkung nicht.',
    'קחו אנזימים עם אוכל כמונחה. PPIs לא משפיעים על פעולתם במעי.'
);

SELECT insert_drug_interaction(
    'Digestive Enzymes', 'Antacids', 'mild',
    'Some digestive enzymes work better in acidic environment.',
    'Einige Verdauungsenzyme wirken besser in saurer Umgebung.',
    'חלק מאנזימי העיכול עובדים טוב יותר בסביבה חומצית.',
    'Take digestive enzymes during meals, antacids after meals or when symptoms occur.',
    'Verdauungsenzyme während der Mahlzeiten einnehmen, Antazida nach den Mahlzeiten oder bei Symptomen.',
    'קחו אנזימי עיכול במהלך הארוחות, נוגדי חומצה אחרי ארוחות או כאשר מופיעים תסמינים.'
);

