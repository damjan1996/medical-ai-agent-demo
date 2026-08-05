-- =====================================================
-- SYMPTOM_MEDICATIONS - Linking Symptoms to Medications
-- =====================================================
-- This script creates associations between symptoms and their recommended medications
-- Run AFTER medications and symptoms have been inserted

-- Create a function to safely insert symptom-medication mappings
CREATE OR REPLACE FUNCTION insert_symptom_medication(
    p_symptom_name TEXT,
    p_medication_name TEXT,
    p_effectiveness INTEGER,
    p_is_first_choice BOOLEAN,
    p_notes_en TEXT,
    p_notes_de TEXT,
    p_notes_he TEXT,
    p_contraindications TEXT[]
) RETURNS VOID AS $$
DECLARE
    v_symptom_id UUID;
    v_medication_id UUID;
BEGIN
    SELECT id INTO v_symptom_id FROM public.symptoms WHERE name_en = p_symptom_name LIMIT 1;
    SELECT id INTO v_medication_id FROM public.medications WHERE name_en = p_medication_name LIMIT 1;

    IF v_symptom_id IS NOT NULL AND v_medication_id IS NOT NULL THEN
        INSERT INTO public.symptom_medications (
            symptom_id, medication_id, effectiveness_rating, is_first_choice,
            notes_en, notes_de, notes_he, contraindications
        ) VALUES (
            v_symptom_id, v_medication_id, p_effectiveness, p_is_first_choice,
            p_notes_en, p_notes_de, p_notes_he, p_contraindications
        ) ON CONFLICT (symptom_id, medication_id) DO NOTHING;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- HEADACHE MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Tension Headache', 'Paracetamol 500mg', 5, true,
    'First-line treatment for tension headaches. Gentle on stomach.',
    'Mittel der ersten Wahl bei Spannungskopfschmerzen. Magenfreundlich.',
    'טיפול קו ראשון לכאבי ראש מתח. עדין לקיבה.',
    ARRAY['Liver disease', 'Alcohol abuse']
);

SELECT insert_symptom_medication(
    'Tension Headache', 'Ibuprofen 400mg', 4, false,
    'Effective for moderate headaches. Take with food.',
    'Wirksam bei mittleren Kopfschmerzen. Mit Nahrung einnehmen.',
    'יעיל לכאבי ראש בינוניים. קחו עם אוכל.',
    ARRAY['Stomach ulcers', 'Kidney disease', 'Aspirin allergy']
);

SELECT insert_symptom_medication(
    'Tension Headache', 'Aspirin 500mg', 4, false,
    'Good for occasional headaches. Avoid if under 16.',
    'Gut für gelegentliche Kopfschmerzen. Vermeiden unter 16 Jahren.',
    'טוב לכאבי ראש מזדמנים. הימנעו מתחת לגיל 16.',
    ARRAY['Under 16 years', 'Bleeding disorders', 'Aspirin allergy']
);

SELECT insert_symptom_medication(
    'Migraine', 'Ibuprofen 400mg', 4, true,
    'Take at first sign of migraine. Most effective early.',
    'Bei ersten Anzeichen einer Migräne einnehmen. Am wirksamsten früh.',
    'קחו בסימן הראשון של מיגרנה. היעיל ביותר מוקדם.',
    ARRAY['Stomach ulcers', 'Heart disease']
);

SELECT insert_symptom_medication(
    'Migraine', 'Paracetamol 1000mg', 4, false,
    'Higher dose for moderate migraines.',
    'Höhere Dosis für mittlere Migräne.',
    'מינון גבוה יותר למיגרנות בינוניות.',
    ARRAY['Liver disease']
);

SELECT insert_symptom_medication(
    'Migraine', 'Naproxen 500mg', 4, false,
    'Long-acting option for sustained relief.',
    'Langwirksame Option für anhaltende Linderung.',
    'אפשרות ארוכת פעולה להקלה מתמשכת.',
    ARRAY['Heart disease', 'Kidney disease', 'Stomach problems']
);

-- =====================================================
-- BACK PAIN MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Lower Back Pain', 'Ibuprofen 400mg', 5, true,
    'Anti-inflammatory action helps with back pain. Use short-term.',
    'Entzündungshemmende Wirkung hilft bei Rückenschmerzen. Kurzzeitig anwenden.',
    'פעולה נוגדת דלקת עוזרת לכאבי גב. השתמשו לטווח קצר.',
    ARRAY['Stomach ulcers', 'Kidney disease']
);

SELECT insert_symptom_medication(
    'Lower Back Pain', 'Naproxen 250mg', 4, false,
    'Longer lasting than ibuprofen. Fewer doses needed per day.',
    'Länger anhaltend als Ibuprofen. Weniger Dosen pro Tag nötig.',
    'נמשך יותר זמן מאיבופרופן. פחות מנות נדרשות ביום.',
    ARRAY['Heart disease', 'Stomach problems']
);

SELECT insert_symptom_medication(
    'Lower Back Pain', 'Diclofenac Gel 1%', 5, true,
    'Topical option for localized pain. Lower systemic side effects.',
    'Topische Option für lokalisierten Schmerz. Weniger systemische Nebenwirkungen.',
    'אפשרות מקומית לכאב מקומי. פחות תופעות לוואי מערכתיות.',
    ARRAY['Open wounds', 'Eczema on application area']
);

SELECT insert_symptom_medication(
    'Lower Back Pain', 'Paracetamol 1000mg', 3, false,
    'Safer option for those who cannot take NSAIDs.',
    'Sicherere Option für diejenigen, die keine NSAR nehmen können.',
    'אפשרות בטוחה יותר למי שלא יכול לקחת NSAIDs.',
    ARRAY['Liver disease']
);

-- =====================================================
-- NECK PAIN MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Neck Pain', 'Ibuprofen 400mg', 4, true,
    'Reduces inflammation and pain. Take with food.',
    'Reduziert Entzündung und Schmerzen. Mit Nahrung einnehmen.',
    'מפחית דלקת וכאב. קחו עם אוכל.',
    ARRAY['Stomach ulcers', 'Kidney disease']
);

SELECT insert_symptom_medication(
    'Neck Pain', 'Diclofenac Gel 1%', 5, true,
    'Apply directly to neck. Massage gently.',
    'Direkt auf den Nacken auftragen. Sanft einmassieren.',
    'מרחו ישירות על הצוואר. עסו בעדינות.',
    ARRAY['Open wounds']
);

SELECT insert_symptom_medication(
    'Neck Pain', 'Menthol Pain Relief Balm', 4, false,
    'Cooling effect provides quick relief.',
    'Kühlender Effekt sorgt für schnelle Linderung.',
    'אפקט מקרר מספק הקלה מהירה.',
    ARRAY['Open wounds', 'Sensitive skin']
);

-- =====================================================
-- JOINT AND MUSCLE PAIN MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Joint Pain', 'Ibuprofen 400mg', 5, true,
    'Reduces joint inflammation effectively.',
    'Reduziert Gelenkentzündung effektiv.',
    'מפחית דלקת מפרקים ביעילות.',
    ARRAY['Stomach ulcers', 'Kidney disease', 'Heart disease']
);

SELECT insert_symptom_medication(
    'Joint Pain', 'Diclofenac Gel 1%', 5, true,
    'Topical application directly to affected joint.',
    'Lokale Anwendung direkt auf das betroffene Gelenk.',
    'מריחה מקומית ישירות על המפרק הפגוע.',
    ARRAY['Open wounds']
);

SELECT insert_symptom_medication(
    'Joint Pain', 'Glucosamine Chondroitin Complex', 4, false,
    'For long-term joint support. Takes weeks to see effect.',
    'Für langfristige Gelenkunterstützung. Dauert Wochen bis zur Wirkung.',
    'לתמיכה ארוכת טווח במפרקים. לוקח שבועות לראות השפעה.',
    ARRAY['Shellfish allergy (check source)']
);

SELECT insert_symptom_medication(
    'Muscle Pain', 'Ibuprofen 400mg', 5, true,
    'Effective for exercise-related muscle pain.',
    'Wirksam bei sportbedingten Muskelschmerzen.',
    'יעיל לכאבי שרירים הקשורים לפעילות גופנית.',
    ARRAY['Stomach ulcers']
);

SELECT insert_symptom_medication(
    'Muscle Pain', 'Diclofenac Gel 1%', 5, true,
    'Apply to sore muscles. Massage in well.',
    'Auf schmerzende Muskeln auftragen. Gut einmassieren.',
    'מרחו על שרירים כואבים. עסו היטב.',
    ARRAY['Open wounds']
);

SELECT insert_symptom_medication(
    'Muscle Pain', 'Menthol Pain Relief Balm', 4, false,
    'Cooling sensation helps muscle soreness.',
    'Kühlende Empfindung hilft bei Muskelkater.',
    'תחושת קירור עוזרת לכאבי שרירים.',
    ARRAY['Sensitive skin']
);

SELECT insert_symptom_medication(
    'Muscle Pain', 'Magnesium 400mg', 3, false,
    'May help with muscle cramps and recovery.',
    'Kann bei Muskelkrämpfen und Erholung helfen.',
    'עשוי לעזור לעוויתות שרירים והתאוששות.',
    ARRAY['Kidney disease']
);

-- =====================================================
-- MENSTRUAL CRAMPS MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Menstrual Cramps', 'Ibuprofen 400mg', 5, true,
    'Start taking 1-2 days before period begins for best results.',
    'Für beste Ergebnisse 1-2 Tage vor Periodenbeginn einnehmen.',
    'התחילו לקחת 1-2 ימים לפני תחילת המחזור לתוצאות הטובות ביותר.',
    ARRAY['Stomach ulcers']
);

SELECT insert_symptom_medication(
    'Menstrual Cramps', 'Naproxen 250mg', 5, true,
    'Longer acting - fewer doses needed.',
    'Länger wirkend - weniger Dosen nötig.',
    'ארוך פעולה יותר - פחות מנות נדרשות.',
    ARRAY['Heart disease', 'Stomach problems']
);

SELECT insert_symptom_medication(
    'Menstrual Cramps', 'Paracetamol 500mg', 3, false,
    'Safer option but less effective for cramps.',
    'Sicherere Option aber weniger wirksam bei Krämpfen.',
    'אפשרות בטוחה יותר אך פחות יעילה לכאבים.',
    ARRAY['Liver disease']
);

SELECT insert_symptom_medication(
    'Menstrual Cramps', 'Hyoscine Butylbromide 10mg', 4, false,
    'Antispasmodic for uterine cramps.',
    'Krampflöser für Uteruskrämpfe.',
    'נוגד עוויתות להתכווצויות רחם.',
    ARRAY['Glaucoma', 'Heart conditions']
);

-- =====================================================
-- COLD AND FLU MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Runny Nose', 'Xylometazoline Nasal Spray 0.1%', 5, true,
    'Fast relief for blocked and runny nose. Max 7 days use.',
    'Schnelle Linderung bei verstopfter und laufender Nase. Max. 7 Tage.',
    'הקלה מהירה לאף סתום ונזלת. מקסימום 7 ימים.',
    ARRAY['High blood pressure', 'Glaucoma']
);

SELECT insert_symptom_medication(
    'Runny Nose', 'Cetirizine 10mg', 4, false,
    'For allergic runny nose. Once daily dosing.',
    'Für allergische Rhinitis. Einmal täglich.',
    'לנזלת אלרגית. מינון פעם ביום.',
    ARRAY['Severe kidney disease']
);

SELECT insert_symptom_medication(
    'Nasal Congestion', 'Xylometazoline Nasal Spray 0.1%', 5, true,
    'Opens nasal passages quickly. Do not overuse.',
    'Öffnet Nasenwege schnell. Nicht übermäßig verwenden.',
    'פותח את מעברי האף מהר. אל תשתמשו יתר על המידה.',
    ARRAY['High blood pressure', 'Glaucoma']
);

SELECT insert_symptom_medication(
    'Nasal Congestion', 'Saline Nasal Spray', 4, true,
    'Safe natural option. Can use frequently.',
    'Sichere natürliche Option. Kann häufig verwendet werden.',
    'אפשרות טבעית בטוחה. ניתן להשתמש לעתים קרובות.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Nasal Congestion', 'Day Cold & Flu Relief', 4, false,
    'Multi-symptom relief including congestion.',
    'Linderung mehrerer Symptome einschließlich Verstopfung.',
    'הקלה ממספר תסמינים כולל גודש.',
    ARRAY['High blood pressure', 'Heart disease']
);

SELECT insert_symptom_medication(
    'Sore Throat', 'Sore Throat Lozenges Honey & Lemon', 5, true,
    'Soothes throat and provides antiseptic action.',
    'Beruhigt den Hals und wirkt antiseptisch.',
    'מרגיע את הגרון ומספק פעולה אנטיספטית.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Sore Throat', 'Throat Spray Lidocaine', 4, false,
    'Numbs throat for quick pain relief.',
    'Betäubt den Hals für schnelle Schmerzlinderung.',
    'מרדים את הגרון להקלה מהירה על כאב.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Sore Throat', 'Paracetamol 500mg', 4, false,
    'Helps with throat pain and fever.',
    'Hilft bei Halsschmerzen und Fieber.',
    'עוזר לכאב גרון וחום.',
    ARRAY['Liver disease']
);

SELECT insert_symptom_medication(
    'Cough', 'ACC 600mg Effervescent', 4, true,
    'Thins mucus for productive coughs.',
    'Verdünnt Schleim bei produktivem Husten.',
    'מדלל ליחה לשיעול פרודוקטיבי.',
    ARRAY['Asthma (use with caution)']
);

SELECT insert_symptom_medication(
    'Cough', 'Ambroxol 30mg', 4, true,
    'Helps loosen and clear mucus.',
    'Hilft Schleim zu lösen und zu entfernen.',
    'עוזר לשחרר ולפנות ליחה.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Dry Cough', 'Cough Suppressant DM 15mg', 5, true,
    'Suppresses dry, tickly cough.',
    'Unterdrückt trockenen, kratzenden Husten.',
    'מדכא שיעול יבש ומגרה.',
    ARRAY['Do not use for productive cough']
);

SELECT insert_symptom_medication(
    'Productive Cough', 'ACC 600mg Effervescent', 5, true,
    'Makes mucus thinner and easier to cough up.',
    'Macht Schleim dünner und leichter abhustbar.',
    'הופך את הליחה לדלילה יותר וקלה יותר להשעלה.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Productive Cough', 'Ambroxol 30mg', 5, true,
    'Expectorant for chest congestion.',
    'Schleimlöser bei Brustverstopfung.',
    'מפרק ליחה לגודש בחזה.',
    ARRAY[]::text[]
);

-- =====================================================
-- DIGESTIVE MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Nausea', 'Dimenhydrinate 50mg', 5, true,
    'Effective for nausea and motion sickness. Causes drowsiness.',
    'Wirksam gegen Übelkeit und Reisekrankheit. Verursacht Schläfrigkeit.',
    'יעיל לבחילה ומחלת תנועה. גורם לנמנום.',
    ARRAY['Glaucoma', 'Prostate problems']
);

SELECT insert_symptom_medication(
    'Nausea', 'Ginger supplements', 3, false,
    'Natural option for mild nausea.',
    'Natürliche Option für leichte Übelkeit.',
    'אפשרות טבעית לבחילה קלה.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Vomiting', 'Dimenhydrinate 50mg', 4, true,
    'Helps stop vomiting. Take before meals.',
    'Hilft Erbrechen zu stoppen. Vor Mahlzeiten einnehmen.',
    'עוזר לעצור הקאות. קחו לפני ארוחות.',
    ARRAY['Glaucoma']
);

SELECT insert_symptom_medication(
    'Vomiting', 'Electrolyte Solution', 5, true,
    'Essential for rehydration after vomiting.',
    'Essentiell für Rehydratation nach Erbrechen.',
    'חיוני להחזרת נוזלים אחרי הקאות.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Diarrhea', 'Loperamide 2mg', 5, true,
    'Slows intestinal movement. Use short-term only.',
    'Verlangsamt Darmbewegung. Nur kurzfristig anwenden.',
    'מאט את תנועת המעיים. לשימוש קצר טווח בלבד.',
    ARRAY['Bloody diarrhea', 'Fever with diarrhea']
);

SELECT insert_symptom_medication(
    'Diarrhea', 'Electrolyte Solution', 5, true,
    'Prevents dehydration from diarrhea.',
    'Verhindert Dehydratation durch Durchfall.',
    'מונע התייבשות משלשול.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Diarrhea', 'Saccharomyces boulardii 250mg', 4, false,
    'Probiotic yeast that helps restore gut balance.',
    'Probiotische Hefe, die hilft das Darmgleichgewicht wiederherzustellen.',
    'שמר פרוביוטי שעוזר לשחזר איזון במעי.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Constipation', 'Bisacodyl 5mg', 4, true,
    'Stimulant laxative for occasional use.',
    'Stimulierendes Abführmittel für gelegentlichen Gebrauch.',
    'משלשל ממריץ לשימוש מזדמן.',
    ARRAY['Abdominal pain', 'Intestinal obstruction']
);

SELECT insert_symptom_medication(
    'Constipation', 'Lactulose Syrup 667mg/ml', 4, true,
    'Gentle osmotic laxative. Safe for regular use.',
    'Sanftes osmotisches Abführmittel. Sicher für regelmäßige Anwendung.',
    'משלשל אוסמוטי עדין. בטוח לשימוש קבוע.',
    ARRAY['Galactose intolerance']
);

SELECT insert_symptom_medication(
    'Constipation', 'Macrogol 3350 Powder', 5, true,
    'Works in 1-2 days. Does not cause dependence.',
    'Wirkt in 1-2 Tagen. Verursacht keine Abhängigkeit.',
    'פועל תוך 1-2 ימים. לא גורם לתלות.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Constipation', 'Psyllium Husk Powder', 4, false,
    'Natural fiber supplement. Drink plenty of water.',
    'Natürlicher Ballaststoffzusatz. Viel Wasser trinken.',
    'תוסף סיבים טבעי. שתו הרבה מים.',
    ARRAY['Difficulty swallowing']
);

SELECT insert_symptom_medication(
    'Bloating', 'Simethicone 80mg', 5, true,
    'Breaks up gas bubbles. Very safe.',
    'Zerteilt Gasblasen. Sehr sicher.',
    'מפרק בועות גז. בטוח מאוד.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Bloating', 'Activated Charcoal 250mg', 3, false,
    'Absorbs gas. Take 2 hours from medications.',
    'Absorbiert Gas. 2 Stunden Abstand zu Medikamenten.',
    'סופג גז. קחו שעתיים מתרופות אחרות.',
    ARRAY['Take away from other medications']
);

SELECT insert_symptom_medication(
    'Acid Reflux', 'Omeprazole 20mg', 5, true,
    'Reduces stomach acid production. Take before breakfast.',
    'Reduziert Magensäureproduktion. Vor dem Frühstück einnehmen.',
    'מפחית ייצור חומצת קיבה. קחו לפני ארוחת בוקר.',
    ARRAY['Long-term use requires monitoring']
);

SELECT insert_symptom_medication(
    'Acid Reflux', 'Pantoprazole 20mg', 5, true,
    'Alternative PPI for acid reduction.',
    'Alternativer PPI zur Säurereduktion.',
    'PPI חלופי להפחתת חומצה.',
    ARRAY['Long-term use requires monitoring']
);

SELECT insert_symptom_medication(
    'Acid Reflux', 'Alginate Antacid Liquid', 4, true,
    'Forms protective barrier on stomach contents.',
    'Bildet Schutzbarriere auf dem Mageninhalt.',
    'יוצר מחסום מגן על תוכן הקיבה.',
    ARRAY['Sodium-restricted diet']
);

SELECT insert_symptom_medication(
    'Acid Reflux', 'Calcium Carbonate Antacid', 4, false,
    'Fast-acting relief. Chew tablets thoroughly.',
    'Schnell wirkende Linderung. Tabletten gründlich kauen.',
    'הקלה מהירה. לעסו טבליות היטב.',
    ARRAY['Kidney stones history']
);

SELECT insert_symptom_medication(
    'Heartburn', 'Omeprazole 20mg', 5, true,
    'Most effective for frequent heartburn.',
    'Am wirksamsten bei häufigem Sodbrennen.',
    'היעיל ביותר לצרבת תכופה.',
    ARRAY['Long-term use requires monitoring']
);

SELECT insert_symptom_medication(
    'Heartburn', 'Famotidine 20mg', 4, false,
    'H2 blocker alternative to PPIs.',
    'H2-Blocker Alternative zu PPIs.',
    'חוסם H2 כחלופה ל-PPIs.',
    ARRAY['Kidney disease - adjust dose']
);

SELECT insert_symptom_medication(
    'Heartburn', 'Calcium Carbonate Antacid', 4, true,
    'Quick relief for occasional heartburn.',
    'Schnelle Linderung bei gelegentlichem Sodbrennen.',
    'הקלה מהירה לצרבת מזדמנת.',
    ARRAY[]::text[]
);

-- =====================================================
-- ALLERGY MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Hay Fever', 'Cetirizine 10mg', 5, true,
    'Non-drowsy 24-hour antihistamine.',
    'Nicht müde machendes 24-Stunden-Antihistamin.',
    'אנטיהיסטמין ל-24 שעות שלא גורם לנמנום.',
    ARRAY['Severe kidney disease']
);

SELECT insert_symptom_medication(
    'Hay Fever', 'Loratadine 10mg', 5, true,
    'Alternative non-drowsy antihistamine.',
    'Alternatives nicht müde machendes Antihistamin.',
    'אנטיהיסטמין חלופי שלא גורם לנמנום.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Hay Fever', 'Fexofenadine 180mg', 5, true,
    'Truly non-sedating antihistamine.',
    'Wirklich nicht sedierendes Antihistamin.',
    'אנטיהיסטמין ללא הרדמה באמת.',
    ARRAY['Avoid grapefruit juice']
);

SELECT insert_symptom_medication(
    'Hay Fever', 'Fluticasone Nasal Spray 50mcg', 5, true,
    'Corticosteroid spray for nasal symptoms.',
    'Kortikosteroid-Spray für nasale Symptome.',
    'תרסיס קורטיקוסטרואיד לתסמינים באף.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Hay Fever', 'Sodium Cromoglicate Eye Drops 2%', 4, false,
    'Prevents allergic eye symptoms.',
    'Verhindert allergische Augensymptome.',
    'מונע תסמיני אלרגיה בעיניים.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Hives', 'Cetirizine 10mg', 5, true,
    'First-line treatment for urticaria.',
    'Mittel der ersten Wahl bei Urtikaria.',
    'טיפול קו ראשון לאורטיקריה.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Hives', 'Loratadine 10mg', 5, true,
    'Alternative for chronic hives.',
    'Alternative für chronische Nesselsucht.',
    'חלופה לאורטיקריה כרונית.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Hives', 'Dimetindene Gel 0.1%', 4, false,
    'Topical relief for localized hives.',
    'Lokale Linderung bei lokalisierten Quaddeln.',
    'הקלה מקומית לאורטיקריה מקומית.',
    ARRAY['Large areas']
);

-- =====================================================
-- SKIN MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Itching', 'Hydrocortisone Cream 1%', 5, true,
    'Reduces inflammation and itching.',
    'Reduziert Entzündung und Juckreiz.',
    'מפחית דלקת וגרד.',
    ARRAY['Infected skin', 'Face (without advice)']
);

SELECT insert_symptom_medication(
    'Itching', 'Dimetindene Gel 0.1%', 4, true,
    'Antihistamine gel for itch relief.',
    'Antihistamin-Gel zur Juckreizlinderung.',
    'ג''ל אנטיהיסטמין להקלה על גרד.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Itching', 'Cetirizine 10mg', 4, false,
    'Oral antihistamine for widespread itching.',
    'Orales Antihistamin für weit verbreiteten Juckreiz.',
    'אנטיהיסטמין פומי לגרד נרחב.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Rash', 'Hydrocortisone Cream 1%', 5, true,
    'First-line for mild rashes.',
    'Mittel der ersten Wahl bei leichten Ausschlägen.',
    'קו ראשון לפריחות קלות.',
    ARRAY['Infected rash', 'Face']
);

SELECT insert_symptom_medication(
    'Rash', 'Aloe Vera Gel 99%', 4, false,
    'Soothing natural option.',
    'Beruhigende natürliche Option.',
    'אפשרות טבעית מרגיעה.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Dry Skin', 'Urea Cream 10%', 5, true,
    'Intense moisturizer for very dry skin.',
    'Intensiv-Feuchtigkeitspflege für sehr trockene Haut.',
    'קרם לחות אינטנסיבי לעור יבש מאוד.',
    ARRAY['Broken skin (may sting)']
);

SELECT insert_symptom_medication(
    'Dry Skin', 'Dexpanthenol Cream 5%', 5, true,
    'Promotes healing and moisturizes.',
    'Fördert Heilung und spendet Feuchtigkeit.',
    'מקדם ריפוי ומלחלח.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Minor Burns', 'Burn Gel Sachet', 5, true,
    'Cooling gel for minor burns.',
    'Kühlendes Gel für leichte Verbrennungen.',
    'ג''ל מקרר לכוויות קלות.',
    ARRAY['Severe burns - seek medical help']
);

SELECT insert_symptom_medication(
    'Minor Burns', 'Aloe Vera Gel 99%', 4, true,
    'Natural soothing for sunburn and minor burns.',
    'Natürliche Beruhigung bei Sonnenbrand und leichten Verbrennungen.',
    'הרגעה טבעית לכוויות שמש וכוויות קלות.',
    ARRAY[]::text[]
);

-- =====================================================
-- SLEEP MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Difficulty Falling Asleep', 'Melatonin 3mg', 5, true,
    'Natural sleep hormone. Take 30 minutes before bed.',
    'Natürliches Schlafhormon. 30 Minuten vor dem Schlafengehen einnehmen.',
    'הורמון שינה טבעי. קחו 30 דקות לפני השינה.',
    ARRAY['Autoimmune diseases (consult doctor)']
);

SELECT insert_symptom_medication(
    'Difficulty Falling Asleep', 'Valerian Root Extract', 4, false,
    'Herbal sleep support. May take weeks to work.',
    'Pflanzliche Schlafunterstützung. Kann Wochen bis zur Wirkung dauern.',
    'תמיכה צמחית בשינה. עשוי לקחת שבועות לפעול.',
    ARRAY['Sedatives', 'Alcohol']
);

SELECT insert_symptom_medication(
    'Difficulty Falling Asleep', 'Lavender Oil Capsules 80mg', 4, false,
    'Clinically studied for anxiety and sleep.',
    'Klinisch untersucht für Angst und Schlaf.',
    'נחקר קלינית לחרדה ושינה.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Insomnia', 'Melatonin 3mg', 5, true,
    'Helps regulate sleep-wake cycle.',
    'Hilft den Schlaf-Wach-Rhythmus zu regulieren.',
    'עוזר לווסת את מחזור השינה-ערות.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Insomnia', 'Valerian & Hops Combination', 4, false,
    'Traditional herbal combination for sleep.',
    'Traditionelle pflanzliche Kombination für Schlaf.',
    'שילוב צמחי מסורתי לשינה.',
    ARRAY['Sedatives']
);

SELECT insert_symptom_medication(
    'Insomnia', 'Diphenhydramine 50mg', 3, false,
    'Short-term use only. Causes drowsiness.',
    'Nur kurzfristig anwenden. Verursacht Schläfrigkeit.',
    'לשימוש קצר טווח בלבד. גורם לנמנום.',
    ARRAY['Elderly', 'Glaucoma', 'Prostate problems']
);

-- =====================================================
-- EYE MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Dry Eyes', 'Artificial Tears', 5, true,
    'Use as often as needed.',
    'So oft wie nötig anwenden.',
    'השתמשו בכמה שצריך.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Dry Eyes', 'Hyaluronic Acid Eye Drops 0.2%', 5, true,
    'Long-lasting moisturizing.',
    'Lang anhaltende Befeuchtung.',
    'לחות לאורך זמן.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Dry Eyes', 'Eye Gel Night Care', 4, false,
    'Use at bedtime for overnight protection.',
    'Zur Schlafenszeit für Übernacht-Schutz anwenden.',
    'השתמשו לפני השינה להגנה בלילה.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Red Eyes', 'Artificial Tears', 4, true,
    'Lubricates and soothes.',
    'Befeuchtet und beruhigt.',
    'מלחלח ומרגיע.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Red Eyes', 'Tetryzoline Eye Drops 0.05%', 4, false,
    'Reduces redness. Max 3 days use.',
    'Reduziert Rötung. Max. 3 Tage anwenden.',
    'מפחית אדמומיות. מקסימום 3 ימים.',
    ARRAY['Glaucoma']
);

SELECT insert_symptom_medication(
    'Itchy Eyes', 'Sodium Cromoglicate Eye Drops 2%', 5, true,
    'Prevents allergic eye symptoms.',
    'Verhindert allergische Augensymptome.',
    'מונע תסמיני אלרגיה בעיניים.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Itchy Eyes', 'Ketotifen Eye Drops 0.025%', 5, true,
    'Antihistamine drops for allergic eyes.',
    'Antihistamin-Tropfen für allergische Augen.',
    'טיפות אנטיהיסטמין לעיניים אלרגיות.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Itchy Eyes', 'Olopatadine Eye Drops 0.1%', 5, true,
    'Dual-action antihistamine and mast cell stabilizer.',
    'Antihistamin mit doppelter Wirkung und Mastzellstabilisator.',
    'אנטיהיסטמין בעל פעולה כפולה ומייצב תאי פיטום.',
    ARRAY[]::text[]
);

-- =====================================================
-- GENERAL SYMPTOMS MEDICATIONS
-- =====================================================

SELECT insert_symptom_medication(
    'Fever', 'Paracetamol 500mg', 5, true,
    'First choice for fever reduction.',
    'Erste Wahl zur Fiebersenkung.',
    'בחירה ראשונה להורדת חום.',
    ARRAY['Liver disease']
);

SELECT insert_symptom_medication(
    'Fever', 'Ibuprofen 400mg', 5, true,
    'Also reduces fever effectively.',
    'Senkt auch wirksam Fieber.',
    'גם מוריד חום ביעילות.',
    ARRAY['Stomach ulcers', 'Kidney disease']
);

SELECT insert_symptom_medication(
    'Fever', 'Aspirin 500mg', 4, false,
    'For adults only. Not for children under 16.',
    'Nur für Erwachsene. Nicht für Kinder unter 16.',
    'למבוגרים בלבד. לא לילדים מתחת ל-16.',
    ARRAY['Children under 16', 'Bleeding disorders']
);

SELECT insert_symptom_medication(
    'General Fatigue', 'Vitamin B Complex', 4, false,
    'Supports energy metabolism.',
    'Unterstützt den Energiestoffwechsel.',
    'תומך בחילוף החומרים של אנרגיה.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'General Fatigue', 'Iron 100mg (Ferrous Fumarate)', 4, false,
    'If iron deficiency is suspected.',
    'Wenn Eisenmangel vermutet wird.',
    'אם יש חשד לחסר ברזל.',
    ARRAY['Not recommended without testing']
);

SELECT insert_symptom_medication(
    'General Fatigue', 'Vitamin D3 2000 IU', 4, false,
    'Common deficiency especially in winter.',
    'Häufiger Mangel besonders im Winter.',
    'חסר נפוץ במיוחד בחורף.',
    ARRAY[]::text[]
);

SELECT insert_symptom_medication(
    'Dizziness', 'Dimenhydrinate 50mg', 4, true,
    'Helps with dizziness and vertigo.',
    'Hilft bei Schwindel und Vertigo.',
    'עוזר לסחרחורת ורטיגו.',
    ARRAY['Glaucoma', 'Causes drowsiness']
);

-- Clean up the helper function
DROP FUNCTION IF EXISTS insert_symptom_medication(TEXT, TEXT, INTEGER, BOOLEAN, TEXT, TEXT, TEXT, TEXT[]);
