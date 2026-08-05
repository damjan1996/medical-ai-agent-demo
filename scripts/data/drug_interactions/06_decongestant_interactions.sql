-- =====================================================
-- DRUG INTERACTIONS: Decongestants and Cold Medications
-- =====================================================

-- =====================================================
-- Oral Decongestant + Nasal Spray Combinations
-- =====================================================

SELECT insert_drug_interaction(
    'Pseudoephedrine 60mg', 'Xylometazoline Nasal Spray 0.1%', 'moderate',
    'Using oral and nasal decongestants together increases cardiovascular side effects.',
    'Die gleichzeitige Anwendung von oralen und nasalen Dekongestiva erhöht kardiovaskuläre Nebenwirkungen.',
    'שימוש במקלידי גודש פומיים ואפיים יחד מגביר תופעות לוואי קרדיווסקולריות.',
    'Choose one type of decongestant. If nasal spray is used, avoid oral decongestants.',
    'Wählen Sie eine Art von Dekongestivum. Wenn Nasenspray verwendet wird, orale Dekongestiva vermeiden.',
    'בחרו סוג אחד של מקלל גודש. אם משתמשים בתרסיס לאף, הימנעו ממקללי גודש פומיים.'
);

SELECT insert_drug_interaction(
    'Phenylephrine 10mg', 'Xylometazoline Nasal Spray 0.1%', 'moderate',
    'Additive vasoconstrictor effects. May cause elevated blood pressure.',
    'Additive vasokonstriktorische Wirkungen. Kann erhöhten Blutdruck verursachen.',
    'השפעות כיווץ כלי דם מצטברות. עלול לגרום ללחץ דם מוגבה.',
    'Avoid combining. Use nasal spray for local relief or oral for systemic, not both.',
    'Kombination vermeiden. Nasenspray für lokale Linderung oder oral für systemische verwenden, nicht beides.',
    'הימנעו משילוב. השתמשו בתרסיס לאף להקלה מקומית או פומי לסיסטמית, לא שניהם.'
);

-- =====================================================
-- Decongestants + Blood Pressure Concerns
-- =====================================================

SELECT insert_drug_interaction(
    'Pseudoephedrine 60mg', 'Aspirin 500mg', 'mild',
    'No direct interaction, but pseudoephedrine can raise blood pressure.',
    'Keine direkte Wechselwirkung, aber Pseudoephedrin kann den Blutdruck erhöhen.',
    'אין אינטראקציה ישירה, אבל פסאודואפדרין יכול להעלות לחץ דם.',
    'If taking aspirin for heart protection, use decongestants cautiously and short-term only.',
    'Bei Aspirin-Einnahme zum Herzschutz Dekongestiva vorsichtig und nur kurzfristig verwenden.',
    'אם לוקחים אספירין להגנה על הלב, השתמשו במקללי גודש בזהירות ולטווח קצר בלבד.'
);

SELECT insert_drug_interaction(
    'Pseudoephedrine 60mg', 'Ibuprofen 400mg', 'moderate',
    'Both can raise blood pressure. Combined use increases cardiovascular risk.',
    'Beide können den Blutdruck erhöhen. Kombinierte Anwendung erhöht das kardiovaskuläre Risiko.',
    'שניהם יכולים להעלות לחץ דם. שימוש משולב מגביר סיכון קרדיווסקולרי.',
    'Limit duration of use. Monitor blood pressure. Consider paracetamol instead of ibuprofen.',
    'Anwendungsdauer begrenzen. Blutdruck überwachen. Paracetamol anstelle von Ibuprofen erwägen.',
    'הגבילו משך השימוש. עקבו אחר לחץ דם. שקלו פרצטמול במקום איבופרופן.'
);

-- =====================================================
-- Cough Suppressants + Expectorants
-- =====================================================

SELECT insert_drug_interaction(
    'Dextromethorphan 15mg', 'ACC 600mg', 'moderate',
    'Cough suppressant reduces cough reflex. Expectorant makes cough productive. Conflicting actions.',
    'Hustenstiller reduziert Hustenreflex. Expektorant macht Husten produktiv. Widersprüchliche Wirkungen.',
    'מדכא שיעול מפחית רפלקס שיעול. מכייח הופך שיעול לפרודוקטיבי. פעולות סותרות.',
    'Don''t use simultaneously. Use expectorant during day (to clear mucus) and suppressant at night (for sleep).',
    'Nicht gleichzeitig verwenden. Tagsüber Expektorant (um Schleim zu lösen) und nachts Hustenstiller (zum Schlafen) verwenden.',
    'אל תשתמשו בו-זמנית. השתמשו במכייח במהלך היום (להוצאת ליחה) ובמדכא בלילה (לשינה).'
);

SELECT insert_drug_interaction(
    'Dextromethorphan 15mg', 'Ambroxol 30mg', 'moderate',
    'Same principle: suppressant vs. expectorant have opposite goals.',
    'Gleiches Prinzip: Hustenstiller vs. Expektorant haben entgegengesetzte Ziele.',
    'אותו עיקרון: מדכא מול מכייח יש להם מטרות הפוכות.',
    'Alternate based on time of day. Productive cough during day, suppress cough at night.',
    'Je nach Tageszeit abwechseln. Produktiver Husten tagsüber, Husten nachts unterdrücken.',
    'החליפו בהתאם לשעת היום. שיעול פרודוקטיבי במהלך היום, דכאו שיעול בלילה.'
);

-- =====================================================
-- DXM (Dextromethorphan) Special Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Dextromethorphan 15mg', '5-HTP 100mg', 'severe',
    'DXM affects serotonin. Combined with 5-HTP, risk of serotonin syndrome.',
    'DXM beeinflusst Serotonin. Kombiniert mit 5-HTP besteht das Risiko eines Serotonin-Syndroms.',
    'DXM משפיע על סרוטונין. בשילוב עם 5-HTP, סיכון לתסמונת סרוטונין.',
    'Do not combine. Stop 5-HTP when taking cough medications containing DXM.',
    'Nicht kombinieren. 5-HTP absetzen, wenn Hustenmittel mit DXM eingenommen werden.',
    'אל תשלבו. הפסיקו 5-HTP בעת נטילת תרופות שיעול המכילות DXM.'
);

SELECT insert_drug_interaction(
    'Dextromethorphan 15mg', 'St. John''s Wort 300mg', 'severe',
    'Both increase serotonin levels. Serotonin syndrome risk.',
    'Beide erhöhen den Serotoninspiegel. Serotonin-Syndrom-Risiko.',
    'שניהם מגבירים רמות סרוטונין. סיכון לתסמונת סרוטונין.',
    'Avoid this combination. Choose non-DXM cough remedy or stop St. John''s Wort temporarily.',
    'Diese Kombination vermeiden. Nicht-DXM-Hustenmittel wählen oder Johanniskraut vorübergehend absetzen.',
    'הימנעו משילוב זה. בחרו תרופת שיעול ללא DXM או הפסיקו סנט ג''ונ''ס וורט זמנית.'
);

SELECT insert_drug_interaction(
    'Dextromethorphan 15mg', 'Tramadol 50mg', 'severe',
    'Both affect serotonin and can cause serotonin syndrome together.',
    'Beide beeinflussen Serotonin und können zusammen ein Serotonin-Syndrom verursachen.',
    'שניהם משפיעים על סרוטונין ויכולים לגרום לתסמונת סרוטונין יחד.',
    'Avoid completely. Use alternative cough remedy without DXM.',
    'Vollständig vermeiden. Alternatives Hustenmittel ohne DXM verwenden.',
    'הימנעו לחלוטין. השתמשו בתרופת שיעול חלופית ללא DXM.'
);

-- =====================================================
-- Cold Combination Products
-- =====================================================

SELECT insert_drug_interaction(
    'Wick MediNait', 'Diphenhydramine 50mg', 'severe',
    'MediNait contains diphenhydramine. Adding more causes overdose risk.',
    'MediNait enthält Diphenhydramin. Mehr hinzuzufügen birgt Überdosisrisiko.',
    'MediNait מכיל דיפנהידרמין. הוספת עוד גורמת לסיכון מינון יתר.',
    'Never add antihistamines to combination products without checking ingredients.',
    'Niemals Antihistaminika zu Kombinationsprodukten hinzufügen, ohne die Inhaltsstoffe zu prüfen.',
    'לעולם אל תוסיפו אנטיהיסטמינים למוצרי שילוב מבלי לבדוק רכיבים.'
);

SELECT insert_drug_interaction(
    'Wick MediNait', 'Paracetamol 500mg', 'severe',
    'MediNait contains paracetamol. Additional paracetamol risks liver toxicity.',
    'MediNait enthält Paracetamol. Zusätzliches Paracetamol birgt Risiko für Lebertoxizität.',
    'MediNait מכיל פרצטמול. פרצטמול נוסף מסכן ברעילות כבד.',
    'Maximum paracetamol is 4g/day. Check all products for paracetamol content.',
    'Maximum Paracetamol ist 4g/Tag. Alle Produkte auf Paracetamol-Gehalt prüfen.',
    'מקסימום פרצטמול הוא 4g ליום. בדקו את כל המוצרים לתכולת פרצטמול.'
);

SELECT insert_drug_interaction(
    'Wick DayMed', 'Wick MediNait', 'moderate',
    'Both are combination products. Ingredients may overlap.',
    'Beide sind Kombinationsprodukte. Inhaltsstoffe können sich überschneiden.',
    'שניהם מוצרי שילוב. רכיבים עשויים לחפוף.',
    'DayMed for daytime, MediNait for nighttime. Do not overlap - wait 4-6 hours between doses.',
    'DayMed für tagsüber, MediNait für nachts. Nicht überlappen - 4-6 Stunden zwischen Dosen warten.',
    'DayMed ליום, MediNait ללילה. אל תחפפו - המתינו 4-6 שעות בין מינונים.'
);

SELECT insert_drug_interaction(
    'Aspirin Complex', 'Ibuprofen 400mg', 'severe',
    'Aspirin Complex contains aspirin. Adding ibuprofen doubles NSAID exposure.',
    'Aspirin Complex enthält Aspirin. Das Hinzufügen von Ibuprofen verdoppelt die NSAID-Exposition.',
    'אספירין קומפלקס מכיל אספירין. הוספת איבופרופן מכפילה את החשיפה ל-NSAID.',
    'Never take two NSAIDs together. If aspirin complex is not enough, add paracetamol.',
    'Niemals zwei NSAIDs zusammen einnehmen. Wenn Aspirin Complex nicht ausreicht, Paracetamol hinzufügen.',
    'לעולם אל תקחו שני NSAIDs יחד. אם אספירין קומפלקס לא מספיק, הוסיפו פרצטמול.'
);

-- =====================================================
-- Nasal Spray Duration Warnings
-- =====================================================

SELECT insert_drug_interaction(
    'Xylometazoline Nasal Spray 0.1%', 'Oxymetazoline Nasal Spray 0.05%', 'moderate',
    'Both are topical decongestants. Using both extends exposure and worsens rebound risk.',
    'Beide sind topische Dekongestiva. Die Verwendung beider verlängert die Exposition und verschlechtert das Rebound-Risiko.',
    'שניהם מקללי גודש מקומיים. שימוש בשניהם מאריך חשיפה ומחמיר סיכון ריבאונד.',
    'Use only one nasal decongestant spray. Do not switch between products to extend use.',
    'Nur ein Nasenspray-Dekongestivum verwenden. Nicht zwischen Produkten wechseln, um die Anwendung zu verlängern.',
    'השתמשו רק בתרסיס מקלל גודש אחד לאף. אל תחליפו בין מוצרים כדי להאריך שימוש.'
);

SELECT insert_drug_interaction(
    'Xylometazoline Nasal Spray 0.1%', 'Saline Nasal Spray', 'mild',
    'Saline is safe to use with decongestant spray. Helps keep nasal passages moist.',
    'Kochsalzlösung ist sicher mit Dekongestiv-Spray zu verwenden. Hilft, Nasenwege feucht zu halten.',
    'סליין בטוח לשימוש עם תרסיס מקלל גודש. עוזר לשמור על נתיבי האף לחים.',
    'Use saline freely. It can help transition off decongestant spray after 5-7 days.',
    'Kochsalzlösung frei verwenden. Sie kann beim Übergang vom Dekongestiv-Spray nach 5-7 Tagen helfen.',
    'השתמשו בסליין בחופשיות. זה יכול לעזור במעבר מתרסיס מקלל גודש אחרי 5-7 ימים.'
);

SELECT insert_drug_interaction(
    'Xylometazoline Nasal Spray 0.1%', 'Fluticasone Nasal Spray 50mcg', 'mild',
    'Nasal steroid and decongestant can be used together short-term.',
    'Nasales Steroid und Dekongestivum können kurzfristig zusammen verwendet werden.',
    'סטרואיד לאף ומקלל גודש יכולים לשמש יחד לטווח קצר.',
    'Use decongestant first to open passages, wait 5 minutes, then use steroid. Limit decongestant to 5 days.',
    'Zuerst Dekongestivum verwenden, um die Wege zu öffnen, 5 Minuten warten, dann Steroid verwenden. Dekongestivum auf 5 Tage begrenzen.',
    'השתמשו במקלל גודש קודם לפתיחת הנתיבים, המתינו 5 דקות, ואז השתמשו בסטרואיד. הגבילו מקלל גודש ל-5 ימים.'
);

-- =====================================================
-- Throat Lozenges and Sprays
-- =====================================================

SELECT insert_drug_interaction(
    'Benzocaine Throat Lozenges 10mg', 'Lidocaine Throat Spray 10mg', 'moderate',
    'Both are local anesthetics. Combined use may cause numbness affecting swallowing.',
    'Beide sind Lokalanästhetika. Kombinierte Anwendung kann Taubheit verursachen, die das Schlucken beeinträchtigt.',
    'שניהם הרדמה מקומית. שימוש משולב עלול לגרום לחוסר תחושה המשפיע על הבליעה.',
    'Choose one form of throat numbing. Using both increases risk of accidental choking.',
    'Wählen Sie eine Form der Rachenempfindungslinderung. Die Verwendung beider erhöht das Erstickungsrisiko.',
    'בחרו צורה אחת להרדמת הגרון. שימוש בשניהם מגביר סיכון לחנק בטעות.'
);

SELECT insert_drug_interaction(
    'Antiseptic Throat Lozenges', 'Honey Lemon Throat Lozenges', 'mild',
    'No harmful interaction. Different types of lozenges can be alternated.',
    'Keine schädliche Wechselwirkung. Verschiedene Lutschbonbon-Arten können abgewechselt werden.',
    'אין אינטראקציה מזיקה. סוגים שונים של לכסניות יכולים להתחלף.',
    'Antiseptic for infection, honey-lemon for soothing. Both safe to use during a cold.',
    'Antiseptikum bei Infektion, Honig-Zitrone zur Beruhigung. Beide sicher während einer Erkältung.',
    'אנטיספטי לזיהום, דבש-לימון להרגעה. שניהם בטוחים לשימוש במהלך הצטננות.'
);

-- =====================================================
-- Fever Reducers in Cold Products
-- =====================================================

SELECT insert_drug_interaction(
    'Paracetamol 500mg', 'Wick MediNait', 'severe',
    'MediNait already contains paracetamol. Additional doses can cause liver damage.',
    'MediNait enthält bereits Paracetamol. Zusätzliche Dosen können Leberschäden verursachen.',
    'MediNait כבר מכיל פרצטמול. מינונים נוספים יכולים לגרום לנזק לכבד.',
    'Check ALL medications for paracetamol. Max 4g/day from ALL sources combined.',
    'ALLE Medikamente auf Paracetamol prüfen. Max. 4g/Tag aus ALLEN Quellen zusammen.',
    'בדקו את כל התרופות לפרצטמול. מקסימום 4g ליום מכל המקורות יחד.'
);

SELECT insert_drug_interaction(
    'Ibuprofen 400mg', 'Aspirin Complex', 'severe',
    'Aspirin Complex contains aspirin (an NSAID). Adding ibuprofen is dangerous.',
    'Aspirin Complex enthält Aspirin (ein NSAID). Das Hinzufügen von Ibuprofen ist gefährlich.',
    'אספירין קומפלקס מכיל אספירין (NSAID). הוספת איבופרופן מסוכנת.',
    'Use only one NSAID-containing product. For extra pain relief, add paracetamol.',
    'Nur ein NSAID-haltiges Produkt verwenden. Für zusätzliche Schmerzlinderung Paracetamol hinzufügen.',
    'השתמשו רק במוצר אחד המכיל NSAID. להקלת כאב נוספת, הוסיפו פרצטמול.'
);

-- =====================================================
-- Herbal Cold Remedies
-- =====================================================

SELECT insert_drug_interaction(
    'Pelargonium Extract 30mg', 'Echinacea 400mg', 'mild',
    'Both are immune-supporting herbs. Generally safe to combine.',
    'Beide sind immununterstützende Kräuter. Im Allgemeinen sicher zu kombinieren.',
    'שניהם עשבי תבלין תומכי חיסון. בדרך כלל בטוח לשלב.',
    'Can use together during cold. Both work best when started at first symptoms.',
    'Können während einer Erkältung zusammen verwendet werden. Beide wirken am besten, wenn bei ersten Symptomen begonnen.',
    'ניתן להשתמש יחד במהלך הצטננות. שניהם עובדים הכי טוב כשמתחילים בתסמינים הראשונים.'
);

SELECT insert_drug_interaction(
    'Pelargonium Extract 30mg', 'Aspirin 500mg', 'mild',
    'No significant interaction known. Safe to use together for cold symptoms.',
    'Keine signifikante Wechselwirkung bekannt. Sicher zusammen bei Erkältungssymptomen zu verwenden.',
    'לא ידועה אינטראקציה משמעותית. בטוח להשתמש יחד לתסמיני הצטננות.',
    'Pelargonium may help with bronchitis symptoms while aspirin manages fever and pain.',
    'Pelargonium kann bei Bronchitis-Symptomen helfen, während Aspirin Fieber und Schmerzen lindert.',
    'פלרגוניום עשוי לעזור עם תסמיני ברונכיטיס בעוד אספירין מטפל בחום וכאב.'
);

SELECT insert_drug_interaction(
    'Eucalyptus Inhalation Oil', 'Menthol Inhalation Crystals', 'mild',
    'Both are aromatic decongestants. Safe to combine in steam inhalation.',
    'Beide sind aromatische Dekongestiva. Sicher, in Dampfinhalation zu kombinieren.',
    'שניהם מקללי גודש ארומטיים. בטוח לשלב בשאיפת קיטור.',
    'Add a few drops of each to hot water. Inhale with towel over head for 5-10 minutes.',
    'Ein paar Tropfen von jedem in heißes Wasser geben. Mit Handtuch über dem Kopf 5-10 Minuten inhalieren.',
    'הוסיפו כמה טיפות מכל אחד למים חמים. שאפו עם מגבת מעל הראש למשך 5-10 דקות.'
);

