-- =====================================================
-- DRUG INTERACTIONS: Sleep Aids and Sedatives
-- =====================================================

-- =====================================================
-- Melatonin Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Melatonin 3mg', 'Melatonin 5mg Slow Release', 'moderate',
    'Using multiple melatonin products together can cause excessive dosing.',
    'Die Verwendung mehrerer Melatonin-Produkte zusammen kann zu übermäßiger Dosierung führen.',
    'שימוש במספר מוצרי מלטונין יחד יכול לגרום למינון מוגזם.',
    'Choose one melatonin product. Start with lowest effective dose (0.5-3mg).',
    'Wählen Sie ein Melatonin-Produkt. Mit der niedrigsten wirksamen Dosis beginnen (0,5-3mg).',
    'בחרו מוצר מלטונין אחד. התחילו עם המינון היעיל הנמוך ביותר (0.5-3mg).'
);

SELECT insert_drug_interaction(
    'Melatonin 3mg', 'Valerian 450mg', 'moderate',
    'Both promote sleep. May cause excessive drowsiness and next-day grogginess.',
    'Beide fördern den Schlaf. Kann übermäßige Schläfrigkeit und Benommenheit am nächsten Tag verursachen.',
    'שניהם מקדמים שינה. עלול לגרום לנמנום מוגזם וערפול ביום למחרת.',
    'Start with one. If combining, use lower doses of each. Avoid driving the next morning.',
    'Mit einem beginnen. Bei Kombination niedrigere Dosen von jedem verwenden. Fahren am nächsten Morgen vermeiden.',
    'התחילו עם אחד. בשילוב, השתמשו במינונים נמוכים יותר של כל אחד. הימנעו מנהיגה בבוקר למחרת.'
);

SELECT insert_drug_interaction(
    'Melatonin 3mg', 'Passionflower 500mg', 'mild',
    'May enhance sedative effects. Generally considered safe combination.',
    'Kann sedierende Wirkungen verstärken. Gilt allgemein als sichere Kombination.',
    'עשוי להגביר השפעות מרדימות. בדרך כלל נחשב לשילוב בטוח.',
    'Common natural sleep combination. Take 30-60 minutes before bed.',
    'Häufige natürliche Schlafkombination. 30-60 Minuten vor dem Schlafengehen einnehmen.',
    'שילוב שינה טבעי נפוץ. קחו 30-60 דקות לפני השינה.'
);

SELECT insert_drug_interaction(
    'Melatonin 3mg', 'L-Theanine 200mg', 'mild',
    'Complementary effects: melatonin promotes sleep onset, L-theanine promotes relaxation.',
    'Komplementäre Wirkungen: Melatonin fördert das Einschlafen, L-Theanin fördert die Entspannung.',
    'השפעות משלימות: מלטונין מקדם הירדמות, L-תאנין מקדם הרפיה.',
    'Safe combination. L-theanine can also be used during the day without causing drowsiness.',
    'Sichere Kombination. L-Theanin kann auch tagsüber verwendet werden, ohne Schläfrigkeit zu verursachen.',
    'שילוב בטוח. L-תאנין יכול לשמש גם במהלך היום מבלי לגרום לנמנום.'
);

SELECT insert_drug_interaction(
    'Melatonin 3mg', 'Lavender Oil Capsules 80mg', 'mild',
    'Both have calming effects. Lavender works through different mechanism.',
    'Beide haben beruhigende Wirkungen. Lavendel wirkt durch einen anderen Mechanismus.',
    'לשניהם יש השפעות מרגיעות. לבנדר פועל דרך מנגנון שונה.',
    'Safe to combine for sleep support. Lavender helps with anxiety-related sleep issues.',
    'Sicher zu kombinieren für Schlafunterstützung. Lavendel hilft bei angstbedingten Schlafproblemen.',
    'בטוח לשלב לתמיכה בשינה. לבנדר עוזר עם בעיות שינה הקשורות לחרדה.'
);

-- =====================================================
-- Valerian Interactions
-- =====================================================

SELECT insert_drug_interaction(
    'Valerian 450mg', 'St. John''s Wort 300mg', 'moderate',
    'Both affect GABA and serotonin systems. May have additive sedative effects.',
    'Beide beeinflussen GABA- und Serotonin-Systeme. Können additive sedierende Wirkungen haben.',
    'שניהם משפיעים על מערכות GABA וסרוטונין. עשויים להיות להם השפעות מרדימות מצטברות.',
    'If using together, start with low doses. Monitor for excessive sedation.',
    'Bei gemeinsamer Anwendung mit niedrigen Dosen beginnen. Auf übermäßige Sedierung achten.',
    'בשימוש יחד, התחילו עם מינונים נמוכים. עקבו אחר הרגעה מוגזמת.'
);

SELECT insert_drug_interaction(
    'Valerian 450mg', 'GABA 500mg', 'moderate',
    'Both affect GABA pathways. May cause enhanced sedation.',
    'Beide beeinflussen GABA-Signalwege. Kann verstärkte Sedierung verursachen.',
    'שניהם משפיעים על מסלולי GABA. עלול לגרום להרגעה מוגברת.',
    'Use caution when combining. Take only at bedtime.',
    'Vorsicht bei der Kombination. Nur vor dem Schlafengehen einnehmen.',
    'נקטו זהירות בשילוב. קחו רק לפני השינה.'
);

SELECT insert_drug_interaction(
    'Valerian 450mg', 'Ashwagandha 600mg', 'mild',
    'Ashwagandha is an adaptogen that may reduce stress-related sleep issues.',
    'Ashwagandha ist ein Adaptogen, das stressbedingte Schlafprobleme reduzieren kann.',
    'אשוגנדה הוא אדפטוגן שעשוי להפחית בעיות שינה הקשורות למתח.',
    'Generally safe combination. Ashwagandha can be taken during day, valerian at night.',
    'Im Allgemeinen sichere Kombination. Ashwagandha kann tagsüber eingenommen werden, Baldrian abends.',
    'בדרך כלל שילוב בטוח. אשוגנדה ניתן לקחת במהלך היום, ולריאן בלילה.'
);

-- =====================================================
-- OTC Sleep Aid Interactions (Diphenhydramine/Doxylamine)
-- =====================================================

SELECT insert_drug_interaction(
    'Diphenhydramine 50mg', 'Doxylamine 25mg', 'severe',
    'Both are first-generation antihistamines used for sleep. Combined use dangerous.',
    'Beide sind Antihistaminika der ersten Generation, die zum Schlafen verwendet werden. Kombinierte Anwendung gefährlich.',
    'שניהם אנטיהיסטמינים מהדור הראשון המשמשים לשינה. שימוש משולב מסוכן.',
    'Never combine these medications. Choose one. Risk of anticholinergic toxicity.',
    'Kombinieren Sie diese Medikamente niemals. Wählen Sie eines. Risiko einer anticholinergen Toxizität.',
    'לעולם אל תשלבו תרופות אלה. בחרו אחת. סיכון לרעילות אנטיכולינרגית.'
);

SELECT insert_drug_interaction(
    'Doxylamine 25mg', 'Melatonin 3mg', 'moderate',
    'Adding melatonin to doxylamine may cause excessive sedation.',
    'Das Hinzufügen von Melatonin zu Doxylamin kann übermäßige Sedierung verursachen.',
    'הוספת מלטונין לדוקסילאמין עלולה לגרום להרגעה מוגזמת.',
    'If doxylamine is needed, use without melatonin. For mild insomnia, try melatonin first.',
    'Wenn Doxylamin benötigt wird, ohne Melatonin verwenden. Bei leichter Schlaflosigkeit zuerst Melatonin versuchen.',
    'אם דוקסילאמין נדרש, השתמשו ללא מלטונין. לנדודי שינה קלים, נסו מלטונין קודם.'
);

SELECT insert_drug_interaction(
    'Diphenhydramine 50mg', 'Valerian 450mg', 'moderate',
    'Enhanced sedation risk. Both cause drowsiness through different mechanisms.',
    'Erhöhtes Sedierungsrisiko. Beide verursachen Schläfrigkeit durch verschiedene Mechanismen.',
    'סיכון מוגבר להרגעה. שניהם גורמים לנמנום דרך מנגנונים שונים.',
    'Avoid combination. If insomnia persists, consult healthcare provider rather than combining.',
    'Kombination vermeiden. Bei anhaltender Schlaflosigkeit Gesundheitsdienstleister konsultieren, anstatt zu kombinieren.',
    'הימנעו משילוב. אם נדודי השינה נמשכים, התייעצו עם ספק שירותי בריאות במקום לשלב.'
);

-- =====================================================
-- Sleep Aids + Alcohol Warning
-- =====================================================

SELECT insert_drug_interaction(
    'Melatonin 3mg', 'Diphenhydramine 50mg', 'moderate',
    'Both cause drowsiness. When combined, effects are amplified.',
    'Beide verursachen Schläfrigkeit. Bei Kombination werden die Wirkungen verstärkt.',
    'שניהם גורמים לנמנום. בשילוב, ההשפעות מוגברות.',
    'Choose one sleep aid. If combining, expect pronounced drowsiness. Never add alcohol.',
    'Wählen Sie ein Schlafmittel. Bei Kombination ausgeprägte Schläfrigkeit erwarten. Niemals Alkohol hinzufügen.',
    'בחרו סיוע שינה אחד. בשילוב, צפו לנמנום מובהק. לעולם אל תוסיפו אלכוהול.'
);

SELECT insert_drug_interaction(
    'Doxylamine 25mg', 'Valerian 450mg', 'moderate',
    'Combined CNS depressant effects. May cause morning grogginess.',
    'Kombinierte ZNS-dämpfende Wirkungen. Kann morgendliche Benommenheit verursachen.',
    'השפעות מדכאות CNS משולבות. עלול לגרום לערפול בבוקר.',
    'Not recommended together. Natural alternatives like valerian preferred over antihistamines.',
    'Nicht zusammen empfohlen. Natürliche Alternativen wie Baldrian gegenüber Antihistaminika bevorzugt.',
    'לא מומלץ יחד. חלופות טבעיות כמו ולריאן מועדפות על פני אנטיהיסטמינים.'
);

-- =====================================================
-- 5-HTP and L-Tryptophan Interactions
-- =====================================================

SELECT insert_drug_interaction(
    '5-HTP 100mg', 'L-Tryptophan 500mg', 'severe',
    'Both increase serotonin. Combined use may cause serotonin syndrome.',
    'Beide erhöhen Serotonin. Kombinierte Anwendung kann Serotonin-Syndrom verursachen.',
    'שניהם מגבירים סרוטונין. שימוש משולב עלול לגרום לתסמונת סרוטונין.',
    'Never take together. Choose one serotonin precursor only.',
    'Niemals zusammen einnehmen. Wählen Sie nur einen Serotonin-Vorläufer.',
    'לעולם אל תקחו יחד. בחרו רק מקדים סרוטונין אחד.'
);

SELECT insert_drug_interaction(
    '5-HTP 100mg', 'St. John''s Wort 300mg', 'severe',
    'Both increase serotonin levels. High risk of serotonin syndrome.',
    'Beide erhöhen den Serotoninspiegel. Hohes Risiko für Serotonin-Syndrom.',
    'שניהם מגבירים רמות סרוטונין. סיכון גבוה לתסמונת סרוטונין.',
    'Do not combine. Serotonin syndrome symptoms: agitation, rapid heartbeat, high temperature, tremor.',
    'Nicht kombinieren. Serotonin-Syndrom-Symptome: Unruhe, schneller Herzschlag, hohe Temperatur, Zittern.',
    'אל תשלבו. תסמיני תסמונת סרוטונין: אי שקט, דופק מהיר, חום גבוה, רעד.'
);

SELECT insert_drug_interaction(
    'L-Tryptophan 500mg', 'St. John''s Wort 300mg', 'severe',
    'L-Tryptophan converts to serotonin. With St. John''s Wort, serotonin syndrome risk.',
    'L-Tryptophan wird zu Serotonin umgewandelt. Mit Johanniskraut besteht ein Serotonin-Syndrom-Risiko.',
    'L-טריפטופן מומר לסרוטונין. עם סנט ג''ונ''ס וורט, סיכון לתסמונת סרוטונין.',
    'Choose one or the other. Wait 2 weeks when switching between them.',
    'Wählen Sie eines von beiden. 2 Wochen warten beim Wechsel zwischen ihnen.',
    'בחרו אחד או השני. המתינו שבועיים בעת מעבר ביניהם.'
);

SELECT insert_drug_interaction(
    '5-HTP 100mg', 'Tramadol 50mg', 'severe',
    'Tramadol inhibits serotonin reuptake. With 5-HTP, serotonin syndrome likely.',
    'Tramadol hemmt die Serotonin-Wiederaufnahme. Mit 5-HTP ist ein Serotonin-Syndrom wahrscheinlich.',
    'טרמדול מעכב ספיגה חוזרת של סרוטונין. עם 5-HTP, תסמונת סרוטונין סבירה.',
    'Absolute contraindication. Seek immediate medical attention if accidentally combined.',
    'Absolute Kontraindikation. Bei versehentlicher Kombination sofort ärztliche Hilfe suchen.',
    'התווית נגד מוחלטת. חפשו טיפול רפואי מיידי אם שולבו בטעות.'
);

-- =====================================================
-- Prescription Sleep Medications (for reference)
-- =====================================================

SELECT insert_drug_interaction(
    'Zopiclone 7.5mg', 'Diphenhydramine 50mg', 'severe',
    'Both are potent CNS depressants. Combined use risks profound sedation and respiratory depression.',
    'Beide sind potente ZNS-Depressiva. Kombinierte Anwendung birgt Risiken für starke Sedierung und Atemdepression.',
    'שניהם מדכאי CNS חזקים. שימוש משולב מסכן בהרגעה עמוקה ודיכוי נשימתי.',
    'Never combine prescription sleep medication with OTC sleep aids.',
    'Niemals verschreibungspflichtige Schlafmittel mit rezeptfreien Schlafmitteln kombinieren.',
    'לעולם אל תשלבו תרופות שינה במרשם עם סיוע שינה ללא מרשם.'
);

SELECT insert_drug_interaction(
    'Zolpidem 10mg', 'Melatonin 3mg', 'moderate',
    'Adding melatonin to prescription sleep medications is usually unnecessary.',
    'Das Hinzufügen von Melatonin zu verschreibungspflichtigen Schlafmitteln ist normalerweise unnötig.',
    'הוספת מלטונין לתרופות שינה במרשם היא בדרך כלל מיותרת.',
    'Discuss with prescriber before adding any sleep supplements to prescription medications.',
    'Mit dem verschreibenden Arzt besprechen, bevor Schlafergänzungen zu verschreibungspflichtigen Medikamenten hinzugefügt werden.',
    'התייעצו עם הרופא המטפל לפני הוספת תוספי שינה לתרופות במרשם.'
);

SELECT insert_drug_interaction(
    'Zopiclone 7.5mg', 'Tramadol 50mg', 'severe',
    'Extreme CNS depression risk. Both cause respiratory depression.',
    'Extremes Risiko für ZNS-Depression. Beide verursachen Atemdepression.',
    'סיכון קיצוני לדיכוי CNS. שניהם גורמים לדיכוי נשימתי.',
    'This combination requires medical supervision only. Life-threatening if misused.',
    'Diese Kombination erfordert nur ärztliche Überwachung. Lebensbedrohlich bei Missbrauch.',
    'שילוב זה דורש פיקוח רפואי בלבד. מסכן חיים אם משתמשים בו לרעה.'
);

SELECT insert_drug_interaction(
    'Zolpidem 10mg', 'Valerian 450mg', 'moderate',
    'Valerian may enhance zolpidem effects. Not recommended combination.',
    'Baldrian kann die Zolpidem-Wirkung verstärken. Keine empfohlene Kombination.',
    'ולריאן עשוי להגביר את השפעות הזולפידם. שילוב לא מומלץ.',
    'Do not add herbal sleep aids to prescription sleep medications without consulting doctor.',
    'Fügen Sie pflanzliche Schlafmittel nicht zu verschreibungspflichtigen Schlafmedikamenten hinzu, ohne einen Arzt zu konsultieren.',
    'אל תוסיפו סיוע שינה צמחי לתרופות שינה במרשם ללא התייעצות עם רופא.'
);

-- =====================================================
-- Caffeine Interactions with Sleep Aids
-- =====================================================

SELECT insert_drug_interaction(
    'Melatonin 3mg', 'Paracetamol 500mg', 'mild',
    'No direct interaction. Paracetamol does not affect sleep.',
    'Keine direkte Wechselwirkung. Paracetamol beeinflusst den Schlaf nicht.',
    'אין אינטראקציה ישירה. פרצטמול לא משפיע על השינה.',
    'Safe combination if pain is preventing sleep.',
    'Sichere Kombination, wenn Schmerzen den Schlaf verhindern.',
    'שילוב בטוח אם כאב מונע שינה.'
);

-- =====================================================
-- Herbal Sleep Aid Combinations
-- =====================================================

SELECT insert_drug_interaction(
    'Valerian 450mg', 'Passionflower 500mg', 'mild',
    'Traditional combination for sleep. Both are generally well-tolerated.',
    'Traditionelle Kombination für den Schlaf. Beide sind im Allgemeinen gut verträglich.',
    'שילוב מסורתי לשינה. שניהם נסבלים היטב בדרך כלל.',
    'Can be combined for enhanced relaxation. Start with lower doses of each.',
    'Können für verstärkte Entspannung kombiniert werden. Mit niedrigeren Dosen von jedem beginnen.',
    'ניתן לשלב להרפיה מוגברת. התחילו עם מינונים נמוכים יותר של כל אחד.'
);

SELECT insert_drug_interaction(
    'Passionflower 500mg', 'Lavender Oil Capsules 80mg', 'mild',
    'Both are calming herbs. Safe to combine.',
    'Beide sind beruhigende Kräuter. Sicher zu kombinieren.',
    'שניהם עשבי תבלין מרגיעים. בטוח לשלב.',
    'Good combination for anxiety-related sleep difficulties.',
    'Gute Kombination für angstbedingte Schlafprobleme.',
    'שילוב טוב לקשיי שינה הקשורים לחרדה.'
);

SELECT insert_drug_interaction(
    'Ashwagandha 600mg', 'Rhodiola 200mg', 'mild',
    'Both are adaptogens. May have complementary stress-reducing effects.',
    'Beide sind Adaptogene. Können komplementäre stressreduzierende Wirkungen haben.',
    'שניהם אדפטוגנים. עשויים להיות להם השפעות משלימות להפחתת מתח.',
    'Rhodiola is more energizing - take in morning. Ashwagandha is calming - can take anytime.',
    'Rhodiola ist anregender - morgens einnehmen. Ashwagandha ist beruhigend - kann jederzeit eingenommen werden.',
    'רודיולה יותר ממריצה - קחו בבוקר. אשוגנדה מרגיעה - ניתן לקחת בכל עת.'
);

