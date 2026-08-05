-- =====================================================
-- DRUG INTERACTIONS: Proton Pump Inhibitors (PPIs)
-- =====================================================

-- =====================================================
-- PPI + PPI (Never Combine)
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Pantoprazole 20mg', 'moderate',
    'Using two PPIs together provides no additional benefit and increases side effect risk.',
    'Die Verwendung von zwei PPIs zusammen bietet keinen zusätzlichen Nutzen und erhöht das Nebenwirkungsrisiko.',
    'שימוש בשני PPIs יחד לא מספק תועלת נוספת ומגביר את הסיכון לתופעות לוואי.',
    'Use only one PPI. If one is ineffective, try a different PPI or increase the dose of the current one.',
    'Verwenden Sie nur einen PPI. Wenn einer unwirksam ist, versuchen Sie einen anderen PPI oder erhöhen Sie die Dosis des aktuellen.',
    'השתמשו רק ב-PPI אחד. אם אחד לא יעיל, נסו PPI אחר או הגדילו את המינון של הנוכחי.'
);

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Esomeprazole 20mg', 'moderate',
    'Esomeprazole is the active isomer of omeprazole. No benefit from combining.',
    'Esomeprazol ist das aktive Isomer von Omeprazol. Kein Nutzen durch Kombination.',
    'אסומפרזול הוא האיזומר הפעיל של אומפרזול. אין תועלת משילוב.',
    'Choose one. Esomeprazole may work better for some patients who don''t respond to omeprazole.',
    'Wählen Sie eines. Esomeprazol kann bei einigen Patienten besser wirken, die nicht auf Omeprazol ansprechen.',
    'בחרו אחד. אסומפרזול עשוי לעבוד טוב יותר עבור חלק מהמטופלים שלא מגיבים לאומפרזול.'
);

-- =====================================================
-- PPI + H2 Blockers
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Famotidine 20mg', 'moderate',
    'Both reduce stomach acid through different mechanisms. Combining may be beneficial in specific cases but requires medical guidance.',
    'Beide reduzieren Magensäure durch verschiedene Mechanismen. Eine Kombination kann in bestimmten Fällen vorteilhaft sein, erfordert aber ärztliche Anleitung.',
    'שניהם מפחיתים חומצת קיבה דרך מנגנונים שונים. שילוב עשוי להיות מועיל במקרים ספציפיים אך דורש הנחיה רפואית.',
    'Generally not recommended together. If needed, take famotidine at bedtime and PPI in the morning.',
    'Generell nicht zusammen empfohlen. Bei Bedarf Famotidin zur Schlafenszeit und PPI morgens einnehmen.',
    'בדרך כלל לא מומלץ יחד. אם צריך, קחו פמוטידין לפני השינה ו-PPI בבוקר.'
);

SELECT insert_drug_interaction(
    'Pantoprazole 20mg', 'Famotidine 20mg', 'moderate',
    'Dual acid suppression. Usually unnecessary but sometimes used for refractory GERD.',
    'Duale Säureunterdrückung. Normalerweise unnötig, aber manchmal bei refraktärem GERD verwendet.',
    'דיכוי חומצה כפול. בדרך כלל מיותר אבל לפעמים משמש לריפלוקס עמיד.',
    'See a doctor if single therapy is not controlling symptoms. Don''t self-combine.',
    'Suchen Sie einen Arzt auf, wenn die Einzeltherapie die Symptome nicht kontrolliert. Nicht selbst kombinieren.',
    'פנו לרופא אם טיפול יחיד לא שולט בתסמינים. אל תשלבו בעצמכם.'
);

-- =====================================================
-- PPI + Antacids
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Maalox Suspension', 'mild',
    'Antacids provide immediate relief while PPI takes 1-4 days for full effect. Can be used together.',
    'Antazida bieten sofortige Linderung, während PPIs 1-4 Tage für die volle Wirkung brauchen. Können zusammen verwendet werden.',
    'נוגדי חומצה מספקים הקלה מיידית בעוד PPI לוקח 1-4 ימים להשפעה מלאה. ניתן להשתמש יחד.',
    'Take antacid for immediate symptom relief. Space doses: antacid 1 hour before or 2 hours after PPI.',
    'Nehmen Sie Antazida zur sofortigen Symptomlinderung. Abstand halten: Antazida 1 Stunde vor oder 2 Stunden nach PPI.',
    'קחו נוגד חומצה להקלה מיידית. שמרו מרווח: נוגד חומצה שעה לפני או שעתיים אחרי PPI.'
);

SELECT insert_drug_interaction(
    'Pantoprazole 20mg', 'Gaviscon Liquid', 'mild',
    'Gaviscon forms a raft on stomach contents. Can be used with PPIs for breakthrough symptoms.',
    'Gaviscon bildet ein Floß auf dem Mageninhalt. Kann mit PPIs bei Durchbruchssymptomen verwendet werden.',
    'גביסקון יוצר רפסודה על תכולת הקיבה. ניתן להשתמש עם PPIs לתסמיני פריצה.',
    'Gaviscon is particularly useful after meals and at bedtime. Safe with PPIs.',
    'Gaviscon ist besonders nützlich nach den Mahlzeiten und zur Schlafenszeit. Sicher mit PPIs.',
    'גביסקון שימושי במיוחד אחרי ארוחות ולפני השינה. בטוח עם PPIs.'
);

SELECT insert_drug_interaction(
    'Esomeprazole 20mg', 'Rennie Antacid', 'mild',
    'Calcium-based antacids can slightly reduce PPI absorption but effect is minimal.',
    'Kalziumbasierte Antazida können die PPI-Absorption leicht reduzieren, aber der Effekt ist minimal.',
    'נוגדי חומצה מבוססי סידן יכולים להפחית מעט את ספיגת PPI אך ההשפעה מינימלית.',
    'Can be combined. Take antacid as needed for immediate relief.',
    'Können kombiniert werden. Antazida bei Bedarf zur sofortigen Linderung einnehmen.',
    'ניתן לשלב. קחו נוגד חומצה לפי הצורך להקלה מיידית.'
);

-- =====================================================
-- PPI + Iron Supplements
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Iron Supplement 100mg', 'moderate',
    'PPIs reduce stomach acid needed for iron absorption. Can lead to iron deficiency with long-term use.',
    'PPIs reduzieren die Magensäure, die für die Eisenaufnahme benötigt wird. Kann bei langfristiger Anwendung zu Eisenmangel führen.',
    'PPIs מפחיתים חומצת קיבה הדרושה לספיגת ברזל. יכול להוביל למחסור בברזל בשימוש ארוך טווח.',
    'Take iron supplement with vitamin C to enhance absorption. Consider iron-rich foods. Monitor ferritin levels.',
    'Eisenpräparat mit Vitamin C einnehmen, um die Absorption zu verbessern. Eisenreiche Lebensmittel in Betracht ziehen. Ferritinspiegel überwachen.',
    'קחו תוסף ברזל עם ויטמין C לשיפור הספיגה. שקלו מאכלים עשירים בברזל. עקבו אחר רמות פריטין.'
);

SELECT insert_drug_interaction(
    'Pantoprazole 20mg', 'Iron Supplement 100mg', 'moderate',
    'Reduced acid environment impairs conversion of ferric to ferrous iron.',
    'Eine reduzierte Säureumgebung beeinträchtigt die Umwandlung von Eisen-III zu Eisen-II.',
    'סביבה מופחתת חומצה פוגעת בהמרת ברזל פריק לברזל פרוס.',
    'Take iron on an empty stomach if tolerated, or with orange juice. Space iron 2 hours from PPI.',
    'Eisen auf nüchternen Magen einnehmen, wenn verträglich, oder mit Orangensaft. Eisen 2 Stunden vom PPI entfernt einnehmen.',
    'קחו ברזל על בטן ריקה אם נסבל, או עם מיץ תפוזים. שמרו מרווח של שעתיים מ-PPI.'
);

-- =====================================================
-- PPI + Calcium Supplements
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Calcium + Vitamin D3 600mg/400IU', 'moderate',
    'Long-term PPI use may reduce calcium absorption and increase fracture risk.',
    'Langfristige PPI-Anwendung kann die Kalziumaufnahme reduzieren und das Frakturrisiko erhöhen.',
    'שימוש ארוך טווח ב-PPI עלול להפחית ספיגת סידן ולהגביר סיכון לשברים.',
    'Use calcium citrate instead of carbonate (better absorbed in low-acid environment). Ensure adequate vitamin D.',
    'Calciumcitrat anstelle von Carbonat verwenden (besser absorbiert in säurearmer Umgebung). Ausreichend Vitamin D sicherstellen.',
    'השתמשו בסידן ציטראט במקום קרבונט (נספג טוב יותר בסביבה דלת חומצה). ודאו ויטמין D מספיק.'
);

-- =====================================================
-- PPI + Vitamin B12
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Vitamin B12 1000mcg', 'moderate',
    'PPIs reduce B12 absorption from food by decreasing stomach acid. Supplements less affected.',
    'PPIs reduzieren die B12-Aufnahme aus der Nahrung durch Verringerung der Magensäure. Supplemente weniger betroffen.',
    'PPIs מפחיתים ספיגת B12 מהמזון על ידי הפחתת חומצת הקיבה. תוספים מושפעים פחות.',
    'Consider B12 supplementation with long-term PPI use. Annual B12 level monitoring recommended.',
    'Bei langfristiger PPI-Anwendung B12-Supplementierung erwägen. Jährliche B12-Spiegelüberwachung empfohlen.',
    'שקלו תוספי B12 עם שימוש ארוך טווח ב-PPI. מומלץ מעקב שנתי אחר רמות B12.'
);

SELECT insert_drug_interaction(
    'Pantoprazole 20mg', 'Vitamin B12 1000mcg', 'moderate',
    'Risk of B12 deficiency increases with duration of PPI therapy.',
    'Das Risiko eines B12-Mangels steigt mit der Dauer der PPI-Therapie.',
    'הסיכון למחסור ב-B12 עולה עם משך הטיפול ב-PPI.',
    'Sublingual B12 supplements bypass stomach absorption issues. Good option for PPI users.',
    'Sublinguale B12-Präparate umgehen Magenabsorptionsprobleme. Gute Option für PPI-Anwender.',
    'תוספי B12 תת-לשוניים עוקפים בעיות ספיגה בקיבה. אפשרות טובה למשתמשי PPI.'
);

-- =====================================================
-- PPI + Magnesium
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Magnesium 400mg', 'moderate',
    'Long-term PPI use associated with hypomagnesemia. Supplementation may be needed.',
    'Langfristige PPI-Anwendung mit Hypomagnesiämie verbunden. Supplementierung kann erforderlich sein.',
    'שימוש ארוך טווח ב-PPI קשור להיפומגנזמיה. ייתכן שתידרש תוספת.',
    'Monitor for muscle cramps, weakness, or irregular heartbeat. Consider magnesium supplementation.',
    'Auf Muskelkrämpfe, Schwäche oder unregelmäßigen Herzschlag achten. Magnesiumsupplementierung erwägen.',
    'עקבו אחר התכווצויות שרירים, חולשה או פעימות לב לא סדירות. שקלו תוספי מגנזיום.'
);

-- =====================================================
-- PPI + Clopidogrel (Important Warning)
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Aspirin 500mg', 'mild',
    'PPIs actually protect against aspirin-induced stomach damage. Beneficial combination.',
    'PPIs schützen tatsächlich vor Aspirin-induziertem Magenschaden. Vorteilhafte Kombination.',
    'PPIs למעשה מגנים מפני נזק לקיבה הנגרם על ידי אספירין. שילוב מועיל.',
    'Recommended for patients on long-term aspirin therapy to prevent ulcers and GI bleeding.',
    'Empfohlen für Patienten unter langfristiger Aspirin-Therapie zur Vorbeugung von Geschwüren und GI-Blutungen.',
    'מומלץ למטופלים בטיפול אספירין ארוך טווח למניעת כיבים ודימום GI.'
);

-- =====================================================
-- PPI + Thyroid Medications
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Levothyroxine 100mcg', 'moderate',
    'PPIs can reduce levothyroxine absorption. May need dose adjustment.',
    'PPIs können die Levothyroxin-Absorption reduzieren. Dosisanpassung kann erforderlich sein.',
    'PPIs יכולים להפחית את ספיגת לבותירוקסין. ייתכן שיידרש התאמת מינון.',
    'Take levothyroxine on empty stomach, at least 4 hours before PPI. Monitor TSH levels.',
    'Levothyroxin auf nüchternen Magen nehmen, mindestens 4 Stunden vor PPI. TSH-Spiegel überwachen.',
    'קחו לבותירוקסין על בטן ריקה, לפחות 4 שעות לפני PPI. עקבו אחר רמות TSH.'
);

-- =====================================================
-- PPI + Metformin
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Metformin 500mg', 'mild',
    'PPIs may increase metformin absorption slightly, but this is rarely clinically significant.',
    'PPIs können die Metformin-Absorption leicht erhöhen, aber dies ist selten klinisch signifikant.',
    'PPIs עשויים להגביר מעט את ספיגת המטפורמין, אך זה לעתים רחוקות משמעותי קלינית.',
    'No dose adjustment usually needed. Monitor blood glucose as usual.',
    'Normalerweise keine Dosisanpassung erforderlich. Blutzucker wie üblich überwachen.',
    'בדרך כלל לא נדרשת התאמת מינון. עקבו אחר רמות סוכר בדם כרגיל.'
);

-- =====================================================
-- PPI + Bisphosphonates (Bone medications)
-- =====================================================

SELECT insert_drug_interaction(
    'Omeprazole 20mg', 'Alendronate 70mg', 'moderate',
    'PPIs may reduce bisphosphonate efficacy and both increase fracture risk independently.',
    'PPIs können die Bisphosphonat-Wirksamkeit reduzieren und beide erhöhen unabhängig das Frakturrisiko.',
    'PPIs עשויים להפחית את יעילות הביספוספונט ושניהם מגבירים את סיכון השבר באופן עצמאי.',
    'Take alendronate on empty stomach with plain water, wait 30 min before eating or other medications.',
    'Alendronat auf nüchternen Magen mit klarem Wasser nehmen, 30 Min. vor dem Essen oder anderen Medikamenten warten.',
    'קחו אלנדרונט על בטן ריקה עם מים רגילים, המתינו 30 דקות לפני אכילה או תרופות אחרות.'
);

-- =====================================================
-- PPI + NSAIDs (Protective - Already covered but important)
-- =====================================================

SELECT insert_drug_interaction(
    'Pantoprazole 20mg', 'Ibuprofen 400mg', 'mild',
    'PPI provides important gastroprotection for NSAID users.',
    'PPI bietet wichtigen Magenschutz für NSAID-Anwender.',
    'PPI מספק הגנה חשובה על הקיבה למשתמשי NSAID.',
    'Take PPI 30-60 minutes before NSAID. Essential for anyone using NSAIDs regularly.',
    'PPI 30-60 Minuten vor NSAID nehmen. Unerlässlich für jeden, der regelmäßig NSAIDs verwendet.',
    'קחו PPI 30-60 דקות לפני NSAID. חיוני לכל מי שמשתמש ב-NSAIDs באופן קבוע.'
);

SELECT insert_drug_interaction(
    'Esomeprazole 20mg', 'Naproxen 250mg', 'mild',
    'This combination is available as a fixed-dose product (Vimovo) for those needing regular NSAID use.',
    'Diese Kombination ist als Festdosisprodukt (Vimovo) für diejenigen erhältlich, die regelmäßig NSAIDs benötigen.',
    'שילוב זה זמין כמוצר במינון קבוע (Vimovo) לאלה הזקוקים לשימוש קבוע ב-NSAID.',
    'Excellent combination for arthritis patients who need daily NSAID therapy.',
    'Hervorragende Kombination für Arthritis-Patienten, die eine tägliche NSAID-Therapie benötigen.',
    'שילוב מצוין למטופלי דלקת פרקים הזקוקים לטיפול יומי ב-NSAID.'
);

