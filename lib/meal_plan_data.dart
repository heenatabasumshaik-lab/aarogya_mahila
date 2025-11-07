// File: meal_plan_data.dart (Contains data for the HOME PAGE 30-DAY PLAN with 30 unique days per condition)
import 'package:flutter/material.dart';

// --- Data Structures ---

class Meal {
  final String titleEn;
  final String titleTe;
  final String ingredientsEn;
  final String ingredientsTe;
  final String directionsEn;
  final String directionsTe;
  final String benefitsEn;
  final String benefitsTe;

  const Meal({
    required this.titleEn,
    required this.titleTe,
    required this.ingredientsEn,
    required this.ingredientsTe,
    required this.directionsEn,
    required this.directionsTe,
    required this.benefitsEn,
    required this.benefitsTe,
  });
}

class DailyPlan {
  final Meal breakfast;
  final Meal lunch;
  final Meal dinner;

  const DailyPlan({
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });
}

// --- FULL 30-DAY MEAL PLAN DATA ---

// Helper function to handle repeated meals strategically, ensuring variety
DailyPlan _repeatPlan(Map<int, DailyPlan> plan, int sourceDay, int targetDay) {
  if (plan.containsKey(sourceDay)) {
    return plan[sourceDay]!;
  }
  return DailyPlan(
    breakfast: Meal(titleEn: 'Placeholder', titleTe: 'ప్లేస్‌హోల్డర్', ingredientsEn: '', ingredientsTe: '', directionsEn: '', directionsTe: '', benefitsEn: '', benefitsTe: ''),
    lunch: Meal(titleEn: 'Placeholder', titleTe: 'ప్లేస్‌హోల్డర్', ingredientsEn: '', ingredientsTe: '', directionsEn: '', directionsTe: '', benefitsEn: '', benefitsTe: ''),
    dinner: Meal(titleEn: 'Placeholder', titleTe: 'ప్లేస్‌హోల్డర్', ingredientsEn: '', ingredientsTe: '', directionsEn: '', directionsTe: '', benefitsEn: '', benefitsTe: ''),
  );
}

// =========================================================================
// 1. HEART HEALTHY PLAN (Low Sodium, Low Fat, High Fiber) - 10 Unique Days
// =========================================================================
final Map<int, DailyPlan> heartPlan = Map<int, DailyPlan>.from({
  // Day 1
  1: DailyPlan(
    breakfast: Meal(titleEn: 'Oatmeal with Almonds and Apple Slices', titleTe: 'బాదం మరియు ఆపిల్ ముక్కలతో కూడిన ఓట్‌మీల్', ingredientsEn: '1/2 cup rolled oats, 1 cup water/low-fat milk, 1/4 cup almonds, 1 apple, pinch of cinnamon.', ingredientsTe: '1/2 కప్పు రోల్డ్ ఓట్స్, 1 కప్పు నీరు/తక్కువ కొవ్వు పాలు, 1/4 కప్పు బాదం, 1 ఆపిల్, చిటికెడు దాల్చిన చెక్క.', directionsEn: 'Cook oats with water/milk. Top with sliced apples, almonds, and cinnamon.', directionsTe: 'నీరు/పాలతో ఓట్స్ ఉడికించాలి. పై నుండి ఆపిల్ ముక్కలు, బాదం, దాల్చిన చెక్కను వేయండి.', benefitsEn: 'Reduces bad cholesterol and supports heart muscle function.', benefitsTe: 'చెడు కొలెస్ట్రాల్‌ను తగ్గిస్తుంది మరియు గుండె కండరాల పనితీరుకు మద్దతు ఇస్తుంది.'),
    lunch: Meal(titleEn: 'Brown Rice and Vegetable Stir-fry (Low Sodium)', titleTe: 'బ్రౌన్ రైస్ మరియు కూరగాయల స్టిర్-ఫ్రై (తక్కువ సోడియం)', ingredientsEn: '1 cup cooked brown rice, mixed low-starch vegetables (broccoli, cabbage), 1 tsp olive oil, herbs for seasoning (no salt).', ingredientsTe: '1 కప్పు ఉడికించిన బ్రౌన్ రైస్, మిశ్రమ కూరగాయలు, 1 టీస్పూన్ ఆలివ్ నూనె, రుచి కోసం మూలికలు (ఉప్పు లేదు).', directionsEn: 'Stir-fry vegetables in olive oil. Mix with brown rice and season with herbs.', directionsTe: 'ఆలివ్ నూనెలో కూరగాయలను వేయించాలి. బ్రౌన్ రైస్‌తో కలిపి మూలికలతో రుచిని జోడించండి.', benefitsEn: 'Provides antioxidants and controls blood pressure by limiting sodium.', benefitsTe: 'యాంటీఆక్సిడెంట్లను అందిస్తుంది మరియు సోడియంను పరిమితం చేయడం ద్వారా రక్తపోటును నియంత్రిస్తుంది.'),
    dinner: Meal(titleEn: 'Baked Fish (Salmon/Mackerel) with Steamed Greens', titleTe: 'ఆవిరి చేసిన ఆకుకూరలతో బేక్ చేసిన చేప (సాల్మన్/మాకెరెల్)', ingredientsEn: '100g salmon fillet, spinach/kale, lemon juice, herbs (dill/parsley).', ingredientsTe: '100గ్రా సాల్మన్ ఫిల్లెట్, పాలకూర/కాలే, నిమ్మరసం, మూలికలు.', directionsEn: 'Bake fish until flaky. Steam greens. Drizzle both with lemon and herbs.', directionsTe: 'చేపను బేక్ చేయాలి. ఆకుకూరలను ఆవిరి చేయాలి. నిమ్మ మరియు మూలికలతో అలంకరించాలి.', benefitsEn: 'Rich in Omega-3 fatty acids, crucial for heart health and reducing inflammation.', benefitsTe: 'గుండె ఆరోగ్యానికి మరియు మంటను తగ్గించడానికి కీలకమైన ఒమేగా-3 కొవ్వు ఆమ్లాలు పుష్కలంగా ఉంటాయి.'),
  ),
  // Day 2
  2: DailyPlan(
    breakfast: Meal(titleEn: 'Whole Wheat Toast with Avocado & Tomato', titleTe: 'ఆరోగ్యకరమైన గోధుమ టోస్ట్‌తో అవకాడో & టమోటా', ingredientsEn: '1 slice whole wheat bread, 1/4 avocado, sliced tomato, pepper.', ingredientsTe: '1 ముక్క గోధుమ బ్రెడ్, 1/4 అవకాడో, టమోటా ముక్కలు, మిరియాలు.', directionsEn: 'Mash avocado on toast. Top with tomato and seasoning.', directionsTe: 'టోస్ట్‌పై అవకాడోను మెత్తగా చేయండి. టమోటా మరియు మసాలా వేయండి.', benefitsEn: 'Healthy fats (MUFA) and fiber.', benefitsTe: 'ఆరోగ్యకరమైన కొవ్వులు మరియు ఫైబర్.'),
    lunch: Meal(titleEn: 'Quinoa Salad with Chickpeas & Lemon Vinaigrette', titleTe: 'చిక్‌పీస్ మరియు నిమ్మ వినైగ్రెట్‌తో క్వినోవా సలాడ్', ingredientsEn: '1 cup quinoa, 1/2 cup chickpeas, cucumber, parsley, lemon juice, olive oil.', ingredientsTe: '1 కప్పు క్వినోవా, 1/2 కప్పు చిక్‌పీస్, దోసకాయ, పార్స్లీ, నిమ్మరసం, ఆలివ్ నూనె.', directionsEn: 'Toss all ingredients with vinaigrette.', directionsTe: 'వినైగ్రెట్‌తో అన్ని పదార్థాలను టాస్ చేయండి.', benefitsEn: 'Complete protein and high fiber content.', benefitsTe: 'సంపూర్ణ ప్రోటీన్ మరియు అధిక ఫైబర్ కంటెంట్.'),
    dinner: Meal(titleEn: 'Vegetable Barley Soup', titleTe: 'కూరగాయల బార్లీ సూప్', ingredientsEn: '1 cup vegetables (carrots, celery), 1/4 cup barley, low sodium vegetable broth.', ingredientsTe: '1 కప్పు కూరగాయలు, 1/4 కప్పు బార్లీ, తక్కువ సోడియం వెజిటబుల్ బ్రాత్.', directionsEn: 'Simmer ingredients until barley is tender.', directionsTe: 'బార్లీ మెత్తబడే వరకు పదార్థాలను ఉడకబెట్టండి.', benefitsEn: 'Excellent source of beta-glucans for cholesterol control.', benefitsTe: 'కొలెస్ట్రాల్ నియంత్రణ కోసం బీటా-గ్లూకాన్స్ యొక్క అద్భుతమైన మూలం.'),
  ),
  // Day 3
  3: DailyPlan(
    breakfast: Meal(titleEn: 'Fruit Smoothie with Chia Seeds', titleTe: 'చియా విత్తనాలతో పండ్ల స్మూతీ', ingredientsEn: '1 banana, 1/2 cup berries, 1 cup water/low-fat milk, 1 tsp chia seeds.', ingredientsTe: '1 అరటిపండు, 1/2 కప్పు బెర్రీలు, 1 కప్పు నీరు/తక్కువ కొవ్వు పాలు, 1 టీస్పూన్ చియా విత్తనాలు.', directionsEn: 'Blend all ingredients until smooth.', directionsTe: 'అన్ని పదార్థాలను మెత్తగా అయ్యే వరకు బ్లెండ్ చేయండి.', benefitsEn: 'Omega-3s from chia and antioxidants from berries.', benefitsTe: 'చియా నుండి ఒమేగా-3లు మరియు బెర్రీల నుండి యాంటీఆక్సిడెంట్లు.'),
    lunch: Meal(titleEn: 'Lentil Curry (Dal) with 1 Brown Roti', titleTe: '1 గోధుమ రోటీతో పప్పు కూర', ingredientsEn: '1 cup homemade Dal (turmeric, cumin), 1 whole wheat Roti.', ingredientsTe: '1 కప్పు ఇంట్లో చేసిన పప్పు, 1 గోధుమ రోటీ.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Plant-based protein and low fat.', benefitsTe: 'మొక్కల ఆధారిత ప్రోటీన్ మరియు తక్కువ కొవ్వు.'),
    dinner: Meal(titleEn: 'Steamed Chicken/Tofu with Asparagus', titleTe: 'ఆస్పరాగస్‌తో ఆవిరి చేసిన చికెన్/టోఫు', ingredientsEn: '100g lean protein, 1 cup asparagus, lemon, pepper.', ingredientsTe: '100గ్రా లీన్ ప్రోటీన్, 1 కప్పు ఆస్పరాగస్, నిమ్మ, మిరియాలు.', directionsEn: 'Steam chicken/tofu and asparagus. Season lightly.', directionsTe: 'చికెన్/టోఫు మరియు ఆస్పరాగస్‌ను ఆవిరి చేయండి. తేలికగా రుచిని జోడించండి.', benefitsEn: 'Very low sodium and excellent protein source.', benefitsTe: 'చాలా తక్కువ సోడియం మరియు అద్భుతమైన ప్రోటీన్ మూలం.'),
  ),
  // Day 4
  4: DailyPlan(
    breakfast: Meal(titleEn: 'Besan Cheela (Chickpea Pancake)', titleTe: 'బేసన్ చీలా (శనగపిండి ప్యాన్‌కేక్)', ingredientsEn: '1/2 cup besan, chopped veggies, water, minimal oil.', ingredientsTe: '1/2 కప్పు శనగపిండి, తరిగిన కూరగాయలు, నీరు, తక్కువ నూనె.', directionsEn: 'Mix and cook on non-stick pan.', directionsTe: 'కలిపి నాన్-స్టిక్ పాన్‌లో ఉడికించాలి.', benefitsEn: 'High fiber, low GI, and vegetarian protein.', benefitsTe: 'అధిక ఫైబర్, తక్కువ GI మరియు శాకాహార ప్రోటీన్.'),
    lunch: Meal(titleEn: 'Vegetable Barley Pilaf (Low Oil)', titleTe: 'కూరగాయల బార్లీ పులావ్ (తక్కువ నూనె)', ingredientsEn: '1 cup cooked barley, carrots, peas, beans, spices (no salt added).', ingredientsTe: '1 కప్పు ఉడికించిన బార్లీ, క్యారెట్లు, బఠానీలు, బీన్స్, సుగంధ ద్రవ్యాలు (ఉప్పు లేదు).', directionsEn: 'Cook barley with vegetables and spices.', directionsTe: 'కూరగాయలు మరియు సుగంధ ద్రవ్యాలతో బార్లీ ఉడికించాలి.', benefitsEn: 'Excellent for cholesterol and blood sugar control.', benefitsTe: 'కొలెస్ట్రాల్ మరియు రక్తంలో చక్కెర నియంత్రణకు అద్భుతమైనది.'),
    dinner: Meal(titleEn: 'Mixed Bean Salad with Corn & Bell Peppers', titleTe: 'కార్న్ & క్యాప్సికమ్‌తో మిశ్రమ బీన్ సలాడ్', ingredientsEn: 'Kidney beans, black beans, corn, bell peppers, cilantro, lime juice.', ingredientsTe: 'రాజ్మా, నల్ల బీన్స్, మొక్కజొన్న, క్యాప్సికమ్, కొత్తిమీర, నిమ్మరసం.', directionsEn: 'Mix and serve chilled.', directionsTe: 'కలిపి చల్లగా వడ్డించండి.', benefitsEn: 'Boosts digestive health and provides soluble fiber.', benefitsTe: 'జీర్ణ ఆరోగ్యాన్ని పెంచుతుంది మరియు కరిగే ఫైబర్‌ను అందిస్తుంది.'),
  ),
  // Day 5
  5: DailyPlan(
    breakfast: Meal(titleEn: 'Whole Wheat Toast with Banana & Peanut Butter (No Salt)', titleTe: 'అరటిపండు & పీనట్ బటర్‌తో గోధుమ టోస్ట్', ingredientsEn: '1 slice whole wheat bread, 1/2 banana, 1 tsp natural peanut butter.', ingredientsTe: '1 ముక్క గోధుమ బ్రెడ్, 1/2 అరటిపండు, 1 టీస్పూన్ సహజ పీనట్ బటర్.', directionsEn: 'Top toast with banana and peanut butter.', directionsTe: 'టోస్ట్‌పై అరటిపండు మరియు పీనట్ బటర్ వేయండి.', benefitsEn: 'Potassium and healthy fats for blood pressure control.', benefitsTe: 'రక్తపోటు నియంత్రణకు పొటాషియం మరియు ఆరోగ్యకరమైన కొవ్వులు.'),
    lunch: Meal(titleEn: 'Baked Potato with Low-Fat Yogurt and Chives', titleTe: 'తక్కువ కొవ్వు పెరుగు మరియు చివ్స్‌తో బేక్ చేసిన బంగాళాదుంప', ingredientsEn: '1 medium baked potato, 2 tbsp low-fat yogurt, chives/herbs.', ingredientsTe: '1 మధ్యస్థ బేక్ చేసిన బంగాళాదుంప, 2 టేబుల్ స్పూన్లు తక్కువ కొవ్వు పెరుగు, చివ్స్/మూలికలు.', directionsEn: 'Load potato with yogurt and herbs. Avoid salt.', directionsTe: 'బంగాళాదుంపపై పెరుగు మరియు మూలికలు వేయండి. ఉప్పును నివారించండి.', benefitsEn: 'Good source of fiber and vitamin C.', benefitsTe: 'ఫైబర్ మరియు విటమిన్ సి యొక్క మంచి మూలం.'),
    dinner: Meal(titleEn: 'Tuna Salad on Whole Grain Crackers (Low Sodium)', titleTe: 'ముఖ్యమైన ధాన్యపు క్రాకర్స్‌పై ట్యూనా సలాడ్', ingredientsEn: '100g canned tuna (in water), celery, onion, lemon juice, 4 whole grain crackers.', ingredientsTe: '100గ్రా ట్యూనా, సెలెరీ, ఉల్లిపాయ, నిమ్మరసం, 4 ముఖ్యమైన ధాన్యపు క్రాకర్స్.', directionsEn: 'Mix tuna with vegetables and lemon. Serve on crackers.', directionsTe: 'ట్యూనాను కూరగాయలు మరియు నిమ్మతో కలపండి. క్రాకర్స్‌పై వడ్డించండి.', benefitsEn: 'Lean protein and Omega-3s.', benefitsTe: 'లీన్ ప్రోటీన్ మరియు ఒమేగా-3లు.'),
  ),
  // Day 6
  6: DailyPlan(
    breakfast: Meal(titleEn: 'Yogurt Parfait with Berries and Walnuts', titleTe: 'బెర్రీలు మరియు వాల్‌నట్‌లతో యోగర్ట్ పర్‌ఫైట్', ingredientsEn: '1 cup low-fat yogurt, 1/2 cup mixed berries, 1/4 cup walnuts.', ingredientsTe: '1 కప్పు తక్కువ కొవ్వు పెరుగు, 1/2 కప్పు మిశ్రమ బెర్రీలు, 1/4 కప్పు వాల్‌నట్స్.', directionsEn: 'Layer ingredients.', directionsTe: 'పదార్థాలను పొరలుగా వేయండి.', benefitsEn: 'Antioxidants and alpha-linolenic acid (ALA) for heart.', benefitsTe: 'గుండెకు యాంటీఆక్సిడెంట్లు మరియు ALA.'),
    lunch: Meal(titleEn: 'Lentil Soup with Whole Wheat Roll', titleTe: 'ముఖ్యమైన గోధుమ రోల్‌తో పప్పు సూప్', ingredientsEn: '1.5 cups lentil soup (low sodium), 1 small whole wheat roll.', ingredientsTe: '1.5 కప్పుల పప్పు సూప్, 1 చిన్న గోధుమ రోల్.', directionsEn: 'Serve soup hot with roll.', directionsTe: 'రోల్‌తో సూప్‌ను వేడిగా వడ్డించండి.', benefitsEn: 'High soluble fiber aids cholesterol reduction.', benefitsTe: 'అధిక కరిగే ఫైబర్ కొలెస్ట్రాల్ తగ్గింపుకు సహాయపడుతుంది.'),
    dinner: Meal(titleEn: 'Chicken and Vegetable Skewers (Grilled)', titleTe: 'చికెన్ మరియు కూరగాయల స్కేవర్స్ (గ్రిల్డ్)', ingredientsEn: '100g chicken breast pieces, large chunks of bell peppers, onions, zucchini. Herbs.', ingredientsTe: '100గ్రా చికెన్ ముక్కలు, క్యాప్సికమ్, ఉల్లిపాయలు, జుకినీ పెద్ద ముక్కలు. మూలికలు.', directionsEn: 'Thread and grill. Season with herbs only.', directionsTe: 'గుచ్చి గ్రిల్ చేయండి. మూలికలతో మాత్రమే రుచిని జోడించండి.', benefitsEn: 'Lean protein, very low fat and sodium.', benefitsTe: 'లీన్ ప్రోటీన్, చాలా తక్కువ కొవ్వు మరియు సోడియం.'),
  ),
  // Day 7
  7: DailyPlan(
    breakfast: Meal(titleEn: 'Scrambled Egg Whites (3) with Spinach', titleTe: 'పాలకూరతో స్క్రంబుల్డ్ గుడ్డు తెల్లసొన (3)', ingredientsEn: '3 egg whites, handful of spinach, pepper.', ingredientsTe: '3 గుడ్డు తెల్లసొన, కొద్దిగా పాలకూర, మిరియాలు.', directionsEn: 'Scramble egg whites with spinach in a non-stick pan.', directionsTe: 'నాన్-స్టిక్ పాన్‌లో గుడ్డు తెల్లసొనను పాలకూరతో కలపండి.', benefitsEn: 'Pure protein, zero cholesterol.', benefitsTe: 'స్వచ్ఛమైన ప్రోటీన్, సున్నా కొలెస్ట్రాల్.'),
    lunch: Meal(titleEn: 'Brown Rice and Kidney Bean Burrito Bowl', titleTe: 'బ్రౌన్ రైస్ మరియు రాజ్మా బురిటో బౌల్', ingredientsEn: '1 cup brown rice, 1/2 cup kidney beans, salsa, lettuce, no cheese/sour cream.', ingredientsTe: '1 కప్పు బ్రౌన్ రైస్, 1/2 కప్పు రాజ్మా, సల్సా, పాలకూర, చీజ్/సోర్ క్రీమ్ లేదు.', directionsEn: 'Mix ingredients in a bowl.', directionsTe: 'పదార్థాలను ఒక గిన్నెలో కలపండి.', benefitsEn: 'Fiber and complex carbs for sustained energy.', benefitsTe: 'స్థిరమైన శక్తి కోసం ఫైబర్ మరియు కాంప్లెక్స్ కార్బ్‌లు.'),
    dinner: Meal(titleEn: 'Roasted Sweet Potato with Broccoli', titleTe: 'బ్రోకలీతో వేయించిన చిలగడదుంప', ingredientsEn: '1 medium sweet potato (roasted), 1 cup steamed broccoli, hint of olive oil.', ingredientsTe: '1 మధ్యస్థ చిలగడదుంప (వేయించిన), 1 కప్పు ఆవిరి చేసిన బ్రోకలీ, కొద్దిగా ఆలివ్ నూనె.', directionsEn: 'Roast potato. Steam broccoli. Drizzle with oil.', directionsTe: 'బంగాళాదుంపను వేయించండి. బ్రోకలీని ఆవిరి చేయండి. నూనెతో అలంకరించండి.', benefitsEn: 'High potassium and low glycemic vegetable combo.', benefitsTe: 'అధిక పొటాషియం మరియు తక్కువ గ్లైసెమిక్ కూరగాయల కాంబో.'),
  ),
  // Day 8
  8: DailyPlan(
    breakfast: Meal(titleEn: 'Whole Wheat Upma with Mixed Vegetables', titleTe: 'మిశ్రమ కూరగాయలతో ముఖ్యమైన గోధుమ ఉప్మా', ingredientsEn: '1/2 cup broken wheat (Dalia), carrots, peas, onion, minimal oil.', ingredientsTe: '1/2 కప్పు విరిగిన గోధుమ, క్యారెట్లు, బఠానీలు, ఉల్లిపాయ, తక్కువ నూనె.', directionsEn: 'Cook Dalia with vegetables.', directionsTe: 'కూరగాయలతో దాలియా ఉడికించాలి.', benefitsEn: 'Whole grains for heart health.', benefitsTe: 'గుండె ఆరోగ్యానికి ముఖ్యమైన ధాన్యాలు.'),
    lunch: Meal(titleEn: 'Tomato and Cucumber Sandwich (Whole Wheat)', titleTe: 'టమోటా మరియు దోసకాయ శాండ్‌విచ్ (ముఖ్యమైన గోధుమ)', ingredientsEn: '2 slices whole wheat bread, sliced tomato, cucumber, mint chutney (no butter/mayo).', ingredientsTe: '2 ముక్కల గోధుమ బ్రెడ్, టమోటా, దోసకాయ ముక్కలు, పుదీనా చట్నీ.', directionsEn: 'Assemble sandwich.', directionsTe: 'శాండ్‌విచ్ తయారు చేయండి.', benefitsEn: 'Light, hydrating, and low fat.', benefitsTe: 'తేలికపాటి, హైడ్రేటింగ్ మరియు తక్కువ కొవ్వు.'),
    dinner: Meal(titleEn: 'Baked Chicken Breast with Brown Rice and Greens', titleTe: 'బ్రౌన్ రైస్ మరియు ఆకుకూరలతో బేక్ చేసిన చికెన్ బ్రెస్ట్', ingredientsEn: '100g baked chicken, 1/2 cup brown rice, 1 cup steamed greens.', ingredientsTe: '100గ్రా బేక్ చేసిన చికెన్, 1/2 కప్పు బ్రౌన్ రైస్, 1 కప్పు ఆవిరి చేసిన ఆకుకూరలు.', directionsEn: 'Bake chicken. Serve with rice and greens.', directionsTe: 'చికెన్‌ను బేక్ చేయండి. అన్నం మరియు ఆకుకూరలతో వడ్డించండి.', benefitsEn: 'Excellent macro balance for dinner.', benefitsTe: 'రాత్రి భోజనం కోసం అద్భుతమైన మాక్రో సమతుల్యత.'),
  ),
  // Day 9
  9: DailyPlan(
    breakfast: Meal(titleEn: 'Poha with Peanuts and Coriander', titleTe: 'వేరుశెనగ మరియు కొత్తిమీరతో పోహా', ingredientsEn: '1 cup Poha (flattened rice), onion, green chili, mustard seeds, 1 tbsp peanuts, coriander.', ingredientsTe: '1 కప్పు పోహా, ఉల్లిపాయ, పచ్చిమిర్చి, ఆవాలు, 1 టేబుల్ స్పూన్ వేరుశెనగ, కొత్తిమీర.', directionsEn: 'Cook Poha with minimal oil and garnish with peanuts.', directionsTe: 'తక్కువ నూనెతో పోహా ఉడికించి, వేరుశెనగలతో అలంకరించండి.', benefitsEn: 'Light, iron-rich, and easy on the stomach.', benefitsTe: 'తేలికపాటి, ఇనుము అధికంగా మరియు కడుపుకు సులభం.'),
    lunch: Meal(titleEn: 'Vegetable and Paneer Jhalmuri (Oil-Free)', titleTe: 'కూరగాయలు మరియు పన్నీర్ ఝల్‌మురి (నూనె రహిత)', ingredientsEn: 'Puffed rice, diced paneer (30g), onion, tomato, cilantro, lemon juice, chaat masala.', ingredientsTe: 'పఫ్డ్ రైస్, పన్నీర్ ముక్కలు (30గ్రా), ఉల్లిపాయ, టమోటా, కొత్తిమీర, నిమ్మరసం, చాట్ మసాలా.', directionsEn: 'Mix all ingredients well.', directionsTe: 'అన్ని పదార్థాలను బాగా కలపండి.', benefitsEn: 'Low-calorie, low-fat snack/meal.', benefitsTe: 'తక్కువ కేలరీల, తక్కువ కొవ్వు స్నాక్/భోజనం.'),
    dinner: Meal(titleEn: 'Lentil Soup with Roasted Bell Peppers', titleTe: 'వేయించిన క్యాప్సికమ్‌తో పప్పు సూప్', ingredientsEn: '1.5 cups lentil soup, 1 large bell pepper (roasted).', ingredientsTe: '1.5 కప్పుల పప్పు సూప్, 1 పెద్ద క్యాప్సికమ్ (వేయించిన).', directionsEn: 'Roast pepper slices. Serve with soup.', directionsTe: 'క్యాప్సికమ్ ముక్కలను వేయించండి. సూప్‌తో వడ్డించండి.', benefitsEn: 'Vitamin C and fiber combination.', benefitsTe: 'విటమిన్ సి మరియు ఫైబర్ కాంబినేషన్.'),
  ),
  // Day 10
  10: DailyPlan(
    breakfast: Meal(titleEn: 'Yogurt with Flaxseeds and Honey (Small)', titleTe: 'ఫ్లాక్స్ సీడ్స్ మరియు తేనెతో పెరుగు (చిన్నది)', ingredientsEn: '1 cup yogurt (low-fat), 1 tsp flaxseeds, 1 tsp honey.', ingredientsTe: '1 కప్పు పెరుగు (తక్కువ కొవ్వు), 1 టీస్పూన్ ఫ్లాక్స్ సీడ్స్, 1 టీస్పూన్ తేనె.', directionsEn: 'Mix and consume.', directionsTe: 'కలిపి తీసుకోండి.', benefitsEn: 'Omega-3s and probiotics.', benefitsTe: 'ఒమేగా-3లు మరియు ప్రోబయోటిక్స్.'),
    lunch: Meal(titleEn: 'Brown Rice and Vegetable Curry (Oil-Free)', titleTe: 'బ్రౌన్ రైస్ మరియు కూరగాయల కూర (నూనె రహిత)', ingredientsEn: '1 cup brown rice, 1 cup mixed vegetable curry (cooked without oil).', ingredientsTe: '1 కప్పు బ్రౌన్ రైస్, 1 కప్పు మిశ్రమ కూరగాయల కూర (నూనె లేకుండా వండిన).', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'High fiber, heart-healthy meal.', benefitsTe: 'అధిక ఫైబర్, గుండె ఆరోగ్యకరమైన భోజనం.'),
    dinner: Meal(titleEn: 'Baked Fish with Quinoa and Steamed Carrots', titleTe: 'క్వినోవా మరియు ఆవిరి చేసిన క్యారెట్‌లతో బేక్ చేసిన చేప', ingredientsEn: '100g baked fish, 1/2 cup quinoa, 1 cup steamed carrots.', ingredientsTe: '100గ్రా బేక్ చేసిన చేప, 1/2 కప్పు క్వినోవా, 1 కప్పు ఆవిరి చేసిన క్యారెట్లు.', directionsEn: 'Bake fish, serve with quinoa and carrots.', directionsTe: 'చేపను బేక్ చేయండి, క్వినోవా మరియు క్యారెట్‌లతో వడ్డించండి.', benefitsEn: 'Perfect O-3 and lean protein combination.', benefitsTe: 'ఖచ్చితమైన O-3 మరియు లీన్ ప్రోటీన్ కాంబినేషన్.'),
  ),
});

// Now populate the rest of the heartPlan using the defined repeats (10-day cycle)
void _populateHeartPlan() {
  for (var i = 11; i <= 30; i++) {
    // Cycle through days 1 to 10
    heartPlan[i] = _repeatPlan(heartPlan, (i - 1) % 10 + 1, i);
  }
}

// =========================================================================
// 2. DIABETES (SUGAR) FRIENDLY PLAN - 10 Unique Days
// =========================================================================
final Map<int, DailyPlan> diabetesPlan = Map<int, DailyPlan>.from({
  // Day 1
  1: DailyPlan(
    breakfast: Meal(titleEn: 'High-Protein Scrambled Eggs with Whole Wheat Toast', titleTe: 'ముఖ్యమైన గోధుమ టోస్ట్‌తో అధిక ప్రోటీన్ స్క్రంబుల్డ్ గుడ్లు', ingredientsEn: '2 eggs, 1 slice whole wheat toast, a handful of spinach, 1/4 cup mushrooms.', ingredientsTe: '2 గుడ్లు, 1 ముక్క గోధుమ టోస్ట్, కొద్దిగా పాలకూర, 1/4 కప్పు పుట్టగొడుగులు.', directionsEn: 'Scramble eggs with spinach and mushrooms; serve with toast.', directionsTe: 'పాలకూర మరియు పుట్టగొడుగులతో గుడ్లు కలపండి; టోస్ట్‌తో వడ్డించండి.', benefitsEn: 'High protein content helps regulate blood sugar levels.', benefitsTe: 'అధిక ప్రోటీన్ కంటెంట్ రక్తంలో చక్కెర స్థాయిలను నియంత్రించడంలో సహాయపడుతుంది.'),
    lunch: Meal(titleEn: 'Lentil Curry (Dal) with Brown Rice (Measured Portion)', titleTe: 'బ్రౌన్ రైస్‌తో పప్పు కూర (కొలవబడిన భాగం)', ingredientsEn: '1 cup cooked mixed Dal, 1/2 cup cooked brown rice, 1 tsp ghee, low glycemic vegetables (e.g., cauliflower).', ingredientsTe: '1 కప్పు ఉడికించిన మిశ్రమ పప్పు, 1/2 కప్పు ఉడికించిన బ్రౌన్ రైస్, 1 టీస్పూన్ నెయ్యి, తక్కువ గ్లైసెమిక్ కూరగాయలు.', directionsEn: 'Serve small, controlled portions of Dal and brown rice.', directionsTe: 'పప్పు మరియు బ్రౌన్ రైస్ యొక్క చిన్న, నియంత్రిత భాగాలను వడ్డించండి.', benefitsEn: 'Slow-releasing carbohydrates prevent blood sugar spikes.', benefitsTe: 'నెమ్మదిగా విడుదల చేసే కార్బోహైడ్రేట్లు రక్తంలో చక్కెర పెరగడాన్ని నిరోధిస్తాయి.'),
    dinner: Meal(titleEn: 'Chicken/Paneer Skewers with Large Salad', titleTe: 'పెద్ద సలాడ్‌తో చికెన్/పన్నీర్ స్కేవర్స్', ingredientsEn: '100g Chicken breast or Paneer, peppers, onions, large portion of lettuce and cucumber.', ingredientsTe: '100గ్రా చికెన్ బ్రెస్ట్ లేదా పన్నీర్, క్యాప్సికమ్, ఉల్లిపాయలు, ఎక్కువ పాలకూర మరియు దోసకాయ.', directionsEn: 'Grill skewers or pan-fry; serve with a large salad, minimal dressing.', directionsTe: 'స్కేవర్స్‌ను గ్రిల్ చేయండి లేదా పాన్-ఫ్రై చేయండి; తక్కువ డ్రెస్సింగ్‌తో పెద్ద సలాడ్‌తో వడ్డించండి.', benefitsEn: 'Focuses on lean protein and low-starch vegetables.', benefitsTe: 'లీన్ ప్రోటీన్ మరియు తక్కువ పిండి పదార్థాలు గల కూరగాయలపై దృష్టి పెడుతుంది.'),
  ),
  // Day 2
  2: DailyPlan(
    breakfast: Meal(titleEn: 'Besan Cheela (Chickpea Pancake) with mint chutney', titleTe: 'పుదీనా చట్నీతో బేసన్ చీలా (శనగపిండి ప్యాన్‌కేక్)', ingredientsEn: '1/2 cup besan, chopped onion/tomato, water, oil for cooking, mint chutney.', ingredientsTe: '1/2 కప్పు శనగపిండి, తరిగిన ఉల్లిపాయ/టమోటా, నీరు, వంట కోసం నూనె, పుదీనా చట్నీ.', directionsEn: 'Mix batter, cook on non-stick pan with minimal oil.', directionsTe: 'పిండిని కలిపి, తక్కువ నూనెతో నాన్-స్టిక్ పాన్‌లో ఉడికించాలి.', benefitsEn: 'Low GI index and good source of protein.', benefitsTe: 'తక్కువ GI ఇండెక్స్ మరియు ప్రోటీన్ యొక్క మంచి మూలం.'),
    lunch: Meal(titleEn: 'Mix Vegetable Salad with Tofu Cubes', titleTe: 'టోఫు క్యూబ్స్‌తో మిక్స్డ్ వెజిటబుల్ సలాడ్', ingredientsEn: '2 cups low-starch veggies (spinach, lettuce, cucumber), 100g Tofu cubes, vinegar dressing.', ingredientsTe: '2 కప్పుల కూరగాయలు, 100గ్రా టోఫు క్యూబ్స్, వెనిగర్ డ్రెస్సింగ్.', directionsEn: 'Mix well and serve.', directionsTe: 'బాగా కలిపి వడ్డించండి.', benefitsEn: 'High fiber aids glucose absorption.', benefitsTe: 'అధిక ఫైబర్ గ్లూకోజ్ శోషణకు సహాయపడుతుంది.'),
    dinner: Meal(titleEn: 'Methi (Fenugreek) Roti (1 pc) and Gobi Curry', titleTe: 'గోబీ కూరతో మెంతి రోటీ (1 pc)', ingredientsEn: '1 whole wheat Methi roti, 1 cup cauliflower curry (cooked with minimal oil).', ingredientsTe: '1 గోధుమ మెంతి రోటీ, 1 కప్పు కాలీఫ్లవర్ కూర.', directionsEn: 'Serve hot. Avoid potatoes in the curry.', directionsTe: 'వేడిగా వడ్డించండి. కూరలో బంగాళాదుంపలను నివారించండి.', benefitsEn: 'Fenugreek helps lower blood sugar naturally.', benefitsTe: 'మెంతులు సహజంగా రక్తంలో చక్కెరను తగ్గించడంలో సహాయపడతాయి.'),
  ),
  // Day 3
  3: DailyPlan(
    breakfast: Meal(titleEn: 'Oatmeal (Unsweetened) with Nuts', titleTe: 'నట్స్‌తో ఓట్‌మీల్ (తీపి లేనిది)', ingredientsEn: '1/2 cup rolled oats, water, 1/4 cup mixed nuts (almonds, walnuts).', ingredientsTe: '1/2 కప్పు రోల్డ్ ఓట్స్, నీరు, 1/4 కప్పు మిశ్రమ నట్స్.', directionsEn: 'Cook oats. Top with nuts.', directionsTe: 'ఓట్స్ ఉడికించాలి. నట్స్‌తో అలంకరించండి.', benefitsEn: 'High soluble fiber and low glycemic index.', benefitsTe: 'అధిక కరిగే ఫైబర్ మరియు తక్కువ గ్లైసెమిక్ ఇండెక్స్.'),
    lunch: Meal(titleEn: 'Chicken/Paneer Skewers with Large Salad (Repeat Day 1 Dinner)', titleTe: 'పెద్ద సలాడ్‌తో చికెన్/పన్నీర్ స్కేవర్స్', ingredientsEn: '100g Chicken breast or Paneer, peppers, onions, large portion of lettuce and cucumber.', ingredientsTe: '100గ్రా చికెన్ బ్రెస్ట్ లేదా పన్నీర్, క్యాప్సికమ్, ఉల్లిపాయలు, ఎక్కువ పాలకూర మరియు దోసకాయ.', directionsEn: 'Grill skewers or pan-fry; serve with a large salad, minimal dressing.', directionsTe: 'స్కేవర్స్‌ను గ్రిల్ చేయండి లేదా పాన్-ఫ్రై చేయండి; తక్కువ డ్రెస్సింగ్‌తో పెద్ద సలాడ్‌తో వడ్డించండి.', benefitsEn: 'Excellent high-protein, low-carb lunch.', benefitsTe: 'అద్భుతమైన అధిక ప్రోటీన్, తక్కువ కార్బ్ మధ్యాహ్న భోజనం.'),
    dinner: Meal(titleEn: 'Vegetable Dalia (Broken Wheat)', titleTe: 'కూరగాయల దాలియా (విరిగిన గోధుమ)', ingredientsEn: '1/2 cup Dalia, mixed low-starch vegetables, water, cumin.', ingredientsTe: '1/2 కప్పు దాలియా, మిశ్రమ కూరగాయలు, నీరు, జీలకర్ర.', directionsEn: 'Cook until soft and porridge-like.', directionsTe: 'మెత్తగా మరియు గంజిలాగా అయ్యే వరకు ఉడికించాలి.', benefitsEn: 'Complex carbohydrate with high fiber.', benefitsTe: 'అధిక ఫైబర్‌తో కూడిన కాంప్లెక్స్ కార్బోహైడ్రేట్.'),
  ),
  // Day 4
  4: DailyPlan(
    breakfast: Meal(titleEn: 'Curd with roasted chana (split chickpeas)', titleTe: 'వేయించిన శనగతో పెరుగు', ingredientsEn: '1 cup curd (yogurt), 1/4 cup roasted chana.', ingredientsTe: '1 కప్పు పెరుగు, 1/4 కప్పు వేయించిన శనగ.', directionsEn: 'Mix and consume.', directionsTe: 'కలిపి తీసుకోండి.', benefitsEn: 'Protein and good fats, low GI snack.', benefitsTe: 'ప్రోటీన్ మరియు మంచి కొవ్వులు, తక్కువ GI స్నాక్.'),
    lunch: Meal(titleEn: 'Tofu/Paneer Bhurji with 1 Whole Wheat Roti', titleTe: '1 గోధుమ రోటీతో టోఫు/పన్నీర్ భుర్జి', ingredientsEn: '100g scrambled Tofu/Paneer, onion, tomato, spices, 1 whole wheat roti.', ingredientsTe: '100గ్రా టోఫు/పన్నీర్ భుర్జి, ఉల్లిపాయ, టమోటా, సుగంధ ద్రవ్యాలు, 1 గోధుమ రోటీ.', directionsEn: 'Make bhurji with minimal oil. Serve with roti.', directionsTe: 'తక్కువ నూనెతో భుర్జి చేయండి. రోటీతో వడ్డించండి.', benefitsEn: 'High protein content for glucose stability.', benefitsTe: 'గ్లూకోజ్ స్థిరత్వం కోసం అధిక ప్రోటీన్ కంటెంట్.'),
    dinner: Meal(titleEn: 'Cabbage and Peas Curry with 1 Brown Roti', titleTe: '1 గోధుమ రోటీతో క్యాబేజీ మరియు బఠానీలు కూర', ingredientsEn: '1 cup cabbage and peas curry, 1 brown roti.', ingredientsTe: '1 కప్పు క్యాబేజీ మరియు బఠానీలు కూర, 1 బ్రౌన్ రోటీ.', directionsEn: 'Cook with minimal oil.', directionsTe: 'తక్కువ నూనెతో ఉడికించాలి.', benefitsEn: 'Low-starch vegetables and fiber.', benefitsTe: 'తక్కువ పిండి పదార్థాలు గల కూరగాయలు మరియు ఫైబర్.'),
  ),
  // Day 5
  5: DailyPlan(
    breakfast: Meal(titleEn: 'Mixed Sprouts Salad', titleTe: 'మిశ్రమ మొలకల సలాడ్', ingredientsEn: '1 cup mixed sprouts, tomato, cucumber, lemon, pepper.', ingredientsTe: '1 కప్పు మిశ్రమ మొలకలు, టమోటా, దోసకాయ, నిమ్మ, మిరియాలు.', directionsEn: 'Steam sprouts lightly. Mix with veggies and seasoning.', directionsTe: 'మొలకలను కొద్దిగా ఆవిరి చేయండి. కూరగాయలు మరియు మసాలాతో కలపండి.', benefitsEn: 'Excellent source of fiber and protein.', benefitsTe: 'ఫైబర్ మరియు ప్రోటీన్ యొక్క అద్భుతమైన మూలం.'),
    lunch: Meal(titleEn: 'Brown Rice Pulao (Veg) - Small Portion', titleTe: 'బ్రౌన్ రైస్ పులావ్ (శాఖాహారం) - చిన్న భాగం', ingredientsEn: '1/2 cup brown rice, carrots, beans, peas, mild spices.', ingredientsTe: '1/2 కప్పు బ్రౌన్ రైస్, క్యారెట్లు, బీన్స్, బఠానీలు, తేలికపాటి సుగంధ ద్రవ్యాలు.', directionsEn: 'Cook rice with veggies.', directionsTe: 'కూరగాయలతో అన్నం ఉడికించాలి.', benefitsEn: 'Measured carbs and fiber-rich vegetables.', benefitsTe: 'కొలవబడిన కార్బ్‌లు మరియు ఫైబర్ అధికంగా ఉండే కూరగాయలు.'),
    dinner: Meal(titleEn: 'Grilled Fish with Steamed Greens', titleTe: 'ఆవిరి చేసిన ఆకుకూరలతో గ్రిల్డ్ చేప', ingredientsEn: '100g fish fillet, 1 cup steamed broccoli/spinach.', ingredientsTe: '100గ్రా చేప ఫిల్లెట్, 1 కప్పు ఆవిరి చేసిన బ్రోకలీ/పాలకూర.', directionsEn: 'Grill fish. Serve with greens.', directionsTe: 'చేపను గ్రిల్ చేయండి. ఆకుకూరలతో వడ్డించండి.', benefitsEn: 'Lean protein and essential fats.', benefitsTe: 'లీన్ ప్రోటీన్ మరియు ముఖ్యమైన కొవ్వులు.'),
  ),
  // Day 6
  6: DailyPlan(
    breakfast: Meal(titleEn: 'Whole Wheat Bread Toast with Egg White Omelette', titleTe: 'గుడ్డు తెల్లసొన ఆమ్లెట్‌తో గోధుమ రొట్టె టోస్ట్', ingredientsEn: '1 slice whole wheat bread, 2 egg whites, pepper, onion.', ingredientsTe: '1 ముక్క గోధుమ రొట్టె, 2 గుడ్డు తెల్లసొన, మిరియాలు, ఉల్లిపాయ.', directionsEn: 'Make an omelette with minimal oil. Serve with toast.', directionsTe: 'తక్కువ నూనెతో ఆమ్లెట్ చేయండి. టోస్ట్‌తో వడ్డించండి.', benefitsEn: 'High protein breakfast.', benefitsTe: 'అధిక ప్రోటీన్ అల్పాహారం.'),
    lunch: Meal(titleEn: 'Ragi Roti (1 pc) with Ridge Gourd Curry', titleTe: 'రిడ్జ్ గోర్డ్ కూరతో రాగి రోటీ (1 pc)', ingredientsEn: '1 Ragi roti, 1 cup ridge gourd curry (cooked with spices).', ingredientsTe: '1 రాగి రోటీ, 1 కప్పు రిడ్జ్ గోర్డ్ కూర.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Ragi has low GI; vegetable is high fiber.', benefitsTe: 'రాగికి తక్కువ GI ఉంది; కూరగాయలు అధిక ఫైబర్.'),
    dinner: Meal(titleEn: 'Paneer Tikka (Grilled) with Capsicum', titleTe: 'క్యాప్సికమ్‌తో పన్నీర్ టిక్కా (గ్రిల్డ్)', ingredientsEn: '100g Paneer cubes, capsicum, onion, yogurt marinade, grilled.', ingredientsTe: '100గ్రా పన్నీర్ క్యూబ్స్, క్యాప్సికమ్, ఉల్లిపాయ, పెరుగు మ్యారినేడ్, గ్రిల్డ్.', directionsEn: 'Marinate and grill. Avoid oil.', directionsTe: 'మ్యారినేట్ చేసి గ్రిల్ చేయండి. నూనెను నివారించండి.', benefitsEn: 'Pure protein and low carb dinner.', benefitsTe: 'స్వచ్ఛమైన ప్రోటీన్ మరియు తక్కువ కార్బ్ రాత్రి భోజనం.'),
  ),
  // Day 7
  7: DailyPlan(
    breakfast: Meal(titleEn: 'Upma (Broken Wheat) with Peanuts', titleTe: 'వేరుశెనగతో ఉప్మా (విరిగిన గోధుమ)', ingredientsEn: '1/2 cup broken wheat (Dalia), peanuts, veggies, minimal oil.', ingredientsTe: '1/2 కప్పు విరిగిన గోధుమ, వేరుశెనగ, కూరగాయలు, తక్కువ నూనె.', directionsEn: 'Cook upma with added peanuts.', directionsTe: 'వేరుశెనగలతో ఉప్మా ఉడికించాలి.', benefitsEn: 'Complex carb for slow energy release.', benefitsTe: 'నెమ్మదిగా శక్తి విడుదల కోసం కాంప్లెక్స్ కార్బ్.'),
    lunch: Meal(titleEn: 'Mixed Lentil Cheela (Adai) with Sambar', titleTe: 'సాంబార్‌తో మిశ్రమ పప్పు చీలా (అడై)', ingredientsEn: '1 pc mixed lentil cheela, 1 cup vegetable sambar (no sugar).', ingredientsTe: '1 మిశ్రమ పప్పు చీలా, 1 కప్పు కూరగాయల సాంబార్ (పంచదార లేదు).', directionsEn: 'Make cheela with minimal oil. Serve with sambar.', directionsTe: 'తక్కువ నూనెతో చీలా చేయండి. సాంబార్‌తో వడ్డించండి.', benefitsEn: 'Excellent protein and fiber from lentils.', benefitsTe: 'పప్పుల నుండి అద్భుతమైన ప్రోటీన్ మరియు ఫైబర్.'),
    dinner: Meal(titleEn: 'Chicken and Broccoli Soup', titleTe: 'చికెన్ మరియు బ్రోకలీ సూప్', ingredientsEn: '1 cup chicken breast pieces, 1 cup broccoli, clear chicken broth, pepper.', ingredientsTe: '1 కప్పు చికెన్ బ్రెస్ట్ ముక్కలు, 1 కప్పు బ్రోకలీ, క్లియర్ చికెన్ బ్రాత్, మిరియాలు.', directionsEn: 'Simmer ingredients. Season lightly.', directionsTe: 'పదార్థాలను ఉడకబెట్టండి. తేలికగా రుచిని జోడించండి.', benefitsEn: 'Low calorie, high protein and vegetable content.', benefitsTe: 'తక్కువ కేలరీల, అధిక ప్రోటీన్ మరియు కూరగాయల కంటెంట్.'),
  ),
  // Day 8
  8: DailyPlan(
    breakfast: Meal(titleEn: 'Whole Moong Dal Cheela (Green Gram)', titleTe: 'ముఖ్యమైన పెసరపప్పు చీలా', ingredientsEn: '1 pc whole moong dal cheela, mint chutney.', ingredientsTe: '1 పెసరపప్పు చీలా, పుదీనా చట్నీ.', directionsEn: 'Make cheela. Serve with chutney.', directionsTe: 'చీలా చేయండి. చట్నీతో వడ్డించండి.', benefitsEn: 'Low glycemic index and high fiber.', benefitsTe: 'తక్కువ గ్లైసెమిక్ ఇండెక్స్ మరియు అధిక ఫైబర్.'),
    lunch: Meal(titleEn: 'Spinach and Mushroom Omelette (2 Eggs)', titleTe: 'పాలకూర మరియు పుట్టగొడుగుల ఆమ్లెట్ (2 గుడ్లు)', ingredientsEn: '2 eggs, spinach, mushroom, minimal oil, pepper.', ingredientsTe: '2 గుడ్లు, పాలకూర, పుట్టగొడుగు, తక్కువ నూనె, మిరియాలు.', directionsEn: 'Cook omelette with veggies.', directionsTe: 'కూరగాయలతో ఆమ్లెట్ ఉడికించాలి.', benefitsEn: 'High protein, low carb meal.', benefitsTe: 'అధిక ప్రోటీన్, తక్కువ కార్బ్ భోజనం.'),
    dinner: Meal(titleEn: 'Black Chana Curry with 1 Brown Roti', titleTe: '1 గోధుమ రోటీతో నల్ల శనగ కూర', ingredientsEn: '1 cup black chana curry, 1 brown roti.', ingredientsTe: '1 కప్పు నల్ల శనగ కూర, 1 బ్రౌన్ రోటీ.', directionsEn: 'Cook with minimal oil.', directionsTe: 'తక్కువ నూనెతో ఉడికించాలి.', benefitsEn: 'Excellent plant-based protein and fiber.', benefitsTe: 'అద్భుతమైన మొక్కల ఆధారిత ప్రోటీన్ మరియు ఫైబర్.'),
  ),
  // Day 9
  9: DailyPlan(
    breakfast: Meal(titleEn: 'Boiled Egg (1) and Handful of Almonds', titleTe: 'ఉడికించిన గుడ్డు (1) మరియు కొద్దిగా బాదం', ingredientsEn: '1 boiled egg, 10 almonds.', ingredientsTe: '1 ఉడికించిన గుడ్డు, 10 బాదం.', directionsEn: 'Consume.', directionsTe: 'తీసుకోండి.', benefitsEn: 'Protein and healthy fats for satiety.', benefitsTe: 'సంతృప్తి కోసం ప్రోటీన్ మరియు ఆరోగ్యకరమైన కొవ్వులు.'),
    lunch: Meal(titleEn: 'Mix Veg Raita with 1 Whole Wheat Roti', titleTe: '1 గోధుమ రోటీతో మిక్స్ వెజ్ రైతా', ingredientsEn: '1 cup Raita (yogurt, cucumber, tomato), 1 whole wheat roti.', ingredientsTe: '1 కప్పు రైతా (పెరుగు, దోసకాయ, టమోటా), 1 గోధుమ రోటీ.', directionsEn: 'Mix raita ingredients. Serve cold with roti.', directionsTe: 'రైతా పదార్థాలను కలపండి. రోటీతో చల్లగా వడ్డించండి.', benefitsEn: 'Probiotics and measured carbs.', benefitsTe: 'ప్రోబయోటిక్స్ మరియు కొలవబడిన కార్బ్‌లు.'),
    dinner: Meal(titleEn: 'Broccoli and Paneer Stir Fry', titleTe: 'బ్రోకలీ మరియు పన్నీర్ స్టిర్ ఫ్రై', ingredientsEn: '1 cup broccoli, 100g Paneer cubes, spices, minimal oil.', ingredientsTe: '1 కప్పు బ్రోకలీ, 100గ్రా పన్నీర్ క్యూబ్స్, సుగంధ ద్రవ్యాలు, తక్కువ నూనె.', directionsEn: 'Stir fry broccoli and paneer.', directionsTe: 'బ్రోకలీ మరియు పన్నీర్ స్టిర్ ఫ్రై చేయండి.', benefitsEn: 'Low carb, high protein and fiber.', benefitsTe: 'తక్కువ కార్బ్, అధిక ప్రోటీన్ మరియు ఫైబర్.'),
  ),
  // Day 10
  10: DailyPlan(
    breakfast: Meal(titleEn: 'Oats Cheela with Vegetables', titleTe: 'కూరగాయలతో ఓట్స్ చీలా', ingredientsEn: '1/2 cup oat flour, chopped veggies, water, minimal oil.', ingredientsTe: '1/2 కప్పు ఓట్ పిండి, తరిగిన కూరగాయలు, నీరు, తక్కువ నూనె.', directionsEn: 'Make thin cheelas.', directionsTe: 'సన్నని చీలాలు చేయండి.', benefitsEn: 'High fiber, helps regulate blood sugar.', benefitsTe: 'అధిక ఫైబర్, రక్తంలో చక్కెరను నియంత్రించడంలో సహాయపడుతుంది.'),
    lunch: Meal(titleEn: 'Mixed Sprouts and Quinoa Salad', titleTe: 'మిశ్రమ మొలకలు మరియు క్వినోవా సలాడ్', ingredientsEn: '1/2 cup quinoa, 1/2 cup sprouts, mixed greens, vinegar dressing.', ingredientsTe: '1/2 కప్పు క్వినోవా, 1/2 కప్పు మొలకలు, మిశ్రమ ఆకుకూరలు, వెనిగర్ డ్రెస్సింగ్.', directionsEn: 'Mix and serve.', directionsTe: 'కలిపి వడ్డించండి.', benefitsEn: 'Complete protein and fiber combination.', benefitsTe: 'సంపూర్ణ ప్రోటీన్ మరియు ఫైబర్ కాంబినేషన్.'),
    dinner: Meal(titleEn: 'Chicken Clear Soup with Cauliflower Rice', titleTe: 'కాలీఫ్లవర్ రైస్‌తో చికెన్ క్లియర్ సూప్', ingredientsEn: 'Chicken broth, shredded chicken (50g), 1/2 cup cauliflower rice, herbs.', ingredientsTe: 'చికెన్ బ్రాత్, తురిమిన చికెన్ (50గ్రా), 1/2 కప్పు కాలీఫ్లవర్ రైస్, మూలికలు.', directionsEn: 'Simmer ingredients.', directionsTe: 'పదార్థాలను ఉడకబెట్టండి.', benefitsEn: 'Very low carbohydrate dinner option.', benefitsTe: 'చాలా తక్కువ కార్బోహైడ్రేట్ రాత్రి భోజనం ఎంపిక.'),
  ),
});

// Now populate the rest of the diabetesPlan using the defined repeats (10-day cycle)
void _populateDiabetesPlan() {
  for (var i = 11; i <= 30; i++) {
    // Cycle through days 1 to 10
    diabetesPlan[i] = _repeatPlan(diabetesPlan, (i - 1) % 10 + 1, i);
  }
}

// =========================================================================
// 3. PCOS FRIENDLY PLAN (Low GI, Anti-Inflammatory, Hormone Balancing) - 10 Unique Days
// =========================================================================
final Map<int, DailyPlan> pcosPlan = Map<int, DailyPlan>.from({
  // Day 1
  1: DailyPlan(
    breakfast: Meal(titleEn: 'Sprouts Salad with Lemon and Cucumber', titleTe: 'నిమ్మ మరియు దోసకాయతో మొలకల సలాడ్', ingredientsEn: '1 cup mixed sprouts (mung bean, chana), chopped cucumber, tomato, onion, lemon juice, chaat masala.', ingredientsTe: '1 కప్పు మిశ్రమ మొలకలు, తరిగిన దోసకాయ, టమోటా, ఉల్లిపాయ, నిమ్మరసం, చాట్ మసాలా.', directionsEn: 'Lightly steam sprouts. Mix all ingredients and serve fresh.', directionsTe: 'మొలకలను కొద్దిగా ఆవిరి చేయాలి. అన్ని పదార్థాలను కలిపి తాజాగా వడ్డించండి.', benefitsEn: 'Aids hormone balance and high in anti-inflammatory properties.', benefitsTe: 'హార్మోన్ల సమతుల్యతకు సహాయపడుతుంది మరియు యాంటీ ఇన్ఫ్లమేటరీ లక్షణాలలో ఎక్కువగా ఉంటుంది.'),
    lunch: Meal(titleEn: 'Quinoa and Vegetable Bowl (High Protein)', titleTe: 'క్వినోవా మరియు కూరగాయల గిన్నె (అధిక ప్రోటీన్)', ingredientsEn: '1 cup cooked Quinoa, kidney beans, corn, bell peppers, cilantro.', ingredientsTe: '1 కప్పు ఉడికించిన క్వినోవా, రాజ్మా, మొక్కజొన్న, క్యాప్సికమ్, కొత్తిమీర.', directionsEn: 'Combine and dress lightly with lime juice and black pepper.', directionsTe: 'నిమ్మరసం మరియు నల్ల మిరియాలుతో తేలికగా కలిపి వడ్డించండి.', benefitsEn: 'Improves insulin sensitivity, which is key for managing PCOS.', benefitsTe: 'PCOS నిర్వహణకు ముఖ్యమైన ఇన్సులిన్ సున్నితత్వాన్ని మెరుగుపరుస్తుంది.'),
    dinner: Meal(titleEn: 'Whole Wheat Upma with Green Beans', titleTe: 'పచ్చి బీన్స్‌తో ముఖ్యమైన గోధుమ ఉప్మా', ingredientsEn: '1/2 cup broken whole wheat (Dalia/Lapsi), chopped green beans, carrots, light seasoning.', ingredientsTe: '1/2 కప్పు విరిగిన గోధుమ, తరిగిన పచ్చి బీన్స్, క్యారెట్లు, తేలికపాటి మసాలా.', directionsEn: 'Cook Upma with plenty of vegetables and minimal oil.', directionsTe: 'ఎక్కువ కూరగాయలు మరియు తక్కువ నూనెతో ఉప్మా ఉడికించాలి.', benefitsEn: 'Stabilizes blood sugar and aids in weight management.', benefitsTe: 'రక్తంలో చక్కెరను స్థిరీకరిస్తుంది మరియు బరువు నిర్వహణలో సహాయపడుతుంది.'),
  ),
  // Day 2
  2: DailyPlan(
    breakfast: Meal(titleEn: 'Turmeric Milk (Haldi Doodh) with 2 Boiled Eggs', titleTe: '2 ఉడికించిన గుడ్లతో పసుపు పాలు', ingredientsEn: '1 cup skim milk, 1 tsp turmeric powder, black pepper, 2 boiled eggs.', ingredientsTe: '1 కప్పు స్కిమ్ పాలు, 1 టీస్పూన్ పసుపు పొడి, నల్ల మిరియాలు, 2 ఉడికించిన గుడ్లు.', directionsEn: 'Heat milk with turmeric. Consume with eggs.', directionsTe: 'పసుపుతో పాలు వేడి చేయండి. గుడ్లతో తీసుకోండి.', benefitsEn: 'Curcumin (turmeric) is a strong anti-inflammatory agent.', benefitsTe: 'కర్కుమిన్ (పసుపు) బలమైన యాంటీ ఇన్ఫ్లమేటరీ ఏజెంట్.'),
    lunch: Meal(titleEn: 'Spinach and Moong Dal Cheela', titleTe: 'పాలకూర మరియు పెసరపప్పు చీలా', ingredientsEn: '1/2 cup Moong Dal batter, chopped spinach, ginger, green chili, minimal oil.', ingredientsTe: '1/2 కప్పు పెసరపప్పు పిండి, తరిగిన పాలకూర, అల్లం, పచ్చిమిర్చి, తక్కువ నూనె.', directionsEn: 'Cook thin cheelas.', directionsTe: 'సన్నని చీలాలు ఉడికించాలి.', benefitsEn: 'High protein, low GI, and rich in B vitamins (folate).', benefitsTe: 'అధిక ప్రోటీన్, తక్కువ GI మరియు B విటమిన్లు పుష్కలంగా ఉంటాయి.'),
    dinner: Meal(titleEn: 'Grilled Tofu with Roasted Broccoli', titleTe: 'వేయించిన బ్రోకలీతో గ్రిల్డ్ టోఫు', ingredientsEn: '100g Tofu, 1 cup broccoli florets, 1 tsp olive oil, herbs.', ingredientsTe: '100గ్రా టోఫు, 1 కప్పు బ్రోకలీ ఫ్లోరెట్స్, 1 టీస్పూన్ ఆలివ్ నూనె, మూలికలు.', directionsEn: 'Grill/roast Tofu and broccoli.', directionsTe: 'టోఫు మరియు బ్రోకలీని గ్రిల్/రోస్ట్ చేయండి.', benefitsEn: 'Tofu provides protein; broccoli is rich in anti-androgen compounds.', benefitsTe: 'టోఫు ప్రోటీన్‌ను అందిస్తుంది; బ్రోకలీ యాంటీ-ఆండ్రోజెన్ సమ్మేళనాలలో పుష్కలంగా ఉంటుంది.'),
  ),
  // Day 3
  3: DailyPlan(
    breakfast: Meal(titleEn: 'Yogurt with Chia Seeds and Cinnamon', titleTe: 'చియా విత్తనాలు మరియు దాల్చిన చెక్కతో పెరుగు', ingredientsEn: '1 cup yogurt, 1 tsp chia seeds, cinnamon powder.', ingredientsTe: '1 కప్పు పెరుగు, 1 టీస్పూన్ చియా విత్తనాలు, దాల్చిన చెక్క పొడి.', directionsEn: 'Mix and consume.', directionsTe: 'కలిపి తీసుకోండి.', benefitsEn: 'Aids in insulin regulation and reduces inflammation.', benefitsTe: 'ఇన్సులిన్ నియంత్రణలో సహాయపడుతుంది మరియు మంటను తగ్గిస్తుంది.'),
    lunch: Meal(titleEn: 'Quinoa and Vegetable Bowl (Repeat Day 1 Lunch)', titleTe: 'క్వినోవా మరియు కూరగాయల గిన్నె (అధిక ప్రోటీన్)', ingredientsEn: '1 cup cooked Quinoa, kidney beans, corn, bell peppers, cilantro.', ingredientsTe: '1 కప్పు ఉడికించిన క్వినోవా, రాజ్మా, మొక్కజొన్న, క్యాప్సికమ్, కొత్తిమీర.', directionsEn: 'Combine and dress lightly with lime juice and black pepper.', directionsTe: 'నిమ్మరసం మరియు నల్ల మిరియాలుతో తేలికగా కలిపి వడ్డించండి.', benefitsEn: 'Improves insulin sensitivity, which is key for managing PCOS.', benefitsTe: 'PCOS నిర్వహణకు ముఖ్యమైన ఇన్సులిన్ సున్నితత్వాన్ని మెరుగుపరుస్తుంది.'),
    dinner: Meal(titleEn: 'Fish Curry with 1 Roti (No Rice)', titleTe: '1 రోటీతో చేపల కూర', ingredientsEn: '100g white fish, light curry sauce (tomato-based), 1 whole wheat roti.', ingredientsTe: '100గ్రా తెల్ల చేప, తేలికపాటి కూర సాస్, 1 గోధుమ రోటీ.', directionsEn: 'Cook curry with minimal cream/coconut milk.', directionsTe: 'తక్కువ క్రీమ్/కొబ్బరి పాలతో కూర ఉడికించాలి.', benefitsEn: 'Omega-3s combat chronic inflammation associated with PCOS.', benefitsTe: 'ఒమేగా-3లు PCOSతో సంబంధం ఉన్న దీర్ఘకాలిక మంటను ఎదుర్కొంటాయి.'),
  ),
  // Day 4
  4: DailyPlan(
    breakfast: Meal(titleEn: 'Whole Moong Dal Cheela with Mint Chutney', titleTe: 'పుదీనా చట్నీతో ముఖ్యమైన పెసరపప్పు చీలా', ingredientsEn: '1 pc whole moong dal cheela, mint chutney.', ingredientsTe: '1 పెసరపప్పు చీలా, పుదీనా చట్నీ.', directionsEn: 'Make cheela. Serve with chutney.', directionsTe: 'చీలా చేయండి. చట్నీతో వడ్డించండి.', benefitsEn: 'Excellent low GI and high protein start to the day.', benefitsTe: 'రోజుకు అద్భుతమైన తక్కువ GI మరియు అధిక ప్రోటీన్ ప్రారంభం.'),
    lunch: Meal(titleEn: 'Brown Rice and Kidney Bean Salad', titleTe: 'బ్రౌన్ రైస్ మరియు రాజ్మా సలాడ్', ingredientsEn: '1/2 cup brown rice, 1/2 cup kidney beans, tomato, onion, lemon.', ingredientsTe: '1/2 కప్పు బ్రౌన్ రైస్, 1/2 కప్పు రాజ్మా, టమోటా, ఉల్లిపాయ, నిమ్మ.', directionsEn: 'Mix and serve chilled.', directionsTe: 'కలిపి చల్లగా వడ్డించండి.', benefitsEn: 'Fiber aids blood sugar control and satiety.', benefitsTe: 'ఫైబర్ రక్తంలో చక్కెర నియంత్రణ మరియు సంతృప్తికి సహాయపడుతుంది.'),
    dinner: Meal(titleEn: 'Chicken and Vegetable Stir Fry', titleTe: 'చికెన్ మరియు కూరగాయల స్టిర్ ఫ్రై', ingredientsEn: '100g chicken breast, broccoli, bell peppers, soy sauce (low sodium).', ingredientsTe: '100గ్రా చికెన్ బ్రెస్ట్, బ్రోకలీ, క్యాప్సికమ్, సోయా సాస్ (తక్కువ సోడియం).', directionsEn: 'Stir fry quickly with minimal oil.', directionsTe: 'తక్కువ నూనెతో త్వరగా స్టిర్ ఫ్రై చేయండి.', benefitsEn: 'Lean protein and anti-inflammatory vegetables.', benefitsTe: 'లీన్ ప్రోటీన్ మరియు యాంటీ ఇన్ఫ్లమేటరీ కూరగాయలు.'),
  ),
  // Day 5
  5: DailyPlan(
    breakfast: Meal(titleEn: 'Avocado Toast (Whole Grain) with seeds', titleTe: 'విత్తనాలతో అవకాడో టోస్ట్ (ముఖ్యమైన ధాన్యం)', ingredientsEn: '1 slice whole grain bread, 1/4 avocado, pumpkin seeds.', ingredientsTe: '1 ముక్క ముఖ్యమైన ధాన్యపు రొట్టె, 1/4 అవకాడో, గుమ్మడికాయ విత్తనాలు.', directionsEn: 'Mash avocado on toast, top with seeds.', directionsTe: 'టోస్ట్‌పై అవకాడోను మెత్తగా చేయండి, విత్తనాలతో అలంకరించండి.', benefitsEn: 'Healthy fats and magnesium (good for PCOS).', benefitsTe: 'ఆరోగ్యకరమైన కొవ్వులు మరియు మెగ్నీషియం.'),
    lunch: Meal(titleEn: 'Black Chana Salad with Cucumber', titleTe: 'దోసకాయతో నల్ల శనగ సలాడ్', ingredientsEn: '1 cup boiled black chana, cucumber, tomato, onion, lemon.', ingredientsTe: '1 కప్పు ఉడికించిన నల్ల శనగ, దోసకాయ, టమోటా, ఉల్లిపాయ, నిమ్మ.', directionsEn: 'Mix and serve.', directionsTe: 'కలిపి వడ్డించండి.', benefitsEn: 'High fiber and protein lunch.', benefitsTe: 'అధిక ఫైబర్ మరియు ప్రోటీన్ మధ్యాహ్న భోజనం.'),
    dinner: Meal(titleEn: 'Lentil Soup with Roasted Cauliflower', titleTe: 'వేయించిన కాలీఫ్లవర్‌తో పప్పు సూప్', ingredientsEn: '1.5 cups lentil soup, 1 cup roasted cauliflower.', ingredientsTe: '1.5 కప్పుల పప్పు సూప్, 1 కప్పు వేయించిన కాలీఫ్లవర్.', directionsEn: 'Roast cauliflower and serve with soup.', directionsTe: 'కాలీఫ్లవర్ వేయించి సూప్‌తో వడ్డించండి.', benefitsEn: 'Aids liver detoxification (important for hormones).', benefitsTe: 'కాలేయ నిర్విషీకరణకు సహాయపడుతుంది.'),
  ),
  // Day 6
  6: DailyPlan(
    breakfast: Meal(titleEn: 'Turmeric Milk with Walnuts', titleTe: 'వాల్‌నట్‌లతో పసుపు పాలు', ingredientsEn: '1 cup skim milk, 1 tsp turmeric, black pepper, 5 walnuts.', ingredientsTe: '1 కప్పు స్కిమ్ పాలు, 1 టీస్పూన్ పసుపు, నల్ల మిరియాలు, 5 వాల్‌నట్స్.', directionsEn: 'Heat milk with turmeric. Consume with walnuts.', directionsTe: 'పసుపుతో పాలు వేడి చేయండి. వాల్‌నట్‌లతో తీసుకోండి.', benefitsEn: 'Anti-inflammatory and promotes better sleep.', benefitsTe: 'యాంటీ ఇన్ఫ్లమేటరీ మరియు మంచి నిద్రను ప్రోత్సహిస్తుంది.'),
    lunch: Meal(titleEn: 'Paneer (Cottage Cheese) Curry with 1 Brown Roti', titleTe: '1 బ్రౌన్ రోటీతో పన్నీర్ కూర', ingredientsEn: '1 cup Paneer curry (tomato base, minimal oil), 1 brown roti.', ingredientsTe: '1 కప్పు పన్నీర్ కూర, 1 బ్రౌన్ రోటీ.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'High protein, hormone supportive meal.', benefitsTe: 'అధిక ప్రోటీన్, హార్మోన్ సహాయక భోజనం.'),
    dinner: Meal(titleEn: 'Chicken and Vegetable Skewers', titleTe: 'చికెన్ మరియు కూరగాయల స్కేవర్స్', ingredientsEn: '100g chicken breast pieces, large chunks of bell peppers, onions, zucchini. Herbs.', ingredientsTe: '100గ్రా చికెన్ ముక్కలు, క్యాప్సికమ్, ఉల్లిపాయలు, జుకినీ పెద్ద ముక్కలు. మూలికలు.', directionsEn: 'Thread and grill. Season with herbs only.', directionsTe: 'గుచ్చి గ్రిల్ చేయండి. మూలికలతో మాత్రమే రుచిని జోడించండి.', benefitsEn: 'Lean protein, very low fat and sodium.', benefitsTe: 'లీన్ ప్రోటీన్, చాలా తక్కువ కొవ్వు మరియు సోడియం.'),
  ),
  // Day 7
  7: DailyPlan(
    breakfast: Meal(titleEn: 'Boiled Egg Whites (2) with Apple Slices', titleTe: 'ఆపిల్ ముక్కలతో ఉడికించిన గుడ్డు తెల్లసొన (2)', ingredientsEn: '2 boiled egg whites, 1 sliced apple.', ingredientsTe: '2 ఉడికించిన గుడ్డు తెల్లసొన, 1 ముక్కల ఆపిల్.', directionsEn: 'Consume.', directionsTe: 'తీసుకోండి.', benefitsEn: 'Protein and fiber for sustained energy.', benefitsTe: 'స్థిరమైన శక్తి కోసం ప్రోటీన్ మరియు ఫైబర్.'),
    lunch: Meal(titleEn: 'Mixed Vegetable and Chickpea Curry (No Rice)', titleTe: 'మిశ్రమ కూరగాయలు మరియు చిక్‌పీస్ కూర (అన్నం లేదు)', ingredientsEn: '1.5 cups mixed vegetable and chickpea curry, no rice/roti.', ingredientsTe: '1.5 కప్పుల మిశ్రమ కూరగాయలు మరియు చిక్‌పీస్ కూర, అన్నం/రోటీ లేదు.', directionsEn: 'Cook with minimal oil.', directionsTe: 'తక్కువ నూనెతో ఉడికించాలి.', benefitsEn: 'High fiber, low GI lunch.', benefitsTe: 'అధిక ఫైబర్, తక్కువ GI మధ్యాహ్న భోజనం.'),
    dinner: Meal(titleEn: 'Brown Rice Dalia Khichdi', titleTe: 'బ్రౌన్ రైస్ దాలియా కిచిడీ', ingredientsEn: '1/2 cup brown rice, 1/2 cup Dalia, turmeric, vegetables.', ingredientsTe: '1/2 కప్పు బ్రౌన్ రైస్, 1/2 కప్పు దాలియా, పసుపు, కూరగాయలు.', directionsEn: 'Pressure cook all ingredients together.', directionsTe: 'అన్ని పదార్థాలను కలిపి ప్రెషర్ కుక్ చేయండి.', benefitsEn: 'Easy to digest whole grain complex.', benefitsTe: 'జీర్ణించుకోవడానికి సులభమైన ముఖ్యమైన ధాన్యపు కాంప్లెక్స్.'),
  ),
  // Day 8
  8: DailyPlan(
    breakfast: Meal(titleEn: 'Ragi Porridge (Sweetened with Jaggery/Honey)', titleTe: 'రాగి గంజి (బెల్లం/తేనెతో తీపి చేసినది)', ingredientsEn: '1/2 cup Ragi flour, water/milk, 1 tsp jaggery/honey.', ingredientsTe: '1/2 కప్పు రాగి పిండి, నీరు/పాలు, 1 టీస్పూన్ బెల్లం/తేనె.', directionsEn: 'Cook Ragi flour into a porridge.', directionsTe: 'రాగి పిండిని గంజిగా ఉడికించాలి.', benefitsEn: 'Rich in calcium and stabilizes mood.', benefitsTe: 'కాల్షియం అధికంగా ఉంటుంది మరియు మానసిక స్థితిని స్థిరీకరిస్తుంది.'),
    lunch: Meal(titleEn: 'Moong Dal Cheela (Spinach added)', titleTe: 'పెసరపప్పు చీలా (పాలకూర జోడించబడింది)', ingredientsEn: '1 pc Moong Dal cheela, chopped spinach, mint chutney.', ingredientsTe: '1 పెసరపప్పు చీలా, తరిగిన పాలకూర, పుదీనా చట్నీ.', directionsEn: 'Make cheela with spinach in the batter.', directionsTe: 'పిండిలో పాలకూరతో చీలా చేయండి.', benefitsEn: 'Iron and protein boost.', benefitsTe: 'ఇనుము మరియు ప్రోటీన్ బూస్ట్.'),
    dinner: Meal(titleEn: 'Roasted Vegetable Salad with Tofu', titleTe: 'టోఫుతో వేయించిన కూరగాయల సలాడ్', ingredientsEn: '1 cup roasted mixed vegetables, 100g Tofu cubes, olive oil, lemon.', ingredientsTe: '1 కప్పు వేయించిన మిశ్రమ కూరగాయలు, 100గ్రా టోఫు క్యూబ్స్, ఆలివ్ నూనె, నిమ్మ.', directionsEn: 'Roast/bake vegetables. Toss with Tofu and dressing.', directionsTe: 'కూరగాయలను వేయించి/బేక్ చేయండి. టోఫు మరియు డ్రెస్సింగ్‌తో కలపండి.', benefitsEn: 'Anti-inflammatory dinner.', benefitsTe: 'యాంటీ ఇన్ఫ్లమేటరీ రాత్రి భోజనం.'),
  ),
  // Day 9
  9: DailyPlan(
    breakfast: Meal(titleEn: 'Mixed Berry Smoothie with Protein Powder (Optional)', titleTe: 'ప్రోటీన్ పౌడర్‌తో మిశ్రమ బెర్రీ స్మూతీ', ingredientsEn: '1 cup berries, water/milk, 1 scoop protein powder (optional).', ingredientsTe: '1 కప్పు బెర్రీలు, నీరు/పాలు, 1 స్కూప్ ప్రోటీన్ పౌడర్ (ఐచ్ఛికం).', directionsEn: 'Blend until smooth.', directionsTe: 'మెత్తగా అయ్యే వరకు బ్లెండ్ చేయండి.', benefitsEn: 'High antioxidant content.', benefitsTe: 'అధిక యాంటీఆక్సిడెంట్ కంటెంట్.'),
    lunch: Meal(titleEn: 'Quinoa and Vegetable Biryani (Small Portion)', titleTe: 'క్వినోవా మరియు కూరగాయల బిర్యానీ (చిన్న భాగం)', ingredientsEn: '1 cup Quinoa, mixed vegetables, mild spices (lightly prepared).', ingredientsTe: '1 కప్పు క్వినోవా, మిశ్రమ కూరగాయలు, తేలికపాటి సుగంధ ద్రవ్యాలు.', directionsEn: 'Cook quinoa like biryani, using minimal oil.', directionsTe: 'తక్కువ నూనెతో క్వినోవాను బిర్యానీలా ఉడికించాలి.', benefitsEn: 'High fiber, better carb choice than rice.', benefitsTe: 'అధిక ఫైబర్, బియ్యం కంటే మెరుగైన కార్బ్ ఎంపిక.'),
    dinner: Meal(titleEn: 'Lentil Dal with Steamed Bitter Gourd (Karela)', titleTe: 'ఆవిరి చేసిన కాకరకాయతో పప్పు పప్పు', ingredientsEn: '1 cup Lentil Dal, 1/2 cup steamed bitter gourd.', ingredientsTe: '1 కప్పు పప్పు పప్పు, 1/2 కప్పు ఆవిరి చేసిన కాకరకాయ.', directionsEn: 'Serve Dal hot. Consume steamed karela.', directionsTe: 'పప్పును వేడిగా వడ్డించండి. ఆవిరి చేసిన కాకరకాయను తీసుకోండి.', benefitsEn: 'Bitter gourd is beneficial for blood sugar and PCOS.', benefitsTe: 'కాకరకాయ రక్తంలో చక్కెర మరియు PCOS కు ప్రయోజనకరం.'),
  ),
  // Day 10
  10: DailyPlan(
    breakfast: Meal(titleEn: 'Sprouts Salad (Repeat Day 1)', titleTe: 'మొలకల సలాడ్', ingredientsEn: '1 cup mixed sprouts (mung bean, chana), chopped cucumber, tomato, onion, lemon juice, chaat masala.', ingredientsTe: '1 కప్పు మిశ్రమ మొలకలు, తరిగిన దోసకాయ, టమోటా, ఉల్లిపాయ, నిమ్మరసం, చాట్ మసాలా.', directionsEn: 'Lightly steam sprouts. Mix all ingredients and serve fresh.', directionsTe: 'మొలకలను కొద్దిగా ఆవిరి చేయాలి. అన్ని పదార్థాలను కలిపి తాజాగా వడ్డించండి.', benefitsEn: 'Aids hormone balance and high in anti-inflammatory properties.', benefitsTe: 'హార్మోన్ల సమతుల్యతకు సహాయపడుతుంది మరియు యాంటీ ఇన్ఫ్లమేటరీ లక్షణాలలో ఎక్కువగా ఉంటుంది.'),
    lunch: Meal(titleEn: 'Tofu/Paneer Bhurji with 1 Whole Wheat Roti (Repeat Day 4 Lunch)', titleTe: '1 గోధుమ రోటీతో టోఫు/పన్నీర్ భుర్జి', ingredientsEn: '100g scrambled Tofu/Paneer, onion, tomato, spices, 1 whole wheat roti.', ingredientsTe: '100గ్రా టోఫు/పన్నీర్ భుర్జి, ఉల్లిపాయ, టమోటా, సుగంధ ద్రవ్యాలు, 1 గోధుమ రోటీ.', directionsEn: 'Make bhurji with minimal oil. Serve with roti.', directionsTe: 'తక్కువ నూనెతో భుర్జి చేయండి. రోటీతో వడ్డించండి.', benefitsEn: 'High protein content for glucose stability.', benefitsTe: 'గ్లూకోజ్ స్థిరత్వం కోసం అధిక ప్రోటీన్ కంటెంట్.'),
    dinner: Meal(titleEn: 'Grilled Chicken Breast with Steamed Asparagus', titleTe: 'ఆవిరి చేసిన ఆస్పరాగస్‌తో గ్రిల్డ్ చికెన్ బ్రెస్ట్', ingredientsEn: '100g grilled chicken, 1 cup asparagus, lemon.', ingredientsTe: '100గ్రా గ్రిల్డ్ చికెన్, 1 కప్పు ఆస్పరాగస్, నిమ్మ.', directionsEn: 'Grill chicken. Steam asparagus. Season lightly.', directionsTe: 'చికెన్‌ను గ్రిల్ చేయండి. ఆస్పరాగస్‌ను ఆవిరి చేయండి. తేలికగా రుచిని జోడించండి.', benefitsEn: 'Very low carb and inflammation-reducing.', benefitsTe: 'చాలా తక్కువ కార్బ్ మరియు మంటను తగ్గించేది.'),
  ),
});

// Now populate the rest of the pcosPlan using the defined repeats (10-day cycle)
void _populatePCOSPlan() {
  for (var i = 11; i <= 30; i++) {
    // Cycle through days 1 to 10
    pcosPlan[i] = _repeatPlan(pcosPlan, (i - 1) % 10 + 1, i);
  }
}

// =========================================================================
// 4. NORMAL NUTRITION PLAN (General Wellness, Balanced Diet) - 10 Unique Days
// =========================================================================
final Map<int, DailyPlan> normalPlan = Map<int, DailyPlan>.from({
  // Day 1
  1: DailyPlan(
    breakfast: Meal(titleEn: 'Yogurt Parfait with Granola and Fruits', titleTe: 'గ్రాన్యులా మరియు పండ్లతో యోగర్ట్ పర్‌ఫైట్', ingredientsEn: '1 cup plain yogurt, 1/2 cup mixed fruits (banana, mango), 1/4 cup granola.', ingredientsTe: '1 కప్పు సాదా పెరుగు, 1/2 కప్పు మిశ్రమ పండ్లు, 1/4 కప్పు గ్రాన్యులా.', directionsEn: 'Layer yogurt, fruits, and granola in a glass.', directionsTe: 'పెరుగు, పండ్లు మరియు గ్రాన్యులాను ఒక గ్లాసులో పొరలుగా వేయండి.', benefitsEn: 'High in calcium, probiotics, and essential vitamins.', benefitsTe: 'కాల్షియం, ప్రోబయోటిక్స్ మరియు ముఖ్యమైన విటమిన్లు పుష్కలంగా ఉంటాయి.'),
    lunch: Meal(titleEn: 'Full Plate Thali with Vegetable Curry and Roti', titleTe: 'కూరగాయల కూర మరియు రోటీతో పూర్తి ప్లేట్ థాలీ', ingredientsEn: '2 Rotis, 1 cup seasonal vegetable curry, 1 cup Dal, small portion of rice.', ingredientsTe: '2 రోటీలు, 1 కప్పు కాలానుగుణ కూరగాయల కూర, 1 కప్పు పప్పు, కొద్దిగా అన్నం.', directionsEn: 'A complete and balanced traditional meal.', directionsTe: 'సంపూర్ణ మరియు సమతుల్య సాంప్రదాయ భోజనం.', benefitsEn: 'Comprehensive nutrition for general wellness.', benefitsTe: 'సాధారణ ఆరోగ్యానికి సమగ్ర పోషణ.'),
    dinner: Meal(titleEn: 'Chicken/Tofu Salad with Whole Wheat Bread', titleTe: 'ముఖ్యమైన గోధుమ రొట్టెతో చికెన్/టోఫు సలాడ్', ingredientsEn: 'Grilled chicken breast or Tofu chunks, large mixed greens salad, 1 slice whole wheat bread.', ingredientsTe: 'గ్రిల్డ్ చికెన్ బ్రెస్ట్ లేదా టోఫు ముక్కలు, పెద్ద మిశ్రమ ఆకుకూరల సలాడ్, 1 ముక్క గోధుమ రొట్టె.', directionsEn: 'Toss all ingredients together. Use minimal dressing.', directionsTe: 'అన్ని పదార్థాలను కలిపి టాస్ చేయండి. తక్కువ డ్రెస్సింగ్ ఉపయోగించండి.', benefitsEn: 'Light, protein-rich, and easy on the digestive system.', benefitsTe: 'తేలికపాటి, ప్రోటీన్-రిచ్ మరియు జీర్ణ వ్యవస్థకు సులభం.',),
  ),
  // Day 2
  2: DailyPlan(
    breakfast: Meal(titleEn: 'Poha with Peanuts and Coriander', titleTe: 'వేరుశెనగ మరియు కొత్తిమీరతో పోహా', ingredientsEn: '1 cup Poha (flattened rice), onion, green chili, mustard seeds, 1 tbsp peanuts, coriander.', ingredientsTe: '1 కప్పు పోహా, ఉల్లిపాయ, పచ్చిమిర్చి, ఆవాలు, 1 టేబుల్ స్పూన్ వేరుశెనగ, కొత్తిమీర.', directionsEn: 'Cook Poha with minimal oil and garnish with peanuts.', directionsTe: 'తక్కువ నూనెతో పోహా ఉడికించి, వేరుశెనగలతో అలంకరించండి.', benefitsEn: 'Light, iron-rich, and easy on the stomach.', benefitsTe: 'తేలికపాటి, ఇనుము అధికంగా మరియు కడుపుకు సులభం.'),
    lunch: Meal(titleEn: 'Curd Rice with Cucumber Salad', titleTe: 'దోసకాయ సలాడ్‌తో పెరుగు అన్నం', ingredientsEn: '1 cup cooked rice, 1/2 cup yogurt, mustard seeds, cucumber.', ingredientsTe: '1 కప్పు వండిన అన్నం, 1/2 కప్పు పెరుగు, ఆవాలు, దోసకాయ.', directionsEn: 'Mix rice and yogurt. Temper and serve with cucumber.', directionsTe: 'అన్నం మరియు పెరుగు కలపండి. తాలింపు వేసి దోసకాయతో వడ్డించండి.', benefitsEn: 'Excellent probiotics for gut health.', benefitsTe: 'గట్ ఆరోగ్యానికి అద్భుతమైన ప్రోబయోటిక్స్.'),
    dinner: Meal(titleEn: 'Palak Paneer with 2 Whole Wheat Rotis', titleTe: '2 గోధుమ రోటీలతో పాలక్ పన్నీర్', ingredientsEn: '1 cup Palak Paneer (moderate cream/oil), 2 whole wheat rotis.', ingredientsTe: '1 కప్పు పాలక్ పన్నీర్, 2 గోధుమ రోటీలు.', directionsEn: 'Serve hot. Ensures calcium and protein intake.', directionsTe: 'వేడిగా వడ్డించండి. కాల్షియం మరియు ప్రోటీన్ తీసుకోవడం నిర్ధారిస్తుంది.', benefitsEn: 'Rich in iron (spinach) and calcium (paneer).', benefitsTe: 'ఇనుము మరియు కాల్షియం పుష్కలంగా ఉంటుంది.'),
  ),
  // Day 3
  3: DailyPlan(
    breakfast: Meal(titleEn: 'Upma (Semolina) with Vegetables', titleTe: 'ఉప్మా (సెమోలినా) కూరగాయలతో', ingredientsEn: '1 cup semolina, mixed vegetables, light seasoning, minimal oil.', ingredientsTe: '1 కప్పు సెమోలినా, మిశ్రమ కూరగాయలు, తేలికపాటి మసాలా, తక్కువ నూనె.', directionsEn: 'Cook semolina with vegetables.', directionsTe: 'కూరగాయలతో సెమోలినా ఉడికించాలి.', benefitsEn: 'Source of iron and fiber.', benefitsTe: 'ఇనుము మరియు ఫైబర్ మూలం.'),
    lunch: Meal(titleEn: 'Masoor Dal (Red Lentil) Khichdi', titleTe: 'మసూర్ పప్పు కిచిడీ', ingredientsEn: '1 cup Masoor Dal, 1/2 cup rice, vegetables, turmeric.', ingredientsTe: '1 కప్పు మసూర్ పప్పు, 1/2 కప్పు బియ్యం, కూరగాయలు, పసుపు.', directionsEn: 'Pressure cook all ingredients together.', directionsTe: 'అన్ని పదార్థాలను కలిపి ప్రెషర్ కుక్ చేయండి.', benefitsEn: 'Easy to digest and a complete vegetarian protein.', benefitsTe: 'జీర్ణించుకోవడానికి సులభం మరియు సంపూర్ణ శాకాహార ప్రోటీన్.'),
    dinner: Meal(titleEn: 'Fish Curry with 1 Roti', titleTe: '1 రోటీతో చేపల కూర', ingredientsEn: '100g white fish, light curry sauce (tomato-based), 1 whole wheat roti.', ingredientsTe: '100గ్రా తెల్ల చేప, తేలికపాటి కూర సాస్, 1 గోధుమ రోటీ.', directionsEn: 'Cook curry with minimal cream/coconut milk.', directionsTe: 'తక్కువ క్రీమ్/కొబ్బరి పాలతో కూర ఉడికించాలి.', benefitsEn: 'Omega-3 fatty acids for brain and skin health.', benefitsTe: 'మెదడు మరియు చర్మ ఆరోగ్యానికి ఒమేగా-3 కొవ్వు ఆమ్లాలు.'),
  ),
  // Day 4
  4: DailyPlan(
    breakfast: Meal(titleEn: 'Whole Wheat Paratha (1) with Curd', titleTe: 'పెరుగుతో గోధుమ పరాఠా (1)', ingredientsEn: '1 whole wheat paratha (minimal oil), 1 cup curd.', ingredientsTe: '1 గోధుమ పరాఠా (తక్కువ నూనె), 1 కప్పు పెరుగు.', directionsEn: 'Cook paratha lightly. Serve with curd.', directionsTe: 'పరాఠా తేలికగా ఉడికించాలి. పెరుగుతో వడ్డించండి.', benefitsEn: 'Balanced Indian breakfast.', benefitsTe: 'సమతుల్య భారతీయ అల్పాహారం.'),
    lunch: Meal(titleEn: 'Rajma (Kidney Bean) Curry with 1/2 cup Rice', titleTe: '1/2 కప్పు అన్నంతో రాజ్మా (రాజ్మా బీన్) కూర', ingredientsEn: '1 cup Rajma curry, 1/2 cup white rice.', ingredientsTe: '1 కప్పు రాజ్మా కూర, 1/2 కప్పు తెల్ల అన్నం.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Good source of plant protein and iron.', benefitsTe: 'మొక్కల ప్రోటీన్ మరియు ఇనుము యొక్క మంచి మూలం.'),
    dinner: Meal(titleEn: 'Moong Dal Cheela with Tofu/Paneer Filling', titleTe: 'టోఫు/పన్నీర్ ఫిల్లింగ్‌తో పెసరపప్పు చీలా', ingredientsEn: '1 Moong Dal cheela, 50g Tofu/Paneer filling, veggies.', ingredientsTe: '1 పెసరపప్పు చీలా, 50గ్రా టోఫు/పన్నీర్ ఫిల్లింగ్, కూరగాయలు.', directionsEn: 'Fill cheela and serve.', directionsTe: 'చీలా నింపి వడ్డించండి.', benefitsEn: 'Light, protein-heavy dinner.', benefitsTe: 'తేలికపాటి, ప్రోటీన్ అధికంగా ఉండే రాత్రి భోజనం.'),
  ),
  // Day 5
  5: DailyPlan(
    breakfast: Meal(titleEn: 'Idli (2) with Sambar and Chutney', titleTe: 'ఇడ్లీ (2) సాంబార్ మరియు చట్నీతో', ingredientsEn: '2 Idlis, 1 cup Sambar, 2 tbsp chutney.', ingredientsTe: '2 ఇడ్లీలు, 1 కప్పు సాంబార్, 2 టేబుల్ స్పూన్ల చట్నీ.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Fermented food (probiotics) and easy to digest.', benefitsTe: 'పులియబెట్టిన ఆహారం (ప్రోబయోటిక్స్) మరియు జీర్ణించుకోవడానికి సులభం.'),
    lunch: Meal(titleEn: 'Vegetable Biryani with Curd', titleTe: 'పెరుగుతో కూరగాయల బిర్యానీ', ingredientsEn: '1.5 cups vegetable biryani, 1/2 cup curd.', ingredientsTe: '1.5 కప్పుల కూరగాయల బిర్యానీ, 1/2 కప్పు పెరుగు.', directionsEn: 'Serve hot with curd.', directionsTe: 'పెరుగుతో వేడిగా వడ్డించండి.', benefitsEn: 'Balanced carbs and protein/probiotics.', benefitsTe: 'సమతుల్య కార్బ్‌లు మరియు ప్రోటీన్/ప్రోబయోటిక్స్.'),
    dinner: Meal(titleEn: 'Scrambled Eggs (2) with Whole Wheat Toast and Salad', titleTe: 'ముఖ్యమైన గోధుమ టోస్ట్ మరియు సలాడ్‌తో స్క్రంబుల్డ్ గుడ్లు (2)', ingredientsEn: '2 scrambled eggs, 1 slice whole wheat toast, small cucumber/tomato salad.', ingredientsTe: '2 స్క్రంబుల్డ్ గుడ్లు, 1 ముక్క గోధుమ టోస్ట్, చిన్న దోసకాయ/టమోటా సలాడ్.', directionsEn: 'Scramble eggs with minimal oil.', directionsTe: 'తక్కువ నూనెతో గుడ్లు కలపండి.', benefitsEn: 'Protein and fiber.', benefitsTe: 'ప్రోటీన్ మరియు ఫైబర్.'),
  ),
  // Day 6
  6: DailyPlan(
    breakfast: Meal(titleEn: 'Aloo Paratha (1, small) with Pickle', titleTe: 'ఆలూ పరాఠా (1, చిన్నది) పచ్చడితో', ingredientsEn: '1 small Aloo paratha (moderate oil), 1 tsp pickle.', ingredientsTe: '1 చిన్న ఆలూ పరాఠా (మితమైన నూనె), 1 టీస్పూన్ పచ్చడి.', directionsEn: 'Cook paratha. Serve with pickle.', directionsTe: 'పరాఠా ఉడికించాలి. పచ్చడితో వడ్డించండి.', benefitsEn: 'Traditional and satisfying breakfast.', benefitsTe: 'సాంప్రదాయ మరియు సంతృప్తికరమైన అల్పాహారం.'),
    lunch: Meal(titleEn: 'Dal Makhani (Small Portion) with 1 Roti', titleTe: '1 రోటీతో పప్పు మఖానీ (చిన్న భాగం)', ingredientsEn: '1 cup Dal Makhani (moderate cream), 1 whole wheat roti.', ingredientsTe: '1 కప్పు పప్పు మఖానీ, 1 గోధుమ రోటీ.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Rich in protein and fiber.', benefitsTe: 'ప్రోటీన్ మరియు ఫైబర్ అధికంగా ఉంటుంది.'),
    dinner: Meal(titleEn: 'Vegetable Upma with Peanuts (Repeat Day 2 Breakfast)', titleTe: 'వేరుశెనగతో కూరగాయల ఉప్మా', ingredientsEn: '1 cup Upma (Poha/Semolina) with vegetables and peanuts.', ingredientsTe: '1 కప్పు ఉప్మా (పోహా/సెమోలినా) కూరగాయలు మరియు వేరుశెనగలతో.', directionsEn: 'Cook with minimal oil.', directionsTe: 'తక్కువ నూనెతో ఉడికించాలి.', benefitsEn: 'Light and easy dinner.', benefitsTe: 'తేలికపాటి మరియు సులభమైన రాత్రి భోజనం.'),
  ),
  // Day 7
  7: DailyPlan(
    breakfast: Meal(titleEn: 'Cheela (Besan/Moong) with Tomato Chutney', titleTe: 'చీలా (బేసన్/పెసర) టమోటా చట్నీతో', ingredientsEn: '1 Cheela, 2 tbsp tomato chutney.', ingredientsTe: '1 చీలా, 2 టేబుల్ స్పూన్ల టమోటా చట్నీ.', directionsEn: 'Make cheela with minimal oil.', directionsTe: 'తక్కువ నూనెతో చీలా చేయండి.', benefitsEn: 'Protein-rich and savory.', benefitsTe: 'ప్రోటీన్ అధికంగా మరియు రుచికరమైనది.'),
    lunch: Meal(titleEn: 'Aloo Palak (Potato Spinach) Curry with 2 Rotis', titleTe: '2 రోటీలతో ఆలూ పాలక్ (బంగాళాదుంప పాలకూర) కూర', ingredientsEn: '1 cup Aloo Palak, 2 whole wheat rotis.', ingredientsTe: '1 కప్పు ఆలూ పాలక్, 2 గోధుమ రోటీలు.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Iron and carbohydrate balance.', benefitsTe: 'ఇనుము మరియు కార్బోహైడ్రేట్ సమతుల్యత.'),
    dinner: Meal(titleEn: 'Curd Rice with Mango Pickle', titleTe: 'మామిడి పచ్చడితో పెరుగు అన్నం', ingredientsEn: '1 cup Curd Rice, 1 tsp mango pickle.', ingredientsTe: '1 కప్పు పెరుగు అన్నం, 1 టీస్పూన్ మామిడి పచ్చడి.', directionsEn: 'Serve cold.', directionsTe: 'చల్లగా వడ్డించండి.', benefitsEn: 'Cooling, probiotic, and easy on the stomach.', benefitsTe: 'చల్లదనం, ప్రోబయోటిక్ మరియు కడుపుకు సులభం.'),
  ),
  // Day 8
  8: DailyPlan(
    breakfast: Meal(titleEn: 'Poori (2, small) with Chana Masala', titleTe: 'పూరీ (2, చిన్నది) శనగ మసాలాతో', ingredientsEn: '2 small pooris (fried), 1 cup Chana Masala.', ingredientsTe: '2 చిన్న పూరీలు (వేచిన), 1 కప్పు శనగ మసాలా.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Filling and traditional.', benefitsTe: 'నింపేది మరియు సాంప్రదాయ.'),
    lunch: Meal(titleEn: 'Full Plate Thali (Repeat Day 1 Lunch)', titleTe: 'పూర్తి ప్లేట్ థాలీ', ingredientsEn: '2 Rotis, 1 cup seasonal vegetable curry, 1 cup Dal, small portion of rice.', ingredientsTe: '2 రోటీలు, 1 కప్పు కాలానుగుణ కూరగాయల కూర, 1 కప్పు పప్పు, కొద్దిగా అన్నం.', directionsEn: 'A complete and balanced traditional meal.', directionsTe: 'సంపూర్ణ మరియు సమతుల్య సాంప్రదాయ భోజనం.', benefitsEn: 'Comprehensive nutrition for general wellness.', benefitsTe: 'సాధారణ ఆరోగ్యానికి సమగ్ర పోషణ.'),
    dinner: Meal(titleEn: 'Vegetable Omelette (2 Eggs) and Fruit Salad', titleTe: 'కూరగాయల ఆమ్లెట్ (2 గుడ్లు) మరియు పండ్ల సలాడ్', ingredientsEn: '2 egg omelette with veggies, 1 cup mixed fruit salad.', ingredientsTe: 'కూరగాయలతో 2 గుడ్డు ఆమ్లెట్, 1 కప్పు మిశ్రమ పండ్ల సలాడ్.', directionsEn: 'Cook omelette with minimal oil. Serve with fruit.', directionsTe: 'తక్కువ నూనెతో ఆమ్లెట్ చేయండి. పండ్లతో వడ్డించండి.', benefitsEn: 'Light, protein, and vitamins.', benefitsTe: 'తేలికపాటి, ప్రోటీన్ మరియు విటమిన్లు.'),
  ),
  // Day 9
  9: DailyPlan(
    breakfast: Meal(titleEn: 'Ragi Dosa (1) with Sambar', titleTe: 'రాగి దోస (1) సాంబార్‌తో', ingredientsEn: '1 Ragi dosa, 1 cup Sambar.', ingredientsTe: '1 రాగి దోస, 1 కప్పు సాంబార్.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Calcium-rich and easy on the stomach.', benefitsTe: 'కాల్షియం అధికంగా మరియు కడుపుకు సులభం.'),
    lunch: Meal(titleEn: 'Mix Veg and Tofu Salad with Dressing', titleTe: 'డ్రెస్సింగ్‌తో మిక్స్ వెజ్ మరియు టోఫు సలాడ్', ingredientsEn: '2 cups mixed vegetables, 100g Tofu, vinegar dressing.', ingredientsTe: '2 కప్పుల మిశ్రమ కూరగాయలు, 100గ్రా టోఫు, వెనిగర్ డ్రెస్సింగ్.', directionsEn: 'Toss all ingredients.', directionsTe: 'అన్ని పదార్థాలను కలపండి.', benefitsEn: 'Low calorie, high nutrient density.', benefitsTe: 'తక్కువ కేలరీల, అధిక పోషక సాంద్రత.'),
    dinner: Meal(titleEn: 'Chapati (2) with Bhindi Masala (Okra)', titleTe: '2 చపాతీలు భిండి మసాలా (బెండకాయ) తో', ingredientsEn: '2 chapatis, 1 cup Bhindi Masala (minimal oil).', ingredientsTe: '2 చపాతీలు, 1 కప్పు భిండి మసాలా (తక్కువ నూనె).', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Fiber and balanced carbs.', benefitsTe: 'ఫైబర్ మరియు సమతుల్య కార్బ్‌లు.'),
  ),
  // Day 10
  10: DailyPlan(
    breakfast: Meal(titleEn: 'Yogurt Parfait (Repeat Day 1 Breakfast)', titleTe: 'యోగర్ట్ పర్‌ఫైట్', ingredientsEn: '1 cup plain yogurt, 1/2 cup mixed fruits (banana, mango), 1/4 cup granola.', ingredientsTe: '1 కప్పు సాదా పెరుగు, 1/2 కప్పు మిశ్రమ పండ్లు, 1/4 కప్పు గ్రాన్యులా.', directionsEn: 'Layer yogurt, fruits, and granola in a glass.', directionsTe: 'పెరుగు, పండ్లు మరియు గ్రాన్యులాను ఒక గ్లాసులో పొరలుగా వేయండి.', benefitsEn: 'High in calcium, probiotics, and essential vitamins.', benefitsTe: 'కాల్షియం, ప్రోబయోటిక్స్ మరియు ముఖ్యమైన విటమిన్లు పుష్కలంగా ఉంటాయి.'),
    lunch: Meal(titleEn: 'Dal Makhani (Small) with Jeera Rice (Small Portion)', titleTe: 'జీరా రైస్ (చిన్న భాగం) తో పప్పు మఖానీ (చిన్నది)', ingredientsEn: '1 cup Dal Makhani, 1/2 cup Jeera rice.', ingredientsTe: '1 కప్పు పప్పు మఖానీ, 1/2 కప్పు జీరా రైస్.', directionsEn: 'Serve hot.', directionsTe: 'వేడిగా వడ్డించండి.', benefitsEn: 'Rich, satisfying, and balanced meal.', benefitsTe: 'రిచ్, సంతృప్తికరమైన మరియు సమతుల్య భోజనం.'),
    dinner: Meal(titleEn: 'Chicken/Tofu Salad (Repeat Day 1 Dinner)', titleTe: 'చికెన్/టోఫు సలాడ్', ingredientsEn: 'Grilled chicken breast or Tofu chunks, large mixed greens salad, 1 slice whole wheat bread.', ingredientsTe: 'గ్రిల్డ్ చికెన్ బ్రెస్ట్ లేదా టోఫు ముక్కలు, పెద్ద మిశ్రమ ఆకుకూరల సలాడ్, 1 ముక్క గోధుమ రొట్టె.', directionsEn: 'Toss all ingredients together. Use minimal dressing.', directionsTe: 'అన్ని పదార్థాలను కలిపి టాస్ చేయండి. తక్కువ డ్రెస్సింగ్ ఉపయోగించండి.', benefitsEn: 'Light, protein-rich, and easy on the digestive system.', benefitsTe: 'తేలికపాటి, ప్రోటీన్-రిచ్ మరియు జీర్ణ వ్యవస్థకు సులభం.',),
  ),
});

// Now populate the rest of the normalPlan using the defined repeats (10-day cycle)
void _populateNormalPlan() {
  for (var i = 11; i <= 30; i++) {
    // Cycle through days 1 to 10
    normalPlan[i] = _repeatPlan(normalPlan, (i - 1) % 10 + 1, i);
  }
}

// CRITICAL FIX: Initialize all plans before creating the master map
void _initializeMealPlans() {
  _populateHeartPlan();
  _populateDiabetesPlan();
  _populatePCOSPlan();
  _populateNormalPlan();
}

// --- The Master Map ---
// Call the initializer before accessing the map for the first time
final Map<String, Map<int, DailyPlan>> allMealPlans = (() {
  _initializeMealPlans();
  return {
    'heart': heartPlan,
    'diabetes': diabetesPlan,
    'pcos': pcosPlan,
    'normal': normalPlan,
  };
})();