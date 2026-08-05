-- =====================================================
-- DRUG INTERACTIONS: Antihistamines
-- =====================================================

-- =====================================================
-- First Generation Antihistamines (Sedating)
-- =====================================================

SELECT insert_drug_interaction(
    'Diphenhydramine 50mg', 'Doxylamine 25mg', 'severe',
    'Both are sedating antihistamines. Combined use causes excessive sedation, confusion, and anticholinergic toxicity.',
    'Beide sind sedierende Antihistaminika. Die kombinierte Anwendung verursacht übermäßige Sedierung, Verwirrung und anticholinerge Toxizität.',
    'שניהם אנטיהיסטמינים מרדימים. שימוש משולב גורם להרגעה מוגזמת, בלבול ורעילות אנטיכולינרגית.',
    'Never combine two sedating antihistamines. Choose one for sleep/allergy relief.',
    'Kombinieren Sie niemals zwei sedierende Antihistaminika. Wählen Sie eines zur Schlaf-/Allergielinderung.',
    'לעולם אל תשלבו שני אנטיהיסטמינים מרדימים. בחרו אחד להקלת שינה/אלרגיה.'
);

SELECT insert_drug_interaction(
    'Diphenhydramine 50mg', 'Melatonin 3mg', 'moderate',
    'Both promote sleep. Combination may cause excessive drowsiness.',
    'Beide fördern den Schlaf. Die Kombination kann übermäßige Schläfrigkeit verursachen.',
    'שניהם מקדמים שינה. השילוב עלול לגרום לנמנום מוגזם.',
    'If combining, use lower doses. Start with melatonin alone before adding diphenhydramine.',
    'Bei Kombination niedrigere Dosen verwenden. Beginnen Sie mit Melatonin allein, bevor Sie Diphenhydramin hinzufügen.',
    'בשילוב, השתמשו במינונים נמוכים יותר. התחילו עם מלטונין לבדו לפני הוספת דיפנהידרמין.'
);

SELECT insert_drug_interaction(
    'Diphenhydramine 50mg', 'Valerian 450mg', 'moderate',
    'Both have sedative effects. May cause enhanced drowsiness.',
    'Beide haben sedierende Wirkung. Kann verstärkte Schläfrigkeit verursachen.',
    'לשניהם יש השפעות מרדימות. עלול לגרום לנמנום מוגבר.',
    'Use caution when combining. Take only at bedtime and avoid next-day activities requiring alertness.',
    'Vorsicht bei der Kombination. Nur vor dem Schlafengehen einnehmen und Aktivitäten am nächsten Tag vermeiden, die Wachsamkeit erfordern.',
    'נקטו זהירות בשילוב. קחו רק לפני השינה והימנעו מפעילויות ביום למחרת הדורשות ערנות.'
);

SELECT insert_drug_interaction(
    'Diphenhydramine 50mg', 'Tramadol 50mg', 'severe',
    'Both cause CNS depression. Combined use increases risk of respiratory depression and seizures.',
    'Beide verursachen ZNS-Depression. Die kombinierte Anwendung erhöht das Risiko von Atemdepression und Krampfanfällen.',
    'שניהם גורמים לדיכוי CNS. שימוש משולב מגביר את הסיכון לדיכוי נשימתי ופרכוסים.',
    'Avoid this combination. Tramadol also lowers seizure threshold, which antihistamines can worsen.',
    'Vermeiden Sie diese Kombination. Tramadol senkt auch die Krampfschwelle, was Antihistaminika verschlimmern können.',
    'הימנעו משילוב זה. טרמדול גם מוריד את סף הפרכוסים, מה שאנטיהיסטמינים יכולים להחמיר.'
);

-- =====================================================
-- Second Generation Antihistamines (Non-Sedating)
-- =====================================================

SELECT insert_drug_interaction(
    'Cetirizine 10mg', 'Loratadine 10mg', 'moderate',
    'Both are second-generation antihistamines. No benefit from combining, may increase side effects.',
    'Beide sind Antihistaminika der zweiten Generation. Kein Nutzen durch Kombination, kann Nebenwirkungen verstärken.',
    'שניהם אנטיהיסטמינים מהדור השני. אין תועלת משילוב, עלול להגביר תופעות לוואי.',
    'Use only one antihistamine at a time. If one is ineffective, try a different class or see a doctor.',
    'Verwenden Sie jeweils nur ein Antihistaminikum. Wenn eines unwirksam ist, versuchen Sie eine andere Klasse oder suchen Sie einen Arzt auf.',
    'השתמשו רק באנטיהיסטמין אחד בכל פעם. אם אחד לא יעיל, נסו סוג אחר או פנו לרופא.'
);

SELECT insert_drug_interaction(
    'Cetirizine 10mg', 'Fexofenadine 180mg', 'moderate',
    'Both treat allergies through antihistamine mechanism. Combining offers no additional benefit.',
    'Beide behandeln Allergien durch Antihistamin-Mechanismus. Die Kombination bietet keinen zusätzlichen Nutzen.',
    'שניהם מטפלים באלרגיות דרך מנגנון אנטיהיסטמין. שילוב לא מציע תועלת נוספת.',
    'Choose one antihistamine. Fexofenadine is less sedating if drowsiness is a concern.',
    'Wählen Sie ein Antihistaminikum. Fexofenadin ist weniger sedierend, wenn Schläfrigkeit ein Problem ist.',
    'בחרו אנטיהיסטמין אחד. פקסופנדין פחות מרדים אם נמנום מהווה דאגה.'
);

SELECT insert_drug_interaction(
    'Desloratadine 5mg', 'Levocetirizine 5mg', 'moderate',
    'Both are active metabolites of older antihistamines. No benefit from dual therapy.',
    'Beide sind aktive Metaboliten älterer Antihistaminika. Kein Nutzen durch duale Therapie.',
    'שניהם מטבוליטים פעילים של אנטיהיסטמינים ישנים יותר. אין תועלת מטיפול כפול.',
    'Select one based on individual response. If allergies persist, consider adding a nasal steroid.',
    'Wählen Sie eines basierend auf der individuellen Reaktion. Bei anhaltenden Allergien erwägen Sie die Zugabe eines nasalen Steroids.',
    'בחרו אחד בהתאם לתגובה האישית. אם האלרגיות נמשכות, שקלו להוסיף סטרואיד לאף.'
);

-- =====================================================
-- Antihistamines + Decongestants
-- =====================================================

SELECT insert_drug_interaction(
    'Cetirizine 10mg', 'Xylometazoline Nasal Spray 0.1%', 'mild',
    'This combination is commonly used and generally safe for short-term use.',
    'Diese Kombination wird häufig verwendet und ist für den kurzfristigen Gebrauch im Allgemeinen sicher.',
    'שילוב זה נפוץ ובטוח בדרך כלל לשימוש לטווח קצר.',
    'Safe combination for cold/allergy symptoms. Limit nasal spray to 5-7 days to avoid rebound congestion.',
    'Sichere Kombination für Erkältungs-/Allergiesymptome. Nasenspray auf 5-7 Tage begrenzen, um Rebound-Verstopfung zu vermeiden.',
    'שילוב בטוח לתסמיני הצטננות/אלרגיה. הגבילו תרסיס לאף ל-5-7 ימים כדי להימנע מגודש חוזר.'
);

SELECT insert_drug_interaction(
    'Loratadine 10mg', 'Xylometazoline Nasal Spray 0.1%', 'mild',
    'Effective combination for allergic rhinitis with nasal congestion.',
    'Wirksame Kombination bei allergischer Rhinitis mit Nasenverstopfung.',
    'שילוב יעיל לנזלת אלרגית עם גודש באף.',
    'Good short-term combination. For long-term allergy control, use antihistamine alone or with nasal steroids.',
    'Gute Kurzzeitkombination. Für langfristige Allergiekontrolle Antihistaminikum allein oder mit nasalen Steroiden verwenden.',
    'שילוב טוב לטווח קצר. לשליטה באלרגיה לטווח ארוך, השתמשו באנטיהיסטמין לבדו או עם סטרואידים לאף.'
);

-- =====================================================
-- Antihistamines + Nasal Steroids
-- =====================================================

SELECT insert_drug_interaction(
    'Cetirizine 10mg', 'Fluticasone Nasal Spray 50mcg', 'mild',
    'Excellent combination for allergic rhinitis. Different mechanisms provide complementary relief.',
    'Hervorragende Kombination bei allergischer Rhinitis. Verschiedene Mechanismen bieten komplementäre Linderung.',
    'שילוב מצוין לנזלת אלרגית. מנגנונים שונים מספקים הקלה משלימה.',
    'Recommended combination for moderate-severe allergies. Safe for long-term use.',
    'Empfohlene Kombination bei mittelschweren bis schweren Allergien. Sicher für langfristige Anwendung.',
    'שילוב מומלץ לאלרגיות בינוניות-קשות. בטוח לשימוש ארוך טווח.'
);

SELECT insert_drug_interaction(
    'Fexofenadine 180mg', 'Mometasone Nasal Spray 50mcg', 'mild',
    'Synergistic combination for hay fever and perennial allergic rhinitis.',
    'Synergistische Kombination bei Heuschnupfen und ganzjähriger allergischer Rhinitis.',
    'שילוב סינרגיסטי לקדחת השחת ונזלת אלרגית רב-עונתית.',
    'This is often the recommended approach for difficult-to-control allergies.',
    'Dies ist oft der empfohlene Ansatz bei schwer kontrollierbaren Allergien.',
    'זו לעתים קרובות הגישה המומלצת לאלרגיות קשות לשליטה.'
);

SELECT insert_drug_interaction(
    'Desloratadine 5mg', 'Azelastine Nasal Spray 137mcg', 'mild',
    'Dual antihistamine approach - oral plus topical. Can be very effective.',
    'Dualer Antihistamin-Ansatz - oral plus topisch. Kann sehr wirksam sein.',
    'גישת אנטיהיסטמין כפולה - פומית בתוספת מקומית. יכולה להיות יעילה מאוד.',
    'This combination provides fast and sustained allergy relief. Azelastine may cause bitter taste.',
    'Diese Kombination bietet schnelle und anhaltende Allergielinderung. Azelastin kann bitteren Geschmack verursachen.',
    'שילוב זה מספק הקלה מהירה ומתמשכת מאלרגיה. אזלסטין עלול לגרום לטעם מר.'
);

-- =====================================================
-- Antihistamines + Eye Drops
-- =====================================================

SELECT insert_drug_interaction(
    'Cetirizine 10mg', 'Ketotifen Eye Drops 0.025%', 'mild',
    'Systemic plus topical antihistamine. Effective for allergic conjunctivitis.',
    'Systemisches plus topisches Antihistaminikum. Wirksam bei allergischer Konjunktivitis.',
    'אנטיהיסטמין מערכתי בתוספת מקומי. יעיל לדלקת לחמית אלרגית.',
    'Good combination for eye allergy symptoms. Oral antihistamine alone often insufficient for eye symptoms.',
    'Gute Kombination für Augenallergiesymptome. Orales Antihistaminikum allein oft unzureichend für Augensymptome.',
    'שילוב טוב לתסמיני אלרגיה בעיניים. אנטיהיסטמין פומי לבדו לעתים קרובות לא מספיק לתסמיני עיניים.'
);

SELECT insert_drug_interaction(
    'Loratadine 10mg', 'Olopatadine Eye Drops 0.1%', 'mild',
    'Complementary approach for allergies affecting eyes. Both are well-tolerated.',
    'Komplementärer Ansatz bei Allergien, die die Augen betreffen. Beide sind gut verträglich.',
    'גישה משלימה לאלרגיות המשפיעות על העיניים. שניהם נסבלים היטב.',
    'Use together during allergy season for comprehensive relief. Safe long-term combination.',
    'Während der Allergiesaison zusammen verwenden für umfassende Linderung. Sichere Langzeitkombination.',
    'השתמשו יחד בעונת האלרגיות להקלה מקיפה. שילוב בטוח לטווח ארוך.'
);

-- =====================================================
-- Antihistamines + PPIs
-- =====================================================

SELECT insert_drug_interaction(
    'Cetirizine 10mg', 'Omeprazole 20mg', 'mild',
    'No significant interaction. Safe to use together.',
    'Keine signifikante Wechselwirkung. Sichere gemeinsame Anwendung.',
    'אין אינטראקציה משמעותית. בטוח לשימוש יחד.',
    'Can be taken together without timing concerns.',
    'Können ohne zeitliche Bedenken zusammen eingenommen werden.',
    'ניתן לקחת יחד ללא חששות תזמון.'
);

SELECT insert_drug_interaction(
    'Fexofenadine 180mg', 'Pantoprazole 20mg', 'mild',
    'No clinically relevant interaction between these medications.',
    'Keine klinisch relevante Wechselwirkung zwischen diesen Medikamenten.',
    'אין אינטראקציה רלוונטית קלינית בין תרופות אלה.',
    'Safe combination. Take fexofenadine with water on an empty stomach for best absorption.',
    'Sichere Kombination. Fexofenadin mit Wasser auf nüchternen Magen einnehmen für beste Absorption.',
    'שילוב בטוח. קחו פקסופנדין עם מים על בטן ריקה לספיגה מיטבית.'
);

-- =====================================================
-- Antihistamines + Antacids
-- =====================================================

SELECT insert_drug_interaction(
    'Fexofenadine 180mg', 'Maalox Suspension', 'moderate',
    'Aluminum and magnesium antacids reduce fexofenadine absorption by up to 40%.',
    'Aluminium- und Magnesiumantazida reduzieren die Fexofenadin-Absorption um bis zu 40%.',
    'נוגדי חומצה מאלומיניום ומגנזיום מפחיתים את ספיגת הפקסופנדין עד 40%.',
    'Take fexofenadine 2 hours before or 4 hours after antacids.',
    'Fexofenadin 2 Stunden vor oder 4 Stunden nach Antazida einnehmen.',
    'קחו פקסופנדין שעתיים לפני או 4 שעות אחרי נוגדי חומצה.'
);

-- =====================================================
-- Antihistamines + Pain Medications
-- =====================================================

SELECT insert_drug_interaction(
    'Cetirizine 10mg', 'Ibuprofen 400mg', 'mild',
    'No significant interaction. Safe combination for allergies with pain.',
    'Keine signifikante Wechselwirkung. Sichere Kombination bei Allergien mit Schmerzen.',
    'אין אינטראקציה משמעותית. שילוב בטוח לאלרגיות עם כאב.',
    'Can be taken together. Watch for stomach upset from ibuprofen.',
    'Können zusammen eingenommen werden. Achten Sie auf Magenprobleme durch Ibuprofen.',
    'ניתן לקחת יחד. שימו לב לבעיות קיבה מאיבופרופן.'
);

SELECT insert_drug_interaction(
    'Diphenhydramine 50mg', 'Paracetamol/Codeine 500/30mg', 'severe',
    'Both cause CNS depression. Diphenhydramine enhances codeine sedation significantly.',
    'Beide verursachen ZNS-Depression. Diphenhydramin verstärkt die Codein-Sedierung erheblich.',
    'שניהם גורמים לדיכוי CNS. דיפנהידרמין מגביר משמעותית את ההרגעה של קודאין.',
    'Avoid this combination or use only under medical supervision with reduced doses.',
    'Vermeiden Sie diese Kombination oder verwenden Sie sie nur unter ärztlicher Aufsicht mit reduzierten Dosen.',
    'הימנעו משילוב זה או השתמשו רק תחת פיקוח רפואי עם מינונים מופחתים.'
);

SELECT insert_drug_interaction(
    'Loratadine 10mg', 'Paracetamol 500mg', 'mild',
    'No interaction. Common and safe combination for cold symptoms.',
    'Keine Wechselwirkung. Häufige und sichere Kombination bei Erkältungssymptomen.',
    'אין אינטראקציה. שילוב נפוץ ובטוח לתסמיני הצטננות.',
    'Safe to use together. Available as combination products in some countries.',
    'Sicher zusammen zu verwenden. In einigen Ländern als Kombinationsprodukte erhältlich.',
    'בטוח לשימוש יחד. זמין כמוצרי שילוב בכמה מדינות.'
);

-- =====================================================
-- Special Warnings for Elderly
-- =====================================================

SELECT insert_drug_interaction(
    'Diphenhydramine 50mg', 'Dimetindene 1mg', 'severe',
    'First-generation antihistamines have strong anticholinergic effects. Risk of confusion, urinary retention, and falls in elderly.',
    'Antihistaminika der ersten Generation haben starke anticholinerge Wirkungen. Risiko von Verwirrung, Harnverhalt und Stürzen bei älteren Menschen.',
    'אנטיהיסטמינים מהדור הראשון יש להם השפעות אנטיכולינרגיות חזקות. סיכון לבלבול, אצירת שתן ונפילות בקשישים.',
    'In elderly patients, use second-generation antihistamines (cetirizine, loratadine) instead.',
    'Bei älteren Patienten stattdessen Antihistaminika der zweiten Generation (Cetirizin, Loratadin) verwenden.',
    'במטופלים קשישים, השתמשו באנטיהיסטמינים מהדור השני (צטיריזין, לוראטדין) במקום.'
);

