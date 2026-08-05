-- =====================================================
-- MEDICATIONS: Cold & Flu (Erkältung & Grippe)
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

-- Wick MediNait
(
    'Night Cold & Flu Relief', 'Wick MediNait', 'תרופת לילה להצטננות ושפעת',
    'Paracetamol, Dextromethorphan, Doxylamine, Ephedrine', 'Paracetamol, Dextromethorphan, Doxylamin, Ephedrin', 'פרצטמול, דקסטרומתורפן, דוקסילמין, אפדרין',
    500, 'syrup', 'cold_flu',
    'Take 30ml at bedtime. Do not take more than once in 24 hours.',
    'Nehmen Sie 30ml vor dem Schlafengehen. Nicht mehr als einmal in 24 Stunden einnehmen.',
    'קחו 30 מ"ל לפני השינה. אל תקחו יותר מפעם אחת ב-24 שעות.',
    'Nighttime multi-symptom cold relief. Helps you rest.',
    'Nächtliche Linderung mehrerer Erkältungssymptome. Hilft beim Ausruhen.',
    'הקלה לילית ממספר תסמיני הצטננות. עוזר לנוח.',
    'Take at bedtime only. May cause next-day drowsiness.',
    'Nur zur Schlafenszeit einnehmen. Kann am nächsten Tag Schläfrigkeit verursachen.',
    'קחו רק לפני השינה. עלול לגרום לנמנום למחרת.',
    false, true, 80, 12.99,
    ARRAY['Do not drive after taking', 'Do not combine with alcohol', 'Not for children under 16'],
    ARRAY['Drowsiness', 'Dry mouth', 'Dizziness'],
    ARRAY['cold', 'flu', 'night cold', 'cough at night', 'runny nose', 'fever', 'body aches'],
    16, '30ml'
),

-- Wick DayMed
(
    'Day Cold & Flu Relief', 'Wick DayMed', 'תרופת יום להצטננות ושפעת',
    'Paracetamol, Phenylephrine, Guaifenesin', 'Paracetamol, Phenylephrin, Guaifenesin', 'פרצטמול, פנילאפרין, גואיפנזין',
    500, 'capsule', 'cold_flu',
    'Take 2 capsules every 4-6 hours. Maximum 8 capsules per day.',
    'Nehmen Sie 2 Kapseln alle 4-6 Stunden. Maximal 8 Kapseln pro Tag.',
    'קחו 2 כמוסות כל 4-6 שעות. מקסימום 8 כמוסות ליום.',
    'Non-drowsy daytime cold relief with decongestant.',
    'Nicht müde machende Erkältungslinderung für den Tag mit abschwellender Wirkung.',
    'הקלה מהצטננות ביום ללא נמנום עם מפחית גודש.',
    'Can be taken with or without food. Drink plenty of fluids.',
    'Kann mit oder ohne Nahrung eingenommen werden. Viel Flüssigkeit trinken.',
    'ניתן לקחת עם או בלי אוכל. שתו הרבה נוזלים.',
    false, true, 100, 10.99,
    ARRAY['May increase blood pressure', 'Avoid with MAO inhibitors', 'Check with doctor if you have heart problems'],
    ARRAY['Nervousness', 'Insomnia', 'Increased heart rate'],
    ARRAY['cold', 'flu', 'daytime cold', 'congestion', 'sinus pressure', 'headache', 'fever'],
    12, '8 capsules'
),

-- Aspirin Complex
(
    'Aspirin Complex', 'Aspirin Complex', 'אספירין קומפלקס',
    'Acetylsalicylic acid, Pseudoephedrine', 'Acetylsalicylsäure, Pseudoephedrin', 'חומצה אצטילסליצילית, פסאודואפדרין',
    500, 'powder', 'cold_flu',
    'Dissolve 1 sachet in water every 6 hours. Maximum 4 sachets per day.',
    'Lösen Sie 1 Beutel in Wasser alle 6 Stunden auf. Maximal 4 Beutel pro Tag.',
    'המיסו שקית אחת במים כל 6 שעות. מקסימום 4 שקיות ליום.',
    'Combination for cold symptoms with decongestant effect.',
    'Kombination für Erkältungssymptome mit abschwellender Wirkung.',
    'שילוב לתסמיני הצטננות עם השפעה מפחיתת גודש.',
    'Dissolve completely before drinking. Take with food if stomach upset.',
    'Vor dem Trinken vollständig auflösen. Bei Magenbeschwerden mit Nahrung einnehmen.',
    'המיסו לחלוטין לפני השתייה. קחו עם אוכל אם יש אי נוחות בקיבה.',
    false, true, 90, 11.49,
    ARRAY['Not for children under 16', 'Contains aspirin - avoid with blood thinners', 'May increase blood pressure'],
    ARRAY['Stomach irritation', 'Nervousness', 'Increased heart rate'],
    ARRAY['cold', 'flu', 'sinus congestion', 'headache', 'body aches', 'fever'],
    16, '4 sachets'
),

-- Hustenstiller (Dextromethorphan)
(
    'Cough Suppressant DM 15mg', 'Hustenstiller DM 15mg', 'מדכא שיעול DM 15 מ"ג',
    'Dextromethorphan hydrobromide', 'Dextromethorphanhydrobromid', 'דקסטרומתורפן הידרוברומיד',
    15, 'capsule', 'cold_flu',
    'Take 1-2 capsules every 4 hours. Maximum 8 capsules per day.',
    'Nehmen Sie 1-2 Kapseln alle 4 Stunden. Maximal 8 Kapseln pro Tag.',
    'קחו 1-2 כמוסות כל 4 שעות. מקסימום 8 כמוסות ליום.',
    'Cough suppressant for dry, non-productive cough.',
    'Hustenstiller für trockenen, nicht produktiven Husten.',
    'מדכא שיעול לשיעול יבש ולא פרודוקטיבי.',
    'Do not use for productive cough with mucus.',
    'Nicht bei produktivem Husten mit Schleim anwenden.',
    'אל תשתמשו לשיעול פרודוקטיבי עם ליחה.',
    false, true, 120, 7.99,
    ARRAY['Do not use with MAO inhibitors', 'May cause drowsiness', 'Not for children under 6'],
    ARRAY['Drowsiness', 'Dizziness', 'Nausea'],
    ARRAY['dry cough', 'cough', 'tickly cough', 'night cough', 'cold cough'],
    6, '120mg'
),

-- Schleimlöser (Acetylcystein)
(
    'ACC 600mg Effervescent', 'ACC akut 600mg Brausetabletten', 'ACC 600 מ"ג טבליות תוססות',
    'Acetylcysteine', 'Acetylcystein', 'אצטילציסטאין',
    600, 'tablet', 'cold_flu',
    'Dissolve 1 tablet in water once daily.',
    'Lösen Sie 1 Tablette einmal täglich in Wasser auf.',
    'המיסו טבליה אחת במים פעם ביום.',
    'Mucolytic agent to thin and loosen mucus in respiratory tract.',
    'Schleimlöser zum Verdünnen und Lösen von Schleim in den Atemwegen.',
    'סוכן מפרק ליחה לדילול ושחרור ליחה בדרכי הנשימה.',
    'Drink plenty of fluids. Best taken in morning.',
    'Viel Flüssigkeit trinken. Am besten morgens einnehmen.',
    'שתו הרבה נוזלים. עדיף לקחת בבוקר.',
    false, true, 150, 9.49,
    ARRAY['Do not use with cough suppressants', 'May increase bronchial secretions initially'],
    ARRAY['Nausea', 'Vomiting', 'Diarrhea', 'Rash (rare)'],
    ARRAY['mucus', 'phlegm', 'productive cough', 'chest congestion', 'bronchitis', 'COPD'],
    14, '600mg'
),

-- Ambroxol
(
    'Ambroxol 30mg', 'Ambroxol 30mg', 'אמברוקסול 30 מ"ג',
    'Ambroxol hydrochloride', 'Ambroxolhydrochlorid', 'אמברוקסול הידרוכלוריד',
    30, 'tablet', 'cold_flu',
    'Take 1 tablet 3 times daily.',
    'Nehmen Sie 1 Tablette 3 mal täglich ein.',
    'קחו טבליה אחת 3 פעמים ביום.',
    'Expectorant that helps thin mucus and make coughing easier.',
    'Schleimlöser, der hilft, Schleim zu verdünnen und das Abhusten zu erleichtern.',
    'מפרק ליחה שעוזר לדלל ליחה ולהקל על השיעול.',
    'Take with plenty of water. Can be taken with or without food.',
    'Mit viel Wasser einnehmen. Kann mit oder ohne Nahrung eingenommen werden.',
    'קחו עם הרבה מים. ניתן לקחת עם או בלי אוכל.',
    false, true, 180, 6.99,
    ARRAY['May increase bronchial secretions initially', 'Consult doctor if symptoms persist beyond 5 days'],
    ARRAY['Nausea', 'Taste disturbance', 'Dry mouth'],
    ARRAY['cough', 'mucus', 'chest congestion', 'bronchitis', 'productive cough'],
    6, '90mg'
),

-- Ambroxol Sirup für Kinder
(
    'Ambroxol Children Syrup 15mg/5ml', 'Ambroxol Kindersaft 15mg/5ml', 'סירופ אמברוקסול לילדים 15מ"ג/5מ"ל',
    'Ambroxol hydrochloride', 'Ambroxolhydrochlorid', 'אמברוקסול הידרוכלוריד',
    15, 'syrup', 'cold_flu',
    'Children 2-5 years: 2.5ml 3x daily. 6-12 years: 5ml 3x daily.',
    'Kinder 2-5 Jahre: 2,5ml 3x täglich. 6-12 Jahre: 5ml 3x täglich.',
    'ילדים 2-5 שנים: 2.5 מ"ל 3 פעמים ביום. 6-12 שנים: 5 מ"ל 3 פעמים ביום.',
    'Berry-flavored expectorant syrup for children.',
    'Schleimlösender Sirup mit Beerengeschmack für Kinder.',
    'סירופ מפרק ליחה בטעם פירות יער לילדים.',
    'Use measuring cup provided. Store in refrigerator after opening.',
    'Beiliegenden Messbecher verwenden. Nach dem Öffnen im Kühlschrank aufbewahren.',
    'השתמשו בכוס המדידה המצורפת. אחסנו במקרר לאחר הפתיחה.',
    false, true, 60, 8.49,
    ARRAY['Not for children under 2 years', 'Consult doctor if symptoms persist'],
    ARRAY['Nausea', 'Vomiting (rare)'],
    ARRAY['children cough', 'mucus', 'chest congestion', 'bronchitis child'],
    2, 'Based on age'
),

-- Sinupret
(
    'Sinupret Extract', 'Sinupret extract', 'סינופרט תמצית',
    'Gentian root, Primula flower, Sorrel herb, Elder flower, Verbena herb', 'Enzianwurzel, Schlüsselblumenblüten, Sauerampferkraut, Holunderblüten, Eisenkraut', 'שורש גנציאנה, פרח פרימולה, עשב חומעה, פרח סמבוק, עשב ורבנה',
    NULL, 'tablet', 'cold_flu',
    'Take 1 tablet 3 times daily.',
    'Nehmen Sie 1 Tablette 3 mal täglich ein.',
    'קחו טבליה אחת 3 פעמים ביום.',
    'Herbal combination for sinusitis and bronchitis symptoms.',
    'Pflanzliche Kombination für Sinusitis- und Bronchitis-Symptome.',
    'שילוב צמחי לתסמיני סינוסיטיס וברונכיטיס.',
    'Swallow whole with liquid. Do not chew.',
    'Ganz mit Flüssigkeit schlucken. Nicht kauen.',
    'בלעו שלם עם נוזל. אל תלעסו.',
    false, true, 100, 15.99,
    ARRAY['May cause stomach upset', 'Contains lactose'],
    ARRAY['Stomach upset', 'Nausea', 'Allergic reactions (rare)'],
    ARRAY['sinusitis', 'sinus infection', 'bronchitis', 'nasal congestion', 'thick mucus'],
    12, '3 tablets'
),

-- Xylometazolin Nasenspray
(
    'Xylometazoline Nasal Spray 0.1%', 'Xylometazolin Nasenspray 0,1%', 'תרסיס אף קסילומטאזולין 0.1%',
    'Xylometazoline hydrochloride', 'Xylometazolinhydrochlorid', 'קסילומטאזולין הידרוכלוריד',
    1, 'nasal_spray', 'cold_flu',
    'Spray 1 spray in each nostril 2-3 times daily.',
    'Sprühen Sie 1 Sprühstoß in jedes Nasenloch 2-3 mal täglich.',
    'התזו התזה אחת בכל נחיר 2-3 פעמים ביום.',
    'Fast-acting nasal decongestant for blocked nose.',
    'Schnell wirkendes abschwellendes Nasenspray bei verstopfter Nase.',
    'מפחית גודש אף מהיר פעולה לאף סתום.',
    'Clear nose before use. Do not use for more than 7 days.',
    'Nase vor Gebrauch reinigen. Nicht länger als 7 Tage anwenden.',
    'נקו את האף לפני השימוש. אל תשתמשו יותר מ-7 ימים.',
    false, true, 200, 5.49,
    ARRAY['Do not use for more than 7 consecutive days', 'Rebound congestion with overuse', 'Not for children under 6'],
    ARRAY['Burning sensation', 'Dry nose', 'Sneezing'],
    ARRAY['blocked nose', 'stuffy nose', 'nasal congestion', 'cold', 'sinusitis', 'rhinitis'],
    6, '3 sprays per nostril per day'
),

-- Xylometazolin Kinderdosis
(
    'Xylometazoline Nasal Spray 0.05% Children', 'Xylometazolin Nasenspray 0,05% Kinder', 'תרסיס אף קסילומטאזולין 0.05% לילדים',
    'Xylometazoline hydrochloride', 'Xylometazolinhydrochlorid', 'קסילומטאזולין הידרוכלוריד',
    0.5, 'nasal_spray', 'cold_flu',
    'Spray 1 spray in each nostril 1-2 times daily.',
    'Sprühen Sie 1 Sprühstoß in jedes Nasenloch 1-2 mal täglich.',
    'התזו התזה אחת בכל נחיר 1-2 פעמים ביום.',
    'Gentle nasal decongestant for children aged 2-6.',
    'Sanftes abschwellendes Nasenspray für Kinder von 2-6 Jahren.',
    'מפחית גודש אף עדין לילדים בגילאי 2-6.',
    'Do not use for more than 5-7 days.',
    'Nicht länger als 5-7 Tage anwenden.',
    'אל תשתמשו יותר מ-5-7 ימים.',
    false, true, 80, 6.49,
    ARRAY['For children 2-6 years only', 'Do not exceed recommended dose'],
    ARRAY['Burning sensation', 'Dry nose'],
    ARRAY['children blocked nose', 'children cold', 'stuffy nose children'],
    2, '2 sprays per nostril per day'
),

-- Meerwasser Nasenspray
(
    'Saline Nasal Spray', 'Meerwasser Nasenspray', 'תרסיס אף מי מלח',
    'Sodium chloride (sea water)', 'Natriumchlorid (Meerwasser)', 'נתרן כלורי (מי ים)',
    NULL, 'nasal_spray', 'cold_flu',
    'Spray 1-2 sprays in each nostril as needed.',
    'Sprühen Sie 1-2 Sprühstöße in jedes Nasenloch nach Bedarf.',
    'התזו 1-2 התזות בכל נחיר לפי הצורך.',
    'Natural isotonic sea water for nasal hygiene and moisture.',
    'Natürliches isotonisches Meerwasser für Nasenhygiene und Befeuchtung.',
    'מי ים איזוטוניים טבעיים להיגיינת האף ולחות.',
    'Safe for daily use. Can be used as often as needed.',
    'Sicher für den täglichen Gebrauch. Kann so oft wie nötig verwendet werden.',
    'בטוח לשימוש יומי. ניתן להשתמש כמה שצריך.',
    false, true, 250, 7.99,
    ARRAY['Natural product - no drug interactions', 'Safe for infants'],
    ARRAY['None known'],
    ARRAY['dry nose', 'nasal hygiene', 'nasal irrigation', 'allergies', 'prevention', 'moisturize'],
    0, 'No limit'
),

-- Hypertones Nasenspray
(
    'Hypertonic Saline Nasal Spray 2.2%', 'Hypertones Nasenspray 2,2%', 'תרסיס אף היפרטוני 2.2%',
    'Sodium chloride (hypertonic)', 'Natriumchlorid (hyperton)', 'נתרן כלורי (היפרטוני)',
    22, 'nasal_spray', 'cold_flu',
    'Spray 1-3 sprays in each nostril 2-3 times daily.',
    'Sprühen Sie 1-3 Sprühstöße in jedes Nasenloch 2-3 mal täglich.',
    'התזו 1-3 התזות בכל נחיר 2-3 פעמים ביום.',
    'Hypertonic solution for enhanced decongestion naturally.',
    'Hypertone Lösung für verstärkte natürliche Abschwellung.',
    'תמיסה היפרטונית להקלת גודש טבעית משופרת.',
    'May cause temporary stinging. This is normal.',
    'Kann vorübergehendes Stechen verursachen. Das ist normal.',
    'עלול לגרום לצריבה זמנית. זה נורמלי.',
    false, true, 100, 10.99,
    ARRAY['Natural decongestant', 'Safe for repeated use'],
    ARRAY['Temporary stinging', 'Sneezing'],
    ARRAY['blocked nose', 'sinus congestion', 'thick mucus', 'natural decongestant'],
    0, 'No limit'
),

-- Halstabletten
(
    'Sore Throat Lozenges Honey & Lemon', 'Halstabletten Honig & Zitrone', 'לכסניות לגרון כואב דבש ולימון',
    'Amylmetacresol, Dichlorobenzyl alcohol', 'Amylmetacresol, Dichlorbenzylalkohol', 'אמילמטאקרזול, דיכלורובנזיל אלכוהול',
    NULL, 'tablet', 'cold_flu',
    'Dissolve 1 lozenge slowly in mouth every 2-3 hours. Maximum 8 per day.',
    'Lutschen Sie 1 Tablette langsam alle 2-3 Stunden. Maximal 8 pro Tag.',
    'מיסו לכסנית אחת לאט בפה כל 2-3 שעות. מקסימום 8 ליום.',
    'Antiseptic lozenges for sore throat relief.',
    'Antiseptische Halstabletten zur Linderung von Halsschmerzen.',
    'לכסניות אנטיספטיות להקלה על כאב גרון.',
    'Let dissolve slowly in mouth. Do not chew or swallow whole.',
    'Langsam im Mund zergehen lassen. Nicht kauen oder ganz schlucken.',
    'תנו להמס לאט בפה. אל תלעסו או תבלעו שלם.',
    false, true, 200, 5.99,
    ARRAY['Contains sugar', 'Not for children under 6'],
    ARRAY['Mouth irritation (rare)', 'Tooth discoloration with prolonged use'],
    ARRAY['sore throat', 'throat pain', 'cold', 'pharyngitis', 'tonsillitis'],
    6, '8 lozenges'
),

-- Halsschmerzen Spray
(
    'Throat Spray Lidocaine', 'Halsspray mit Lidocain', 'תרסיס גרון עם לידוקאין',
    'Lidocaine hydrochloride, Cetylpyridinium chloride', 'Lidocainhydrochlorid, Cetylpyridiniumchlorid', 'לידוקאין הידרוכלוריד, צטילפירידיניום כלוריד',
    NULL, 'spray', 'cold_flu',
    'Spray 3-4 times directly onto throat every 3 hours. Maximum 6 times daily.',
    'Sprühen Sie 3-4 mal direkt auf den Hals alle 3 Stunden. Maximal 6 mal täglich.',
    'התזו 3-4 פעמים ישירות על הגרון כל 3 שעות. מקסימום 6 פעמים ביום.',
    'Numbing throat spray for rapid pain relief.',
    'Betäubendes Halsspray für schnelle Schmerzlinderung.',
    'תרסיס גרון מרדים להקלה מהירה על כאב.',
    'Direct spray to back of throat. Do not eat or drink for 30 minutes.',
    'Direkt auf den hinteren Rachenbereich sprühen. 30 Minuten nicht essen oder trinken.',
    'התזו ישירות לחלק האחורי של הגרון. אל תאכלו או תשתו במשך 30 דקות.',
    false, true, 80, 9.99,
    ARRAY['Do not exceed recommended dose', 'Not for children under 12'],
    ARRAY['Temporary numbness', 'Taste alteration'],
    ARRAY['sore throat', 'throat pain', 'difficulty swallowing', 'pharyngitis', 'tonsillitis'],
    12, '6 applications'
),

-- Pelargonium (Umckaloabo)
(
    'Pelargonium Root Extract', 'Umckaloabo Pelargonium-Extrakt', 'תמצית שורש פלרגוניום',
    'Pelargonium sidoides root extract', 'Pelargonium sidoides Wurzelextrakt', 'תמצית שורש פלרגוניום סידואידס',
    NULL, 'drops', 'cold_flu',
    'Adults: 30 drops 3 times daily. Children 6-12: 20 drops 3 times daily.',
    'Erwachsene: 30 Tropfen 3 mal täglich. Kinder 6-12: 20 Tropfen 3 mal täglich.',
    'מבוגרים: 30 טיפות 3 פעמים ביום. ילדים 6-12: 20 טיפות 3 פעמים ביום.',
    'Traditional herbal remedy for respiratory infections.',
    'Traditionelles pflanzliches Heilmittel für Atemwegsinfektionen.',
    'תרופה צמחית מסורתית לזיהומי דרכי נשימה.',
    'Dilute in water and drink. Take until symptoms improve.',
    'In Wasser verdünnen und trinken. Einnehmen bis zur Besserung der Symptome.',
    'מהלו במים ושתו. קחו עד שהתסמינים משתפרים.',
    false, true, 60, 14.99,
    ARRAY['May increase bleeding risk with anticoagulants', 'Discontinue 2 weeks before surgery'],
    ARRAY['Stomach upset', 'Gum bleeding (rare)'],
    ARRAY['bronchitis', 'respiratory infection', 'cold', 'immune support', 'cough'],
    6, '90 drops'
),

-- Erkältungsbad
(
    'Cold Relief Bath Oil', 'Erkältungsbad mit ätherischen Ölen', 'שמן אמבט להקלה מהצטננות',
    'Eucalyptus oil, Pine oil, Thyme oil, Camphor', 'Eukalyptusöl, Kiefernöl, Thymianöl, Campher', 'שמן אקליפטוס, שמן אורן, שמן תימין, קמפור',
    NULL, 'drops', 'cold_flu',
    'Add 20ml to warm bath water. Soak for 10-20 minutes.',
    'Geben Sie 20ml in warmes Badewasser. 10-20 Minuten baden.',
    'הוסיפו 20 מ"ל למי אמבט חמים. השרו 10-20 דקות.',
    'Aromatic bath additive for cold relief and relaxation.',
    'Aromatischer Badezusatz für Erkältungslinderung und Entspannung.',
    'תוסף אמבט ארומטי להקלה מהצטננות ולהרגעה.',
    'Avoid eyes. Do not use if skin is irritated.',
    'Kontakt mit Augen vermeiden. Nicht bei gereizter Haut anwenden.',
    'הימנעו מעיניים. אל תשתמשו אם העור מגורה.',
    false, true, 70, 8.99,
    ARRAY['For external use only', 'Not for children under 2', 'Avoid with asthma'],
    ARRAY['Skin irritation', 'Respiratory irritation (sensitive individuals)'],
    ARRAY['cold', 'flu', 'muscle aches', 'relaxation', 'congestion'],
    2, '20ml per bath'
),

-- Inhalationslösung
(
    'Steam Inhalation Solution', 'Inhalationslösung', 'תמיסה לשאיפה',
    'Eucalyptus oil, Menthol, Pine needle oil', 'Eukalyptusöl, Menthol, Fichtennadelöl', 'שמן אקליפטוס, מנטול, שמן מחטי אורן',
    NULL, 'drops', 'cold_flu',
    'Add 3-5 drops to hot water. Inhale steam for 5-10 minutes.',
    'Geben Sie 3-5 Tropfen in heißes Wasser. Dampf 5-10 Minuten inhalieren.',
    'הוסיפו 3-5 טיפות למים חמים. שאפו אדים 5-10 דקות.',
    'Essential oil blend for steam inhalation to clear airways.',
    'Ätherische Ölmischung zur Dampfinhalation für freie Atemwege.',
    'תערובת שמנים אתריים לשאיפת אדים לפתיחת דרכי הנשימה.',
    'Keep eyes closed during inhalation. Be careful with hot water.',
    'Augen während der Inhalation geschlossen halten. Vorsicht mit heißem Wasser.',
    'שמרו עיניים עצומות בזמן השאיפה. היזהרו עם מים חמים.',
    false, true, 100, 6.49,
    ARRAY['Not for internal use', 'Caution with asthma', 'Keep away from eyes'],
    ARRAY['Eye irritation if exposed', 'Skin irritation'],
    ARRAY['congestion', 'blocked nose', 'sinusitis', 'bronchitis', 'steam inhalation'],
    6, '5 drops per inhalation'
)

ON CONFLICT (name_en) DO NOTHING;
