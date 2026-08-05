-- =====================================================
-- DRUG INTERACTIONS: Vitamins and Supplements
-- =====================================================

-- =====================================================
-- Iron Supplement Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Iron Supplement 100mg', 'Calcium + Vitamin D3 600mg/400IU', 'moderate',
    'Calcium inhibits iron absorption. Taking together reduces iron uptake by up to 50%.',
    'Calcium hemmt die Eisenaufnahme. Gemeinsame Einnahme reduziert die Eisenaufnahme um bis zu 50%.',
    'סידן מעכב ספיגת ברזל. נטילה יחד מפחיתה את קליטת הברזל עד 50%.',
    'Take iron and calcium at least 2 hours apart. Iron in morning, calcium at night works well.',
    'Eisen und Calcium mindestens 2 Stunden getrennt einnehmen. Eisen morgens, Calcium abends funktioniert gut.',
    'קחו ברזל וסידן לפחות שעתיים בנפרד. ברזל בבוקר, סידן בלילה עובד טוב.'
);

SELECT insert_drug_interaction(
    'Iron Supplement 100mg', 'Zinc Supplement 25mg', 'moderate',
    'High-dose zinc can interfere with iron absorption.',
    'Hochdosiertes Zink kann die Eisenaufnahme beeinträchtigen.',
    'אבץ במינון גבוה יכול להפריע לספיגת ברזל.',
    'Take at different times. If both needed, space doses by 2-3 hours.',
    'Zu verschiedenen Zeiten einnehmen. Wenn beide benötigt werden, Dosen um 2-3 Stunden versetzen.',
    'קחו בזמנים שונים. אם שניהם נדרשים, שמרו מרווח של 2-3 שעות בין המינונים.'
);

SELECT insert_drug_interaction(
    'Iron Supplement 100mg', 'Vitamin C 1000mg', 'mild',
    'Vitamin C enhances iron absorption. This is a beneficial interaction.',
    'Vitamin C verbessert die Eisenaufnahme. Dies ist eine vorteilhafte Wechselwirkung.',
    'ויטמין C משפר ספיגת ברזל. זו אינטראקציה מועילה.',
    'Take vitamin C with iron for up to 3x better absorption. Orange juice works too.',
    'Vitamin C mit Eisen einnehmen für bis zu 3x bessere Absorption. Orangensaft funktioniert auch.',
    'קחו ויטמין C עם ברזל לספיגה טובה עד פי 3. גם מיץ תפוזים עובד.'
);

SELECT insert_drug_interaction(
    'Iron Supplement 100mg', 'Multivitamin Complete', 'moderate',
    'Many multivitamins contain calcium which can reduce iron absorption from supplement.',
    'Viele Multivitamine enthalten Calcium, das die Eisenaufnahme aus dem Präparat reduzieren kann.',
    'מולטי-ויטמינים רבים מכילים סידן שיכול להפחית ספיגת ברזל מהתוסף.',
    'Take iron supplement separately from multivitamin. Space by at least 2 hours.',
    'Eisenpräparat getrennt vom Multivitamin einnehmen. Mindestens 2 Stunden Abstand halten.',
    'קחו תוסף ברזל בנפרד ממולטי-ויטמין. שמרו מרווח של לפחות שעתיים.'
);

-- =====================================================
-- Calcium Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Calcium + Vitamin D3 600mg/400IU', 'Magnesium 400mg', 'mild',
    'Calcium and magnesium compete for absorption. Best taken at different times.',
    'Calcium und Magnesium konkurrieren um die Absorption. Am besten zu verschiedenen Zeiten einnehmen.',
    'סידן ומגנזיום מתחרים על הספיגה. עדיף לקחת בזמנים שונים.',
    'Take calcium with breakfast, magnesium at bedtime. Both important for bone health.',
    'Calcium zum Frühstück, Magnesium vor dem Schlafengehen einnehmen. Beide wichtig für die Knochengesundheit.',
    'קחו סידן עם ארוחת הבוקר, מגנזיום לפני השינה. שניהם חשובים לבריאות העצם.'
);

SELECT insert_drug_interaction(
    'Calcium + Vitamin D3 600mg/400IU', 'Vitamin D3 2000IU', 'mild',
    'Combined vitamin D intake should be monitored. Excessive D can cause hypercalcemia.',
    'Die kombinierte Vitamin-D-Aufnahme sollte überwacht werden. Übermäßiges D kann Hyperkalzämie verursachen.',
    'יש לעקוב אחר צריכת ויטמין D משולבת. D מוגזם יכול לגרום להיפרקלצמיה.',
    'Calculate total daily vitamin D intake. Generally safe up to 4000 IU/day for adults.',
    'Gesamte tägliche Vitamin-D-Aufnahme berechnen. Generell sicher bis zu 4000 IE/Tag für Erwachsene.',
    'חשבו את סך צריכת ויטמין D היומית. בדרך כלל בטוח עד 4000 IU ליום למבוגרים.'
);

-- =====================================================
-- Vitamin D Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Vitamin D3 2000IU', 'Multivitamin Complete', 'mild',
    'Most multivitamins contain vitamin D. Calculate total intake.',
    'Die meisten Multivitamine enthalten Vitamin D. Gesamtaufnahme berechnen.',
    'רוב המולטי-ויטמינים מכילים ויטמין D. חשבו את סך הצריכה.',
    'Check multivitamin label for vitamin D content. Adjust separate D supplement accordingly.',
    'Multivitamin-Etikett auf Vitamin-D-Gehalt prüfen. Separates D-Präparat entsprechend anpassen.',
    'בדקו את תווית המולטי-ויטמין לתכולת ויטמין D. התאימו תוסף D נפרד בהתאם.'
);

SELECT insert_drug_interaction(
    'Vitamin D3 2000IU', 'Fish Oil Omega-3 1000mg', 'mild',
    'Some fish oil products contain vitamin D. Check labels to avoid excess.',
    'Einige Fischölprodukte enthalten Vitamin D. Etiketten prüfen, um Überschuss zu vermeiden.',
    'חלק ממוצרי שמן דגים מכילים ויטמין D. בדקו תוויות למניעת עודף.',
    'Good to take together for bone and heart health. Just monitor total D intake.',
    'Gut zusammen für Knochen- und Herzgesundheit einzunehmen. Nur die Gesamt-D-Aufnahme überwachen.',
    'טוב לקחת יחד לבריאות עצמות ולב. רק עקבו אחר סך צריכת D.'
);

-- =====================================================
-- Omega-3 Fish Oil Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Fish Oil Omega-3 1000mg', 'Aspirin 500mg', 'moderate',
    'Both have blood-thinning effects. May increase bleeding risk.',
    'Beide haben blutverdünnende Wirkung. Kann das Blutungsrisiko erhöhen.',
    'לשניהם יש השפעות מדללות דם. עלול להגביר סיכון לדימום.',
    'Use caution with high-dose fish oil (>3g/day) alongside aspirin. Monitor for bruising.',
    'Vorsicht bei hochdosiertem Fischöl (>3g/Tag) zusammen mit Aspirin. Auf Blutergüsse achten.',
    'נקטו זהירות עם שמן דגים במינון גבוה (>3g ליום) לצד אספירין. עקבו אחר חבורות.'
);

SELECT insert_drug_interaction(
    'Fish Oil Omega-3 1000mg', 'Ibuprofen 400mg', 'mild',
    'Both affect platelets. Minor increased bleeding risk with combination.',
    'Beide beeinflussen Blutplättchen. Leicht erhöhtes Blutungsrisiko bei Kombination.',
    'שניהם משפיעים על טסיות. סיכון מוגבר קל לדימום בשילוב.',
    'Generally safe combination. Be aware of easy bruising as a sign.',
    'Im Allgemeinen sichere Kombination. Achten Sie auf leichte Blutergüsse als Zeichen.',
    'בדרך כלל שילוב בטוח. שימו לב לחבורות קלות כסימן.'
);

SELECT insert_drug_interaction(
    'Fish Oil Omega-3 1000mg', 'Vitamin E 400IU', 'mild',
    'Vitamin E has anticoagulant properties. With fish oil, monitor for bleeding.',
    'Vitamin E hat gerinnungshemmende Eigenschaften. Mit Fischöl auf Blutungen achten.',
    'לויטמין E יש תכונות נוגדות קרישה. עם שמן דגים, עקבו אחר דימום.',
    'Safe at moderate doses. Avoid very high doses of either.',
    'Bei moderaten Dosen sicher. Sehr hohe Dosen von beiden vermeiden.',
    'בטוח במינונים מתונים. הימנעו ממינונים גבוהים מאוד של כל אחד.'
);

-- =====================================================
-- Vitamin B Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Vitamin B12 1000mcg', 'Folic Acid 400mcg', 'mild',
    'These work together and are often combined. Important for homocysteine metabolism.',
    'Diese wirken zusammen und werden oft kombiniert. Wichtig für den Homocystein-Stoffwechsel.',
    'אלה עובדים יחד ולעתים קרובות משולבים. חשוב לחילוף החומרים של הומוציסטאין.',
    'Ideal to take together. Often found in B-complex vitamins.',
    'Ideal zusammen einzunehmen. Oft in B-Komplex-Vitaminen enthalten.',
    'אידיאלי לקחת יחד. נמצא לעתים קרובות בויטמינים מקבוצת B-קומפלקס.'
);

SELECT insert_drug_interaction(
    'Vitamin B6 50mg', 'Magnesium 400mg', 'mild',
    'B6 enhances magnesium absorption. Beneficial combination.',
    'B6 verbessert die Magnesiumaufnahme. Vorteilhafte Kombination.',
    'B6 משפר ספיגת מגנזיום. שילוב מועיל.',
    'Good to take together. Some magnesium supplements include B6.',
    'Gut zusammen einzunehmen. Einige Magnesiumpräparate enthalten B6.',
    'טוב לקחת יחד. חלק מתוספי המגנזיום כוללים B6.'
);

SELECT insert_drug_interaction(
    'B-Complex Vitamin', 'Vitamin B12 1000mcg', 'mild',
    'B-complex contains B12. Additional B12 may not be needed unless deficient.',
    'B-Komplex enthält B12. Zusätzliches B12 ist möglicherweise nicht erforderlich, es sei denn, es liegt ein Mangel vor.',
    'B-קומפלקס מכיל B12. B12 נוסף עשוי לא להיות נחוץ אלא אם יש מחסור.',
    'Check B-complex label for B12 content. Extra B12 is safe but usually unnecessary.',
    'B-Komplex-Etikett auf B12-Gehalt prüfen. Extra B12 ist sicher, aber meist unnötig.',
    'בדקו את תווית B-קומפלקס לתכולת B12. B12 נוסף בטוח אך בדרך כלל מיותר.'
);

-- =====================================================
-- Zinc Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Zinc Supplement 25mg', 'Copper 2mg', 'moderate',
    'High zinc intake can cause copper deficiency over time.',
    'Hohe Zinkaufnahme kann im Laufe der Zeit zu Kupfermangel führen.',
    'צריכת אבץ גבוהה יכולה לגרום למחסור בנחושת לאורך זמן.',
    'If taking zinc >25mg daily for extended periods, add copper supplement (2mg).',
    'Wenn täglich >25mg Zink über längere Zeit eingenommen werden, Kupferpräparat (2mg) hinzufügen.',
    'אם לוקחים אבץ >25mg יומית לתקופות ממושכות, הוסיפו תוסף נחושת (2mg).'
);

SELECT insert_drug_interaction(
    'Zinc Supplement 25mg', 'Vitamin C 1000mg', 'mild',
    'Often combined in cold remedies. Safe and potentially synergistic for immune function.',
    'Oft in Erkältungsmitteln kombiniert. Sicher und potenziell synergistisch für die Immunfunktion.',
    'לעתים קרובות משולבים בתרופות הצטננות. בטוח ופוטנציאלית סינרגיסטי לתפקוד החיסון.',
    'Good combination during cold season. Don''t exceed 40mg zinc daily.',
    'Gute Kombination während der Erkältungssaison. Nicht mehr als 40mg Zink täglich.',
    'שילוב טוב בעונת ההצטננות. אל תחרגו מ-40mg אבץ יומית.'
);

-- =====================================================
-- Magnesium Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Magnesium 400mg', 'Vitamin D3 2000IU', 'mild',
    'Magnesium is needed for vitamin D metabolism. Complementary combination.',
    'Magnesium wird für den Vitamin-D-Stoffwechsel benötigt. Komplementäre Kombination.',
    'מגנזיום נדרש לחילוף החומרים של ויטמין D. שילוב משלים.',
    'Good to take together. Magnesium deficiency can impair vitamin D activation.',
    'Gut zusammen einzunehmen. Magnesiummangel kann die Vitamin-D-Aktivierung beeinträchtigen.',
    'טוב לקחת יחד. מחסור במגנזיום יכול לפגוע בהפעלת ויטמין D.'
);

SELECT insert_drug_interaction(
    'Magnesium 400mg', 'Ibuprofen 400mg', 'mild',
    'No significant interaction. Magnesium may help with muscle pain.',
    'Keine signifikante Wechselwirkung. Magnesium kann bei Muskelschmerzen helfen.',
    'אין אינטראקציה משמעותית. מגנזיום עשוי לעזור עם כאבי שרירים.',
    'Safe combination. Magnesium may provide additional muscle relaxation.',
    'Sichere Kombination. Magnesium kann zusätzliche Muskelentspannung bieten.',
    'שילוב בטוח. מגנזיום עשוי לספק הרפיית שרירים נוספת.'
);

-- =====================================================
-- Turmeric/Curcumin Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Turmeric Curcumin 500mg', 'Aspirin 500mg', 'moderate',
    'Both have blood-thinning properties. May increase bleeding risk.',
    'Beide haben blutverdünnende Eigenschaften. Kann das Blutungsrisiko erhöhen.',
    'לשניהם יש תכונות מדללות דם. עלול להגביר סיכון לדימום.',
    'Use caution with this combination. Monitor for bruising or bleeding.',
    'Vorsicht bei dieser Kombination. Auf Blutergüsse oder Blutungen achten.',
    'נקטו זהירות עם שילוב זה. עקבו אחר חבורות או דימום.'
);

SELECT insert_drug_interaction(
    'Turmeric Curcumin 500mg', 'Ibuprofen 400mg', 'mild',
    'Turmeric has anti-inflammatory effects. May complement NSAID therapy.',
    'Kurkuma hat entzündungshemmende Wirkungen. Kann die NSAID-Therapie ergänzen.',
    'כורכום יש השפעות אנטי-דלקתיות. עשוי להשלים טיפול NSAID.',
    'Some people use turmeric to reduce NSAID dose needed. Discuss with healthcare provider.',
    'Einige Menschen verwenden Kurkuma, um die benötigte NSAID-Dosis zu reduzieren. Mit Gesundheitsdienstleister besprechen.',
    'יש אנשים שמשתמשים בכורכום להפחתת מינון NSAID הנדרש. התייעצו עם ספק שירותי בריאות.'
);

SELECT insert_drug_interaction(
    'Turmeric Curcumin 500mg', 'Omeprazole 20mg', 'mild',
    'Turmeric may have gastroprotective effects. No negative interaction.',
    'Kurkuma kann gastroprotektive Wirkungen haben. Keine negative Wechselwirkung.',
    'לכורכום עשויות להיות השפעות מגנות על הקיבה. אין אינטראקציה שלילית.',
    'Safe combination. Turmeric may support digestive health.',
    'Sichere Kombination. Kurkuma kann die Verdauungsgesundheit unterstützen.',
    'שילוב בטוח. כורכום עשוי לתמוך בבריאות העיכול.'
);

-- =====================================================
-- Glucosamine and Chondroitin Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Glucosamine & Chondroitin 500/400mg', 'Aspirin 500mg', 'mild',
    'Glucosamine may have mild blood-thinning effect. Monitor with aspirin.',
    'Glucosamin kann eine leichte blutverdünnende Wirkung haben. Bei Aspirin überwachen.',
    'גלוקוזאמין עשוי להיות לו השפעה מדללת דם קלה. עקבו עם אספירין.',
    'Generally safe. Watch for increased bruising.',
    'Im Allgemeinen sicher. Auf verstärkte Blutergüsse achten.',
    'בדרך כלל בטוח. שימו לב לחבורות מוגברות.'
);

SELECT insert_drug_interaction(
    'Glucosamine & Chondroitin 500/400mg', 'Ibuprofen 400mg', 'mild',
    'Often used together for joint pain. May allow lower NSAID doses.',
    'Oft zusammen bei Gelenkschmerzen verwendet. Kann niedrigere NSAID-Dosen ermöglichen.',
    'לעתים קרובות משמשים יחד לכאבי מפרקים. עשוי לאפשר מינוני NSAID נמוכים יותר.',
    'Common combination for arthritis. Glucosamine takes 4-8 weeks to show effect.',
    'Häufige Kombination bei Arthritis. Glucosamin braucht 4-8 Wochen, um Wirkung zu zeigen.',
    'שילוב נפוץ לדלקת פרקים. גלוקוזאמין לוקח 4-8 שבועות להראות השפעה.'
);

-- =====================================================
-- CoQ10 Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Coenzyme Q10 100mg', 'Aspirin 500mg', 'mild',
    'No significant interaction. CoQ10 supports cardiovascular health.',
    'Keine signifikante Wechselwirkung. CoQ10 unterstützt die kardiovaskuläre Gesundheit.',
    'אין אינטראקציה משמעותית. CoQ10 תומך בבריאות הלב וכלי הדם.',
    'Safe combination. Both support heart health through different mechanisms.',
    'Sichere Kombination. Beide unterstützen die Herzgesundheit durch verschiedene Mechanismen.',
    'שילוב בטוח. שניהם תומכים בבריאות הלב דרך מנגנונים שונים.'
);

SELECT insert_drug_interaction(
    'Coenzyme Q10 100mg', 'Fish Oil Omega-3 1000mg', 'mild',
    'Complementary supplements for cardiovascular support.',
    'Ergänzende Nahrungsergänzungsmittel zur kardiovaskulären Unterstützung.',
    'תוספים משלימים לתמיכה קרדיווסקולרית.',
    'Excellent combination for heart health. Both are fat-soluble - take with food.',
    'Hervorragende Kombination für die Herzgesundheit. Beide sind fettlöslich - mit Essen einnehmen.',
    'שילוב מצוין לבריאות הלב. שניהם מסיסים בשומן - קחו עם אוכל.'
);

-- =====================================================
-- Biotin Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Biotin 10000mcg', 'Vitamin B12 1000mcg', 'mild',
    'Both are B vitamins. Safe to take together.',
    'Beide sind B-Vitamine. Sicher zusammen einzunehmen.',
    'שניהם ויטמיני B. בטוח לקחת יחד.',
    'Common combination for hair and nail health. High biotin may interfere with lab tests.',
    'Häufige Kombination für Haar- und Nagelgesundheit. Hohe Biotin-Dosen können Labortests beeinflussen.',
    'שילוב נפוץ לבריאות שיער וציפורניים. ביוטין גבוה עלול להפריע לבדיקות מעבדה.'
);

SELECT insert_drug_interaction(
    'Biotin 10000mcg', 'Multivitamin Complete', 'mild',
    'Multivitamins contain biotin. Calculate total intake.',
    'Multivitamine enthalten Biotin. Gesamtaufnahme berechnen.',
    'מולטי-ויטמינים מכילים ביוטין. חשבו את סך הצריכה.',
    'High-dose biotin can affect thyroid and cardiac blood tests. Inform doctor before tests.',
    'Hochdosiertes Biotin kann Schilddrüsen- und Herz-Bluttests beeinflussen. Arzt vor Tests informieren.',
    'ביוטין במינון גבוה יכול להשפיע על בדיקות דם לבלוטת התריס וללב. יידעו רופא לפני בדיקות.'
);

