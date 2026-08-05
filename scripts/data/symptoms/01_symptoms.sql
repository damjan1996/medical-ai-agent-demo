-- =====================================================
-- SYMPTOMS DATA - Comprehensive Symptom Database
-- =====================================================

INSERT INTO public.symptoms (
    name_en, name_de, name_he, category,
    severity_levels,
    common_causes_en, common_causes_de, common_causes_he,
    when_to_see_doctor_en, when_to_see_doctor_de, when_to_see_doctor_he
) VALUES

-- =====================================================
-- PAIN SYMPTOMS
-- =====================================================
(
    'Tension Headache', 'Spannungskopfschmerz', 'כאב ראש מתח',
    'pain',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Stress', 'Eye strain', 'Poor posture', 'Dehydration', 'Lack of sleep', 'Skipping meals', 'Caffeine withdrawal'],
    ARRAY['Stress', 'Augenbelastung', 'Schlechte Haltung', 'Dehydrierung', 'Schlafmangel', 'Auslassen von Mahlzeiten', 'Koffeinentzug'],
    ARRAY['לחץ', 'עייפות עיניים', 'יציבה לקויה', 'התייבשות', 'חוסר שינה', 'דילוג על ארוחות', 'גמילה מקפאין'],
    'Seek help if headaches occur more than 15 days per month, are sudden and severe, or are accompanied by fever, confusion, or vision changes.',
    'Suchen Sie Hilfe, wenn Kopfschmerzen mehr als 15 Tage pro Monat auftreten, plötzlich und stark sind oder von Fieber, Verwirrung oder Sehveränderungen begleitet werden.',
    'פנו לעזרה אם כאבי ראש מתרחשים יותר מ-15 ימים בחודש, פתאומיים וחמורים, או מלווים בחום, בלבול או שינויים בראייה.'
),
(
    'Migraine', 'Migräne', 'מיגרנה',
    'pain',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Hormonal changes', 'Certain foods', 'Stress', 'Bright lights', 'Changes in sleep pattern', 'Weather changes', 'Alcohol'],
    ARRAY['Hormonelle Veränderungen', 'Bestimmte Lebensmittel', 'Stress', 'Helles Licht', 'Schlafmusteränderungen', 'Wetterveränderungen', 'Alkohol'],
    ARRAY['שינויים הורמונליים', 'מזונות מסוימים', 'לחץ', 'אורות בהירים', 'שינויים בדפוסי שינה', 'שינויי מזג אוויר', 'אלכוהול'],
    'Seek immediate help for sudden severe headache, headache with fever and stiff neck, headache after head injury, or new headache patterns after age 50.',
    'Suchen Sie sofort Hilfe bei plötzlichem starkem Kopfschmerz, Kopfschmerz mit Fieber und steifem Nacken, Kopfschmerz nach Kopfverletzung oder neuen Kopfschmerzmustern nach dem 50. Lebensjahr.',
    'פנו לעזרה מיידית לכאב ראש חמור פתאומי, כאב ראש עם חום וצוואר נוקשה, כאב ראש אחרי פגיעת ראש, או דפוסי כאב ראש חדשים אחרי גיל 50.'
),
(
    'Lower Back Pain', 'Untere Rückenschmerzen', 'כאב גב תחתון',
    'pain',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Muscle strain', 'Poor posture', 'Heavy lifting', 'Prolonged sitting', 'Lack of exercise', 'Obesity', 'Age-related changes'],
    ARRAY['Muskelzerrung', 'Schlechte Haltung', 'Schweres Heben', 'Langes Sitzen', 'Bewegungsmangel', 'Übergewicht', 'Altersbedingte Veränderungen'],
    ARRAY['מתיחת שרירים', 'יציבה לקויה', 'הרמת משאות כבדים', 'ישיבה ממושכת', 'חוסר פעילות גופנית', 'השמנה', 'שינויים הקשורים לגיל'],
    'See a doctor if pain persists more than 6 weeks, radiates down legs, causes numbness or weakness, is accompanied by unexplained weight loss, or follows trauma.',
    'Suchen Sie einen Arzt auf, wenn die Schmerzen länger als 6 Wochen anhalten, in die Beine ausstrahlen, Taubheit oder Schwäche verursachen, von unerklärlichem Gewichtsverlust begleitet werden oder nach einem Trauma auftreten.',
    'פנו לרופא אם הכאב נמשך יותר מ-6 שבועות, מקרין לרגליים, גורם לחוסר תחושה או חולשה, מלווה בירידה לא מוסברת במשקל, או מופיע אחרי טראומה.'
),
(
    'Neck Pain', 'Nackenschmerzen', 'כאב צוואר',
    'pain',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Poor posture', 'Sleeping position', 'Text neck', 'Stress', 'Whiplash', 'Arthritis', 'Muscle strain'],
    ARRAY['Schlechte Haltung', 'Schlafposition', 'Handy-Nacken', 'Stress', 'Schleudertrauma', 'Arthritis', 'Muskelzerrung'],
    ARRAY['יציבה לקויה', 'מצב שינה', 'צוואר טלפון', 'לחץ', 'צליפת שוט', 'דלקת מפרקים', 'מתיחת שרירים'],
    'Seek immediate help if neck pain is accompanied by shooting pain in arms, numbness, weakness, severe headache, or follows an injury.',
    'Suchen Sie sofort Hilfe, wenn Nackenschmerzen von stechenden Schmerzen in den Armen, Taubheit, Schwäche, starken Kopfschmerzen begleitet werden oder nach einer Verletzung auftreten.',
    'פנו לעזרה מיידית אם כאב הצוואר מלווה בכאב יורה לזרועות, חוסר תחושה, חולשה, כאב ראש חמור, או מופיע אחרי פציעה.'
),
(
    'Joint Pain', 'Gelenkschmerzen', 'כאבי מפרקים',
    'pain',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Osteoarthritis', 'Rheumatoid arthritis', 'Injury', 'Overuse', 'Gout', 'Bursitis', 'Tendinitis'],
    ARRAY['Osteoarthritis', 'Rheumatoide Arthritis', 'Verletzung', 'Überbeanspruchung', 'Gicht', 'Schleimbeutelentzündung', 'Sehnenentzündung'],
    ARRAY['דלקת מפרקים ניוונית', 'דלקת מפרקים שגרונית', 'פציעה', 'שימוש יתר', 'שגדון', 'דלקת הבורסה', 'דלקת גידים'],
    'See a doctor if joint is red, warm, and swollen, pain is severe, joint deformity develops, or you have fever with joint pain.',
    'Suchen Sie einen Arzt auf, wenn das Gelenk rot, warm und geschwollen ist, die Schmerzen stark sind, eine Gelenkdeformität auftritt oder Sie Fieber mit Gelenkschmerzen haben.',
    'פנו לרופא אם המפרק אדום, חם ונפוח, הכאב חמור, מתפתחת עיוות במפרק, או יש לכם חום עם כאב מפרקים.'
),
(
    'Muscle Pain', 'Muskelschmerzen', 'כאבי שרירים',
    'pain',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Exercise', 'Overexertion', 'Injury', 'Tension', 'Viral infection', 'Fibromyalgia', 'Medication side effects'],
    ARRAY['Sport', 'Überanstrengung', 'Verletzung', 'Anspannung', 'Virusinfektion', 'Fibromyalgie', 'Medikamentennebenwirkungen'],
    ARRAY['פעילות גופנית', 'מאמץ יתר', 'פציעה', 'מתח', 'זיהום נגיפי', 'פיברומיאלגיה', 'תופעות לוואי של תרופות'],
    'See a doctor if muscle pain is severe, lasts more than 3 days, is accompanied by rash, swelling, or redness, or occurs with fever or weakness.',
    'Suchen Sie einen Arzt auf, wenn Muskelschmerzen stark sind, länger als 3 Tage anhalten, von Hautausschlag, Schwellung oder Rötung begleitet werden oder mit Fieber oder Schwäche auftreten.',
    'פנו לרופא אם כאבי השרירים חמורים, נמשכים יותר מ-3 ימים, מלווים בפריחה, נפיחות או אדמומיות, או מתרחשים עם חום או חולשה.'
),
(
    'Toothache', 'Zahnschmerzen', 'כאב שיניים',
    'pain',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Tooth decay', 'Gum disease', 'Cracked tooth', 'Exposed root', 'Abscess', 'Grinding teeth', 'Wisdom teeth'],
    ARRAY['Karies', 'Zahnfleischerkrankung', 'Riss im Zahn', 'Freiliegende Wurzel', 'Abszess', 'Zähneknirschen', 'Weisheitszähne'],
    ARRAY['עששת', 'מחלת חניכיים', 'שן סדוקה', 'שורש חשוף', 'מורסה', 'חריקת שיניים', 'שיני בינה'],
    'See a dentist urgently if pain is severe, you have fever or swelling, there is pus or bad taste, or difficulty opening mouth or swallowing.',
    'Suchen Sie dringend einen Zahnarzt auf bei starken Schmerzen, Fieber oder Schwellung, Eiter oder schlechtem Geschmack, oder Schwierigkeiten beim Mundöffnen oder Schlucken.',
    'פנו לרופא שיניים בדחיפות אם הכאב חמור, יש לכם חום או נפיחות, יש מוגלה או טעם רע, או קושי בפתיחת הפה או בליעה.'
),
(
    'Menstrual Cramps', 'Menstruationskrämpfe', 'כאבי מחזור',
    'pain',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Uterine contractions', 'Endometriosis', 'Adenomyosis', 'Fibroids', 'PID', 'Cervical stenosis', 'Hormonal imbalance'],
    ARRAY['Uteruskontraktionen', 'Endometriose', 'Adenomyose', 'Myome', 'PID', 'Zervixstenose', 'Hormonelles Ungleichgewicht'],
    ARRAY['התכווצויות רחם', 'אנדומטריוזיס', 'אדנומיוזיס', 'שרירנים', 'מחלת אגן דלקתית', 'היצרות צוואר הרחם', 'חוסר איזון הורמונלי'],
    'See a doctor if cramps are severe enough to miss work/school, worsen over time, are new after age 25, or are accompanied by heavy bleeding.',
    'Suchen Sie einen Arzt auf, wenn die Krämpfe so stark sind, dass Sie Arbeit/Schule verpassen, sich im Laufe der Zeit verschlimmern, nach dem 25. Lebensjahr neu auftreten oder von starken Blutungen begleitet werden.',
    'פנו לרופא אם הכאבים חמורים מספיק כדי להחמיץ עבודה/לימודים, מחמירים עם הזמן, חדשים אחרי גיל 25, או מלווים בדימום כבד.'
),

-- =====================================================
-- RESPIRATORY SYMPTOMS
-- =====================================================
(
    'Runny Nose', 'Laufende Nase', 'נזלת',
    'respiratory',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Common cold', 'Allergies', 'Sinusitis', 'Flu', 'Cold weather', 'Irritants', 'Spicy food'],
    ARRAY['Erkältung', 'Allergien', 'Sinusitis', 'Grippe', 'Kaltes Wetter', 'Reizstoffe', 'Scharfes Essen'],
    ARRAY['הצטננות', 'אלרגיות', 'דלקת סינוסים', 'שפעת', 'מזג אוויר קר', 'חומרים מגרים', 'אוכל חריף'],
    'See a doctor if symptoms last more than 10 days, discharge is green/yellow for more than 10 days, or accompanied by high fever or facial pain.',
    'Suchen Sie einen Arzt auf, wenn die Symptome länger als 10 Tage anhalten, der Ausfluss mehr als 10 Tage grün/gelb ist oder von hohem Fieber oder Gesichtsschmerzen begleitet wird.',
    'פנו לרופא אם התסמינים נמשכים יותר מ-10 ימים, ההפרשה ירוקה/צהובה יותר מ-10 ימים, או מלווה בחום גבוה או כאב בפנים.'
),
(
    'Nasal Congestion', 'Verstopfte Nase', 'גודש באף',
    'respiratory',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Cold', 'Flu', 'Sinusitis', 'Allergies', 'Nasal polyps', 'Deviated septum', 'Decongestant overuse'],
    ARRAY['Erkältung', 'Grippe', 'Sinusitis', 'Allergien', 'Nasenpolypen', 'Nasenscheidewandverkrümmung', 'Übermäßiger Nasenspraygebrauch'],
    ARRAY['הצטננות', 'שפעת', 'דלקת סינוסים', 'אלרגיות', 'פוליפים באף', 'מחיצת אף עקומה', 'שימוש יתר בתרסיסי אף'],
    'See a doctor if congestion lasts more than 2 weeks, is accompanied by high fever, facial pain, or bloody discharge.',
    'Suchen Sie einen Arzt auf, wenn die Verstopfung länger als 2 Wochen anhält, von hohem Fieber, Gesichtsschmerzen oder blutigem Ausfluss begleitet wird.',
    'פנו לרופא אם הגודש נמשך יותר משבועיים, מלווה בחום גבוה, כאב בפנים או הפרשה דמית.'
),
(
    'Sore Throat', 'Halsschmerzen', 'כאב גרון',
    'respiratory',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Viral infection', 'Strep throat', 'Allergies', 'Dry air', 'Acid reflux', 'Voice strain', 'Tonsillitis'],
    ARRAY['Virusinfektion', 'Streptokokken-Angina', 'Allergien', 'Trockene Luft', 'Reflux', 'Stimmbelastung', 'Mandelentzündung'],
    ARRAY['זיהום נגיפי', 'דלקת גרון סטרפטוקוקלית', 'אלרגיות', 'אוויר יבש', 'ריפלוקס חומצי', 'מאמץ קולי', 'דלקת שקדים'],
    'See a doctor if sore throat is severe, lasts more than a week, is accompanied by fever, difficulty breathing or swallowing, or white patches on tonsils.',
    'Suchen Sie einen Arzt auf, wenn die Halsschmerzen stark sind, länger als eine Woche anhalten, von Fieber, Atemnot oder Schluckbeschwerden oder weißen Flecken auf den Mandeln begleitet werden.',
    'פנו לרופא אם כאב הגרון חמור, נמשך יותר משבוע, מלווה בחום, קושי בנשימה או בליעה, או כתמים לבנים על השקדים.'
),
(
    'Cough', 'Husten', 'שיעול',
    'respiratory',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Common cold', 'Flu', 'Allergies', 'Asthma', 'GERD', 'Smoking', 'ACE inhibitors'],
    ARRAY['Erkältung', 'Grippe', 'Allergien', 'Asthma', 'GERD', 'Rauchen', 'ACE-Hemmer'],
    ARRAY['הצטננות', 'שפעת', 'אלרגיות', 'אסתמה', 'ריפלוקס', 'עישון', 'מעכבי ACE'],
    'See a doctor if cough lasts more than 3 weeks, produces blood, is accompanied by wheezing, shortness of breath, or unexplained weight loss.',
    'Suchen Sie einen Arzt auf, wenn der Husten länger als 3 Wochen anhält, Blut produziert, von Keuchen, Atemnot oder unerklärlichem Gewichtsverlust begleitet wird.',
    'פנו לרופא אם השיעול נמשך יותר מ-3 שבועות, מייצר דם, מלווה בצפצופים, קוצר נשימה או ירידה לא מוסברת במשקל.'
),
(
    'Dry Cough', 'Trockener Husten', 'שיעול יבש',
    'respiratory',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Viral infection', 'Allergies', 'Asthma', 'GERD', 'ACE inhibitors', 'Post-nasal drip', 'Environmental irritants'],
    ARRAY['Virusinfektion', 'Allergien', 'Asthma', 'GERD', 'ACE-Hemmer', 'Postnasal Drip', 'Umweltreizstoffe'],
    ARRAY['זיהום נגיפי', 'אלרגיות', 'אסתמה', 'ריפלוקס', 'מעכבי ACE', 'נזילה אחורית', 'מזהמים סביבתיים'],
    'See a doctor if dry cough persists more than 2 weeks, disturbs sleep, or is accompanied by fever or breathing difficulty.',
    'Suchen Sie einen Arzt auf, wenn der trockene Husten länger als 2 Wochen anhält, den Schlaf stört oder von Fieber oder Atembeschwerden begleitet wird.',
    'פנו לרופא אם שיעול יבש נמשך יותר משבועיים, מפריע לשינה, או מלווה בחום או קושי בנשימה.'
),
(
    'Productive Cough', 'Produktiver Husten', 'שיעול עם ליחה',
    'respiratory',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Bronchitis', 'Pneumonia', 'COPD', 'Common cold', 'Sinusitis', 'Smoking', 'Cystic fibrosis'],
    ARRAY['Bronchitis', 'Lungenentzündung', 'COPD', 'Erkältung', 'Sinusitis', 'Rauchen', 'Mukoviszidose'],
    ARRAY['ברונכיטיס', 'דלקת ריאות', 'COPD', 'הצטננות', 'דלקת סינוסים', 'עישון', 'סיסטיק פיברוזיס'],
    'See a doctor if mucus is green/yellow for more than 7 days, contains blood, or is accompanied by fever, shortness of breath, or chest pain.',
    'Suchen Sie einen Arzt auf, wenn der Schleim mehr als 7 Tage grün/gelb ist, Blut enthält oder von Fieber, Atemnot oder Brustschmerzen begleitet wird.',
    'פנו לרופא אם הליחה ירוקה/צהובה יותר מ-7 ימים, מכילה דם, או מלווה בחום, קוצר נשימה או כאב בחזה.'
),
(
    'Shortness of Breath', 'Kurzatmigkeit', 'קוצר נשימה',
    'respiratory',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Asthma', 'COPD', 'Anxiety', 'Heart problems', 'Anemia', 'Allergic reaction', 'Obesity'],
    ARRAY['Asthma', 'COPD', 'Angst', 'Herzprobleme', 'Anämie', 'Allergische Reaktion', 'Übergewicht'],
    ARRAY['אסתמה', 'COPD', 'חרדה', 'בעיות לב', 'אנמיה', 'תגובה אלרגית', 'השמנה'],
    'Seek immediate help if shortness of breath is sudden and severe, accompanied by chest pain, confusion, blue lips, or fainting.',
    'Suchen Sie sofort Hilfe, wenn die Kurzatmigkeit plötzlich und stark ist, von Brustschmerzen, Verwirrung, blauen Lippen oder Ohnmacht begleitet wird.',
    'פנו לעזרה מיידית אם קוצר הנשימה פתאומי וחמור, מלווה בכאב בחזה, בלבול, שפתיים כחולות או התעלפות.'
),

-- =====================================================
-- DIGESTIVE SYMPTOMS
-- =====================================================
(
    'Nausea', 'Übelkeit', 'בחילה',
    'digestive',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Food poisoning', 'Motion sickness', 'Pregnancy', 'Medications', 'Migraine', 'Anxiety', 'Viral gastroenteritis'],
    ARRAY['Lebensmittelvergiftung', 'Reisekrankheit', 'Schwangerschaft', 'Medikamente', 'Migräne', 'Angst', 'Virale Gastroenteritis'],
    ARRAY['הרעלת מזון', 'מחלת תנועה', 'הריון', 'תרופות', 'מיגרנה', 'חרדה', 'דלקת קיבה נגיפית'],
    'See a doctor if nausea lasts more than a few days, is accompanied by severe vomiting, blood in vomit, severe abdominal pain, or signs of dehydration.',
    'Suchen Sie einen Arzt auf, wenn die Übelkeit länger als einige Tage anhält, von starkem Erbrechen, Blut im Erbrochenen, starken Bauchschmerzen oder Anzeichen von Dehydrierung begleitet wird.',
    'פנו לרופא אם הבחילה נמשכת יותר מכמה ימים, מלווה בהקאות חמורות, דם בהקאות, כאב בטן חמור או סימני התייבשות.'
),
(
    'Vomiting', 'Erbrechen', 'הקאות',
    'digestive',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Gastroenteritis', 'Food poisoning', 'Pregnancy', 'Migraine', 'Medications', 'Concussion', 'Appendicitis'],
    ARRAY['Gastroenteritis', 'Lebensmittelvergiftung', 'Schwangerschaft', 'Migräne', 'Medikamente', 'Gehirnerschütterung', 'Blinddarmentzündung'],
    ARRAY['דלקת קיבה ומעיים', 'הרעלת מזון', 'הריון', 'מיגרנה', 'תרופות', 'זעזוע מוח', 'דלקת תוספתן'],
    'Seek immediate help if vomiting blood, severe abdominal pain, signs of dehydration, confusion, or vomiting after head injury.',
    'Suchen Sie sofort Hilfe bei Bluterbrechen, starken Bauchschmerzen, Anzeichen von Dehydrierung, Verwirrung oder Erbrechen nach Kopfverletzung.',
    'פנו לעזרה מיידית בהקאות דם, כאב בטן חמור, סימני התייבשות, בלבול או הקאות אחרי פגיעת ראש.'
),
(
    'Diarrhea', 'Durchfall', 'שלשול',
    'digestive',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Viral infection', 'Food poisoning', 'Antibiotics', 'IBS', 'Food intolerance', 'Stress', 'Travelers diarrhea'],
    ARRAY['Virusinfektion', 'Lebensmittelvergiftung', 'Antibiotika', 'Reizdarmsyndrom', 'Nahrungsmittelunverträglichkeit', 'Stress', 'Reisedurchfall'],
    ARRAY['זיהום נגיפי', 'הרעלת מזון', 'אנטיביוטיקה', 'תסמונת המעי הרגיז', 'אי סבילות למזון', 'לחץ', 'שלשול מטיילים'],
    'See a doctor if diarrhea lasts more than 2 days, bloody or black stools, severe abdominal pain, signs of dehydration, or high fever.',
    'Suchen Sie einen Arzt auf, wenn Durchfall länger als 2 Tage anhält, blutiger oder schwarzer Stuhl, starke Bauchschmerzen, Anzeichen von Dehydrierung oder hohes Fieber.',
    'פנו לרופא אם שלשול נמשך יותר מיומיים, צואה דמית או שחורה, כאב בטן חמור, סימני התייבשות או חום גבוה.'
),
(
    'Constipation', 'Verstopfung', 'עצירות',
    'digestive',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Low fiber diet', 'Dehydration', 'Lack of exercise', 'Medications', 'Ignoring urge', 'IBS', 'Hypothyroidism'],
    ARRAY['Ballaststoffarme Ernährung', 'Dehydrierung', 'Bewegungsmangel', 'Medikamente', 'Unterdrückung des Stuhldrangs', 'Reizdarmsyndrom', 'Schilddrüsenunterfunktion'],
    ARRAY['תזונה דלת סיבים', 'התייבשות', 'חוסר פעילות גופנית', 'תרופות', 'התעלמות מדחף', 'תסמונת המעי הרגיז', 'תת-פעילות בלוטת התריס'],
    'See a doctor if constipation is new and unexplained, lasts more than 3 weeks, is accompanied by blood, severe pain, or unexplained weight loss.',
    'Suchen Sie einen Arzt auf, wenn Verstopfung neu und unerklärlich ist, länger als 3 Wochen anhält, von Blut, starken Schmerzen oder unerklärlichem Gewichtsverlust begleitet wird.',
    'פנו לרופא אם העצירות חדשה ולא מוסברת, נמשכת יותר מ-3 שבועות, מלווה בדם, כאב חמור או ירידה לא מוסברת במשקל.'
),
(
    'Bloating', 'Blähungen', 'נפיחות בטנית',
    'digestive',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Overeating', 'Gas', 'Constipation', 'Food intolerance', 'IBS', 'Swallowing air', 'Menstruation'],
    ARRAY['Überessen', 'Blähungen', 'Verstopfung', 'Nahrungsmittelunverträglichkeit', 'Reizdarmsyndrom', 'Luftschlucken', 'Menstruation'],
    ARRAY['אכילת יתר', 'גזים', 'עצירות', 'אי סבילות למזון', 'תסמונת המעי הרגיז', 'בליעת אוויר', 'מחזור'],
    'See a doctor if bloating is persistent, accompanied by severe pain, unexplained weight loss, blood in stool, or fever.',
    'Suchen Sie einen Arzt auf, wenn Blähungen anhaltend sind, von starken Schmerzen, unerklärlichem Gewichtsverlust, Blut im Stuhl oder Fieber begleitet werden.',
    'פנו לרופא אם הנפיחות מתמשכת, מלווה בכאב חמור, ירידה לא מוסברת במשקל, דם בצואה או חום.'
),
(
    'Acid Reflux', 'Reflux', 'ריפלוקס חומצי',
    'digestive',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Eating habits', 'Obesity', 'Pregnancy', 'Hiatal hernia', 'Certain foods', 'Alcohol', 'Smoking'],
    ARRAY['Essgewohnheiten', 'Übergewicht', 'Schwangerschaft', 'Hiatushernie', 'Bestimmte Lebensmittel', 'Alkohol', 'Rauchen'],
    ARRAY['הרגלי אכילה', 'השמנה', 'הריון', 'בקע סרעפתי', 'מזונות מסוימים', 'אלכוהול', 'עישון'],
    'See a doctor if reflux occurs more than twice weekly, interferes with sleep, or is accompanied by difficulty swallowing or unintended weight loss.',
    'Suchen Sie einen Arzt auf, wenn Reflux mehr als zweimal wöchentlich auftritt, den Schlaf stört oder von Schluckbeschwerden oder unbeabsichtigtem Gewichtsverlust begleitet wird.',
    'פנו לרופא אם ריפלוקס מתרחש יותר מפעמיים בשבוע, מפריע לשינה, או מלווה בקושי בבליעה או ירידה לא מכוונת במשקל.'
),

-- =====================================================
-- SKIN SYMPTOMS
-- =====================================================
(
    'Itching', 'Juckreiz', 'גרד',
    'skin',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Dry skin', 'Eczema', 'Allergic reaction', 'Insect bites', 'Medication reaction', 'Liver disease', 'Pregnancy'],
    ARRAY['Trockene Haut', 'Ekzem', 'Allergische Reaktion', 'Insektenstiche', 'Medikamentenreaktion', 'Lebererkrankung', 'Schwangerschaft'],
    ARRAY['עור יבש', 'אקזמה', 'תגובה אלרגית', 'עקיצות חרקים', 'תגובה לתרופות', 'מחלת כבד', 'הריון'],
    'See a doctor if itching is severe, persistent, affects whole body, is accompanied by jaundice, weight loss, or visible skin changes.',
    'Suchen Sie einen Arzt auf, wenn der Juckreiz stark, anhaltend ist, den ganzen Körper betrifft, von Gelbsucht, Gewichtsverlust oder sichtbaren Hautveränderungen begleitet wird.',
    'פנו לרופא אם הגרד חמור, מתמשך, משפיע על כל הגוף, מלווה בצהבת, ירידה במשקל או שינויים נראים לעין בעור.'
),
(
    'Rash', 'Hautausschlag', 'פריחה',
    'skin',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Allergic reaction', 'Viral infection', 'Eczema', 'Psoriasis', 'Contact dermatitis', 'Heat rash', 'Medication'],
    ARRAY['Allergische Reaktion', 'Virusinfektion', 'Ekzem', 'Psoriasis', 'Kontaktdermatitis', 'Hitzeausschlag', 'Medikament'],
    ARRAY['תגובה אלרגית', 'זיהום נגיפי', 'אקזמה', 'פסוריאזיס', 'דרמטיטיס מגע', 'פריחת חום', 'תרופה'],
    'Seek immediate help if rash is rapidly spreading, accompanied by fever, difficulty breathing, or swelling of face/throat.',
    'Suchen Sie sofort Hilfe, wenn sich der Ausschlag schnell ausbreitet, von Fieber, Atembeschwerden oder Schwellung von Gesicht/Hals begleitet wird.',
    'פנו לעזרה מיידית אם הפריחה מתפשטת במהירות, מלווה בחום, קושי בנשימה או נפיחות בפנים/גרון.'
),
(
    'Dry Skin', 'Trockene Haut', 'עור יבש',
    'skin',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Cold weather', 'Low humidity', 'Over-washing', 'Aging', 'Eczema', 'Psoriasis', 'Thyroid problems'],
    ARRAY['Kaltes Wetter', 'Niedrige Luftfeuchtigkeit', 'Übermäßiges Waschen', 'Altern', 'Ekzem', 'Psoriasis', 'Schilddrüsenprobleme'],
    ARRAY['מזג אוויר קר', 'לחות נמוכה', 'שטיפה מוגזמת', 'הזדקנות', 'אקזמה', 'פסוריאזיס', 'בעיות בלוטת התריס'],
    'See a doctor if dry skin is severe, cracking and bleeding, not improving with moisturizers, or affecting large areas.',
    'Suchen Sie einen Arzt auf, wenn trockene Haut stark ist, rissig und blutet, sich mit Feuchtigkeitscremes nicht verbessert oder große Bereiche betrifft.',
    'פנו לרופא אם עור יבש חמור, סדוק ומדמם, לא משתפר עם קרמי לחות, או משפיע על אזורים גדולים.'
),
(
    'Acne', 'Akne', 'אקנה',
    'skin',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Hormones', 'Bacteria', 'Excess oil', 'Dead skin cells', 'Diet', 'Stress', 'Medications'],
    ARRAY['Hormone', 'Bakterien', 'Überschüssiges Öl', 'Abgestorbene Hautzellen', 'Ernährung', 'Stress', 'Medikamente'],
    ARRAY['הורמונים', 'חיידקים', 'שומן עודף', 'תאי עור מתים', 'תזונה', 'לחץ', 'תרופות'],
    'See a doctor if acne is severe, leaving scars, not responding to OTC treatments, or affecting your mental health.',
    'Suchen Sie einen Arzt auf, wenn Akne schwer ist, Narben hinterlässt, nicht auf OTC-Behandlungen anspricht oder Ihre psychische Gesundheit beeinträchtigt.',
    'פנו לרופא אם האקנה חמורה, משאירה צלקות, לא מגיבה לטיפולים ללא מרשם, או משפיעה על בריאותכם הנפשית.'
),
(
    'Minor Burns', 'Leichte Verbrennungen', 'כוויות קלות',
    'skin',
    ARRAY['mild', 'moderate'],
    ARRAY['Hot liquids', 'Steam', 'Hot surfaces', 'Sun exposure', 'Friction', 'Chemicals', 'Electricity'],
    ARRAY['Heiße Flüssigkeiten', 'Dampf', 'Heiße Oberflächen', 'Sonneneinstrahlung', 'Reibung', 'Chemikalien', 'Elektrizität'],
    ARRAY['נוזלים חמים', 'קיטור', 'משטחים חמים', 'חשיפה לשמש', 'חיכוך', 'כימיקלים', 'חשמל'],
    'Seek immediate help for burns larger than palm, on face/hands/feet/genitals, deep burns, or chemical/electrical burns.',
    'Suchen Sie sofort Hilfe bei Verbrennungen größer als die Handfläche, im Gesicht/an Händen/Füßen/Genitalien, tiefen Verbrennungen oder chemischen/elektrischen Verbrennungen.',
    'פנו לעזרה מיידית לכוויות גדולות מכף יד, בפנים/ידיים/רגליים/איברי מין, כוויות עמוקות, או כוויות כימיות/חשמליות.'
),

-- =====================================================
-- ALLERGY SYMPTOMS
-- =====================================================
(
    'Hay Fever', 'Heuschnupfen', 'קדחת השחת',
    'immune',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Pollen', 'Grass', 'Trees', 'Weeds', 'Mold spores', 'Climate change effects'],
    ARRAY['Pollen', 'Gras', 'Bäume', 'Unkraut', 'Schimmelsporen', 'Klimawandelauswirkungen'],
    ARRAY['אבקה', 'דשא', 'עצים', 'עשבים', 'נבגי עובש', 'השפעות שינויי אקלים'],
    'See a doctor if symptoms significantly affect quality of life, OTC medications dont help, or you develop asthma symptoms.',
    'Suchen Sie einen Arzt auf, wenn die Symptome die Lebensqualität erheblich beeinträchtigen, OTC-Medikamente nicht helfen oder Sie Asthma-Symptome entwickeln.',
    'פנו לרופא אם התסמינים משפיעים משמעותית על איכות החיים, תרופות ללא מרשם לא עוזרות, או אתם מפתחים תסמיני אסתמה.'
),
(
    'Hives', 'Nesselsucht', 'אורטיקריה',
    'immune',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Allergic reaction', 'Medication', 'Food', 'Insect stings', 'Infections', 'Stress', 'Temperature extremes'],
    ARRAY['Allergische Reaktion', 'Medikament', 'Nahrungsmittel', 'Insektenstiche', 'Infektionen', 'Stress', 'Extreme Temperaturen'],
    ARRAY['תגובה אלרגית', 'תרופה', 'מזון', 'עקיצות חרקים', 'זיהומים', 'לחץ', 'קיצוניות טמפרטורות'],
    'Seek immediate help if hives are accompanied by difficulty breathing, swelling of lips/tongue/throat, dizziness, or rapid heartbeat.',
    'Suchen Sie sofort Hilfe, wenn Nesselsucht von Atembeschwerden, Schwellung der Lippen/Zunge/des Halses, Schwindel oder schnellem Herzschlag begleitet wird.',
    'פנו לעזרה מיידית אם האורטיקריה מלווה בקושי בנשימה, נפיחות בשפתיים/לשון/גרון, סחרחורת או דופק מהיר.'
),

-- =====================================================
-- GENERAL/SYSTEMIC SYMPTOMS
-- =====================================================
(
    'Fever', 'Fieber', 'חום',
    'general',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Infection', 'Inflammatory conditions', 'Heat exhaustion', 'Medications', 'Vaccinations', 'Autoimmune diseases'],
    ARRAY['Infektion', 'Entzündliche Erkrankungen', 'Hitzeerschöpfung', 'Medikamente', 'Impfungen', 'Autoimmunerkrankungen'],
    ARRAY['זיהום', 'מצבים דלקתיים', 'שחיקת חום', 'תרופות', 'חיסונים', 'מחלות אוטואימוניות'],
    'Seek immediate help for fever above 39.4°C (103°F), fever lasting more than 3 days, or fever with severe headache, stiff neck, confusion, or rash.',
    'Suchen Sie sofort Hilfe bei Fieber über 39,4°C, Fieber länger als 3 Tage oder Fieber mit starken Kopfschmerzen, steifem Nacken, Verwirrung oder Hautausschlag.',
    'פנו לעזרה מיידית לחום מעל 39.4 מעלות, חום הנמשך יותר מ-3 ימים, או חום עם כאב ראש חמור, צוואר נוקשה, בלבול או פריחה.'
),
(
    'General Fatigue', 'Allgemeine Müdigkeit', 'עייפות כללית',
    'general',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Lack of sleep', 'Stress', 'Poor diet', 'Anemia', 'Depression', 'Thyroid disorders', 'Diabetes'],
    ARRAY['Schlafmangel', 'Stress', 'Schlechte Ernährung', 'Anämie', 'Depression', 'Schilddrüsenstörungen', 'Diabetes'],
    ARRAY['חוסר שינה', 'לחץ', 'תזונה לקויה', 'אנמיה', 'דיכאון', 'הפרעות בבלוטת התריס', 'סוכרת'],
    'See a doctor if fatigue persists despite adequate rest, is accompanied by unexplained weight loss, fever, or other symptoms.',
    'Suchen Sie einen Arzt auf, wenn Müdigkeit trotz ausreichender Ruhe anhält, von unerklärlichem Gewichtsverlust, Fieber oder anderen Symptomen begleitet wird.',
    'פנו לרופא אם עייפות נמשכת למרות מנוחה מספקת, מלווה בירידה לא מוסברת במשקל, חום או תסמינים אחרים.'
),
(
    'Dizziness', 'Schwindel', 'סחרחורת',
    'general',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Inner ear problems', 'Low blood pressure', 'Dehydration', 'Anemia', 'Medications', 'Anxiety', 'Low blood sugar'],
    ARRAY['Innenohrprobleme', 'Niedriger Blutdruck', 'Dehydrierung', 'Anämie', 'Medikamente', 'Angst', 'Niedriger Blutzucker'],
    ARRAY['בעיות באוזן הפנימית', 'לחץ דם נמוך', 'התייבשות', 'אנמיה', 'תרופות', 'חרדה', 'סוכר נמוך בדם'],
    'Seek immediate help if dizziness is accompanied by chest pain, severe headache, fainting, numbness, difficulty speaking, or vision problems.',
    'Suchen Sie sofort Hilfe, wenn Schwindel von Brustschmerzen, starken Kopfschmerzen, Ohnmacht, Taubheit, Sprachschwierigkeiten oder Sehproblemen begleitet wird.',
    'פנו לעזרה מיידית אם סחרחורת מלווה בכאב בחזה, כאב ראש חמור, התעלפות, חוסר תחושה, קושי בדיבור או בעיות ראייה.'
),

-- =====================================================
-- SLEEP SYMPTOMS
-- =====================================================
(
    'Difficulty Falling Asleep', 'Einschlafstörungen', 'קושי להירדם',
    'sleep',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Stress', 'Caffeine', 'Screen time', 'Irregular schedule', 'Anxiety', 'Depression', 'Pain'],
    ARRAY['Stress', 'Koffein', 'Bildschirmzeit', 'Unregelmäßiger Zeitplan', 'Angst', 'Depression', 'Schmerzen'],
    ARRAY['לחץ', 'קפאין', 'זמן מסך', 'לוח זמנים לא סדיר', 'חרדה', 'דיכאון', 'כאב'],
    'See a doctor if sleep problems persist for more than a few weeks, significantly affect daily life, or are accompanied by other symptoms.',
    'Suchen Sie einen Arzt auf, wenn Schlafprobleme länger als einige Wochen anhalten, das tägliche Leben erheblich beeinträchtigen oder von anderen Symptomen begleitet werden.',
    'פנו לרופא אם בעיות שינה נמשכות יותר מכמה שבועות, משפיעות משמעותית על החיים היומיומיים, או מלווות בתסמינים אחרים.'
),
(
    'Waking Up Frequently', 'Häufiges Aufwachen', 'התעוררות תכופה',
    'sleep',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Sleep apnea', 'Stress', 'Bladder issues', 'Pain', 'Alcohol', 'Medications', 'Environmental factors'],
    ARRAY['Schlafapnoe', 'Stress', 'Blasenprobleme', 'Schmerzen', 'Alkohol', 'Medikamente', 'Umweltfaktoren'],
    ARRAY['דום נשימה בשינה', 'לחץ', 'בעיות בשלפוחית', 'כאב', 'אלכוהול', 'תרופות', 'גורמים סביבתיים'],
    'See a doctor if waking is accompanied by gasping, snoring, or you feel unrefreshed despite enough sleep time.',
    'Suchen Sie einen Arzt auf, wenn das Aufwachen von Luftschnappen, Schnarchen begleitet wird oder Sie sich trotz ausreichender Schlafzeit nicht erholt fühlen.',
    'פנו לרופא אם ההתעוררות מלווה בהתנשמות, נחירות, או אתם מרגישים לא רעננים למרות מספיק שעות שינה.'
),

-- =====================================================
-- EYE SYMPTOMS
-- =====================================================
(
    'Dry Eyes', 'Trockene Augen', 'עיניים יבשות',
    'eye',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Screen use', 'Aging', 'Contact lenses', 'Medications', 'Dry environment', 'Wind', 'Autoimmune diseases'],
    ARRAY['Bildschirmnutzung', 'Altern', 'Kontaktlinsen', 'Medikamente', 'Trockene Umgebung', 'Wind', 'Autoimmunerkrankungen'],
    ARRAY['שימוש במסכים', 'הזדקנות', 'עדשות מגע', 'תרופות', 'סביבה יבשה', 'רוח', 'מחלות אוטואימוניות'],
    'See a doctor if dry eyes persist despite artificial tears, are accompanied by pain, redness, or vision changes.',
    'Suchen Sie einen Arzt auf, wenn trockene Augen trotz künstlicher Tränen anhalten, von Schmerzen, Rötung oder Sehveränderungen begleitet werden.',
    'פנו לרופא אם עיניים יבשות נמשכות למרות דמעות מלאכותיות, מלוות בכאב, אדמומיות או שינויים בראייה.'
),
(
    'Red Eyes', 'Rote Augen', 'עיניים אדומות',
    'eye',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Conjunctivitis', 'Allergies', 'Dry eyes', 'Irritants', 'Contact lens problems', 'Eye strain', 'Subconjunctival hemorrhage'],
    ARRAY['Bindehautentzündung', 'Allergien', 'Trockene Augen', 'Reizstoffe', 'Kontaktlinsenprobleme', 'Augenbelastung', 'Subkonjunktivale Blutung'],
    ARRAY['דלקת עיניים', 'אלרגיות', 'עיניים יבשות', 'חומרים מגרים', 'בעיות עדשות מגע', 'מאמץ עיניים', 'דימום תת-לחמתי'],
    'See a doctor urgently if red eye is accompanied by severe pain, vision loss, sensitivity to light, or recent eye injury.',
    'Suchen Sie dringend einen Arzt auf, wenn rote Augen von starken Schmerzen, Sehverlust, Lichtempfindlichkeit oder kürzlicher Augenverletzung begleitet werden.',
    'פנו לרופא בדחיפות אם עיניים אדומות מלוות בכאב חמור, אובדן ראייה, רגישות לאור או פציעת עין לאחרונה.'
),
(
    'Itchy Eyes', 'Juckende Augen', 'גרד בעיניים',
    'eye',
    ARRAY['mild', 'moderate', 'severe'],
    ARRAY['Allergies', 'Dry eyes', 'Contact lens irritation', 'Eye infection', 'Blepharitis', 'Foreign body'],
    ARRAY['Allergien', 'Trockene Augen', 'Kontaktlinsenreizung', 'Augeninfektion', 'Blepharitis', 'Fremdkörper'],
    ARRAY['אלרגיות', 'עיניים יבשות', 'גירוי מעדשות מגע', 'זיהום עיניים', 'דלקת עפעפיים', 'גוף זר'],
    'See a doctor if itching is severe, accompanied by discharge, pain, vision changes, or not responding to allergy drops.',
    'Suchen Sie einen Arzt auf, wenn der Juckreiz stark ist, von Ausfluss, Schmerzen, Sehveränderungen begleitet wird oder nicht auf Allergietropfen anspricht.',
    'פנו לרופא אם הגרד חמור, מלווה בהפרשה, כאב, שינויים בראייה, או לא מגיב לטיפות אלרגיה.'
)

ON CONFLICT (name_en) DO NOTHING;
