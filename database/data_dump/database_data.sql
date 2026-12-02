--
-- PostgreSQL database dump
--

\restrict WZ7JAIgNYZNfHVcKO78a1cA2Zxe7tICFQ8CDS0eIffwTgv45RjBRqNcmjAo8UzA

-- Dumped from database version 18.7 (Homebrew)
-- Dumped by pg_dump version 18.7 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: dietary_restrictions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dietary_restrictions (dietary_id, name, description) FROM stdin;
1	Contains Gluten	ingredients may contain gluten.
2	Contains Dairy	ingredients may contain dairy.
3	Contains Egg	ingredients may contain egg.
4	Contains Soy	ingredients may contain soy.
5	Contains Peanut	ingredients may contain peanuts.
6	Contains Tree Nut	ingredients may contain tree nuts.
7	Contains Fish	ingredients may contain fish.
8	Contains Shellfish	ingredients may contain shellfish.
9	Contains Sesame	ingredients may contain sesame.
\.


--
-- Data for Name: ingredient; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ingredient (ingredient_id, name, description, price, calories) FROM stdin;
1	chicken	Meat or poultry	1.75	220
2	salt	Pantry ingredient	0.05	0
3	acorn squash	Produce	0.40	45
4	sage	Produce	0.40	45
5	rosemary	Produce	0.40	45
6	butter	Dairy	0.85	717
7	allspice	Pantry ingredient	1.00	280
8	red pepper flakes	Pantry ingredient	1.00	280
9	black pepper	Pantry ingredient	1.00	280
10	white bread	Grain or bread	0.35	300
11	apples	Produce	0.40	45
12	olive oil	Pantry ingredient	0.65	884
13	red onion	Produce	0.40	45
14	apple cider vinegar	Pantry ingredient	0.40	45
15	white miso	Pantry ingredient	0.60	200
16	all-purpose flour	Grain or bread	0.35	300
17	dry white wine	Pantry ingredient	0.60	200
18	chicken broth	Pantry ingredient	1.75	220
19	pepper	Pantry ingredient	1.00	280
20	egg whites	Eggs	0.60	200
21	potatoes	Produce	0.40	45
22	thyme	Produce	0.40	45
23	parsley	Produce	0.40	45
24	evaporated milk	Dairy	0.65	160
25	milk	Dairy	0.65	160
26	garlic powder	Pantry ingredient	0.40	45
27	onion powder	Pantry ingredient	0.40	45
28	smoked paprika	Pantry ingredient	1.00	280
29	cheddar	Dairy	0.60	200
30	full-fat cream cheese	Dairy	1.45	350
31	elbow macaroni	Grain or bread	0.35	300
32	round Italian loaf	Grain or bread	0.60	200
33	sweet Italian sausage	Meat or poultry	1.75	220
34	onions	Produce	0.40	45
35	celery	Produce	0.40	45
36	garlic cloves	Produce	1.00	280
37	eggs	Eggs	0.60	200
38	heavy cream	Dairy	0.65	160
39	turkey giblet stock	Meat or poultry	1.75	220
40	Parmigiano-Reggiano	Dairy	0.60	200
41	dark brown sugar	Pantry ingredient	0.35	380
42	hot water	Pantry ingredient	0.10	10
43	bourbon	Pantry ingredient	0.60	200
44	lemon juice	Produce	0.40	45
45	apple butter	Pantry ingredient	0.85	717
47	chamomile tea bags	Pantry ingredient	1.75	220
48	reposado tequila	Pantry ingredient	0.60	200
49	agave nectar	Pantry ingredient	0.60	200
50	Grand Marnier	Pantry ingredient	0.60	200
51	Amaro Averna	Pantry ingredient	0.60	200
52	salted butter	Dairy	0.85	717
53	hot apple cider	Produce	0.40	45
54	pink peppercorns	Pantry ingredient	1.00	280
56	granulated sugar	Pantry ingredient	0.35	380
57	turmeric	Pantry ingredient	1.00	280
58	Amontillado sherry	Pantry ingredient	0.60	200
59	turmeric syrup	Pantry ingredient	0.35	380
60	dehydrated lemon wheel	Produce	0.40	45
61	assorted dals	Pantry ingredient	0.60	200
62	white jasmine rice	Grain or bread	0.35	300
63	pearl barley	Grain or bread	0.35	300
64	bone-in lamb stew meat	Meat or poultry	1.75	220
65	ginger	Produce	0.40	45
66	shallots	Produce	0.60	200
67	ghee	Dairy	0.85	717
68	garam masala	Pantry ingredient	0.60	200
69	cayenne pepper	Pantry ingredient	1.00	280
70	green Thai chiles	Produce	0.60	200
71	cilantro	Produce	0.60	200
72	white onion	Produce	0.40	45
73	limes	Produce	0.40	45
75	basic lentil soup	Pantry ingredient	0.60	200
76	onion	Produce	0.40	45
77	cumin	Pantry ingredient	1.00	280
78	Aleppo pepper	Pantry ingredient	1.00	280
79	tomato paste	Pantry ingredient	0.40	45
80	cumin seeds	Pantry ingredient	1.00	280
81	salt and black pepper	Pantry ingredient	0.05	0
83	chipotle in adobo sauce	Pantry ingredient	0.60	200
84	garlic clove	Produce	1.00	280
85	cornstarch	Pantry ingredient	0.60	200
86	sharp cheddar	Dairy	0.60	200
87	cream cheese	Dairy	1.45	350
88	mayonnaise	Pantry ingredient	0.60	200
89	diced pimento peppers	Pantry ingredient	1.00	280
90	chipotle pepper purée	Pantry ingredient	1.00	280
91	fully cooked spiral ham	Meat or poultry	0.60	200
92	parsnips	Produce	0.60	200
93	carrots	Produce	0.40	45
94	maple syrup	Pantry ingredient	0.35	380
95	unsweetened apple juice	Produce	0.40	45
96	smooth Dijon mustard	Pantry ingredient	0.60	200
97	grainy Dijon mustard	Pantry ingredient	0.60	200
98	bacon	Meat or poultry	1.75	220
99	carrot	Produce	0.40	45
100	cinnamon	Pantry ingredient	1.00	280
101	boiling potatoes	Produce	0.65	884
102	Granny Smith apples	Produce	0.40	45
103	butternut squash	Produce	0.85	717
104	reduced-sodium chicken stock	Pantry ingredient	1.75	220
105	water	Pantry ingredient	0.10	10
106	sour cream	Dairy	0.65	160
107	anchovies	Seafood	2.25	150
108	Dijon mustard	Pantry ingredient	0.60	200
109	lemons	Produce	0.40	45
110	parmesan	Dairy	0.60	200
111	country-style bread	Grain or bread	0.35	300
112	romaine hearts	Produce	0.60	200
115	boneless, skinless chicken thighs	Meat or poultry	0.60	200
116	leeks	Produce	0.60	200
118	long-grain white rice	Grain or bread	0.35	300
119	low-sodium chicken broth	Pantry ingredient	1.75	220
120	oil-packed anchovy fillet	Seafood	0.65	884
121	capers	Pantry ingredient	0.60	200
122	tender herb leaves	Produce	0.60	200
123	instant corn masa flour	Grain or bread	0.35	300
124	lard	Pantry ingredient	0.60	200
126	dried guajillo or New Mexico chiles	Pantry ingredient	0.60	200
127	morita chiles	Pantry ingredient	0.60	200
128	coriander	Pantry ingredient	1.00	280
129	shrimp	Seafood	2.25	150
130	agave syrup	Pantry ingredient	0.35	380
131	avocado	Produce	0.60	200
132	cilantro leaves with tender stems	Produce	0.60	200
133	lime wedges	Produce	0.40	45
134	vegetable oil	Pantry ingredient	0.65	884
135	corn tortillas	Grain or bread	0.60	200
136	chorizo	Meat or poultry	0.60	200
137	black beans	Pantry ingredient	0.60	200
138	queso fresco	Dairy	0.60	200
140	virgin coconut oil	Pantry ingredient	0.65	884
141	plátanos manzanos	Produce	0.60	200
142	unsweetened coconut milk yogurt	Dairy	0.65	160
143	mangoes	Produce	0.40	45
144	toasted nuts	Nuts or seeds	0.60	200
145	seeds	Pantry ingredient	0.60	200
146	unsweetened shredded coconut	Pantry ingredient	0.60	200
147	bone-in, skin-on chicken thighs and drumsticks	Meat or poultry	0.60	200
149	nutmeg	Pantry ingredient	0.60	200
150	sage leaves	Produce	0.40	45
151	lemon	Produce	0.40	45
152	orange zest	Produce	0.40	45
153	lime juice	Produce	0.40	45
154	champagne vinegar	Pantry ingredient	1.75	220
155	sugar	Pantry ingredient	0.35	380
156	additional kosher salt	Pantry ingredient	0.05	0
157	Thai chile	Produce	0.60	200
158	beets	Produce	0.40	45
159	white wine vinegar	Pantry ingredient	0.60	200
160	cashews	Nuts or seeds	1.50	580
161	sunchokes	Produce	0.40	45
162	orange	Produce	0.40	45
163	pickled orange-ginger puree	Produce	0.40	45
164	tarragon	Produce	0.60	200
165	dill fronds	Produce	0.60	200
166	sunchoke chips	Produce	0.40	45
167	pepitas	Nuts or seeds	0.35	300
168	kale	Produce	0.40	45
170	chickpeas	Pantry ingredient	0.60	200
173	pumpkin	Produce	0.60	200
175	honey	Pantry ingredient	0.35	380
176	red chiles	Produce	0.60	200
179	almonds	Nuts or seeds	1.50	580
180	cooked quinoa	Grain or bread	0.35	300
181	mint leaves	Produce	0.60	200
182	wild rocket (arugula)	Produce	0.60	200
183	tahini	Nuts or seeds	1.50	580
184	sea salt flakes	Pantry ingredient	0.05	0
185	paneer	Dairy	0.60	200
186	confectioners’ sugar	Pantry ingredient	0.35	380
187	cardamom	Pantry ingredient	0.60	200
188	semolina	Grain or bread	0.35	300
189	golden raisins	Pantry ingredient	0.60	200
190	whipped cream or sliced almonds	Dairy or nuts	0.65	160
193	diced tomatoes	Produce	0.40	45
194	spinach	Produce	0.40	45
195	ground turkey	Meat or poultry	1.75	220
196	R-Rated onions	Produce	0.40	45
197	red wine vinegar	Pantry ingredient	0.60	200
200	soy sauce or tamari	Pantry ingredient	0.60	200
201	kabocha squash	Produce	0.40	45
202	low-sodium vegetable broth	Pantry ingredient	0.10	10
203	broccolini	Produce	0.40	45
204	wavy ramen noodles	Grain or bread	0.35	300
206	coconut oil	Pantry ingredient	0.65	884
207	calabaza pumpkin	Produce	0.60	200
208	ají dulce pepper	Produce	1.00	280
209	coconut milk	Pantry ingredient	0.65	160
210	Italian eggplants	Produce	0.60	200
211	canola oil	Pantry ingredient	0.65	884
212	tomato	Produce	0.40	45
215	roti	Grain or bread	0.35	300
217	green seasoning	Pantry ingredient	0.60	200
218	Scotch bonnet pepper	Produce	1.00	280
219	Trinidad curry powder	Pantry ingredient	0.60	200
220	chicken stock	Pantry ingredient	1.75	220
221	Greek-style yogurt	Dairy	1.50	580
\.


--
-- Data for Name: ingredient_dietary_restrictions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ingredient_dietary_restrictions (ingredient_id, dietary_id) FROM stdin;
6	2
10	1
15	4
16	1
20	3
24	2
25	2
29	2
30	2
31	1
32	1
37	3
38	2
40	2
52	2
63	1
67	2
86	2
87	2
88	3
106	2
107	7
110	2
111	1
120	7
129	8
138	2
142	2
160	6
179	6
183	9
188	1
190	2
190	6
200	4
204	1
221	2
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (user_id, name, email, username, password_hash, created_at) FROM stdin;
1	Alice	alice@example.test	alice	1234	2026-12-01 22:30:50.344575-08
2	Mateo	mateo@example.test	mateo	1234	2026-12-01 22:30:50.344575-08
3	Priya	priya@example.test	priya	1234	2026-12-01 22:30:50.344575-08
4	Daniel	daniel@example.test	daniel	1234	2026-12-01 22:30:50.344575-08
5	Sofia	sofia@example.test	sofia	1234	2026-12-01 22:30:50.344575-08
6	Jordan	jordan@example.test	jordan	1234	2026-12-01 22:30:50.344575-08
7	Amina	amina@example.test	amina	1234	2026-12-01 22:30:50.344575-08
8	Ethan	ethan@example.test	ethan	1234	2026-12-01 22:30:50.344575-08
9	Olivia	olivia@example.test	olivia	1234	2026-12-01 22:30:50.344575-08
10	Noah	noah@example.test	noah	1234	2026-12-01 22:30:50.344575-08
\.


--
-- Data for Name: pantry; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pantry (pantry_id, user_id) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
\.


--
-- Data for Name: pantry_entry; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pantry_entry (pantry_id, ingredient_id, quantity, units) FROM stdin;
1	1	2.00	lb
1	2	1.00	container
1	3	2.00	each
1	4	1.00	bunch
1	5	1.00	bunch
2	6	1.00	lb
2	7	1.00	jar
2	8	1.00	jar
2	9	1.00	container
2	10	1.00	loaf
3	11	4.00	each
3	12	1.00	bottle
3	13	2.00	each
3	14	1.00	bottle
3	15	1.00	tub
4	16	1.00	bag
4	17	1.00	bottle
4	18	2.00	carton
4	19	1.00	container
4	21	5.00	each
5	22	1.00	bunch
5	23	1.00	bunch
5	24	1.00	can
5	25	1.00	carton
5	26	1.00	jar
6	27	1.00	jar
6	28	1.00	jar
6	29	1.00	block
6	30	1.00	package
6	31	1.00	box
7	32	1.00	loaf
7	33	1.00	lb
7	34	3.00	each
7	35	1.00	bunch
7	36	1.00	bulb
8	37	12.00	each
8	38	1.00	pint
8	39	1.00	carton
8	40	1.00	wedge
8	41	1.00	bag
9	42	1.00	bottle
9	43	1.00	bottle
9	44	4.00	each
9	45	1.00	jar
9	47	1.00	box
10	48	1.00	bottle
10	49	1.00	bottle
10	50	1.00	bottle
10	1	1.00	lb
10	2	1.00	container
\.


--
-- Data for Name: recipe; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.recipe (recipe_id, name, description, procedure_steps, total_time, servings, cuisine, difficulty) FROM stdin;
1	Miso-Butter Roast Chicken With Acorn Squash Panzanella	A japanese recipe featuring Miso-Butter Roast Chicken With Acorn Squash Panzanella.	Pat chicken dry with paper towels, season all over with 2 tsp. salt, and tie legs together with kitchen twine. Let sit at room temperature 1 hour.\nMeanwhile, halve squash and scoop out seeds. Run a vegetable peeler along ridges of squash halves to remove skin. Cut each half into ½"-thick wedges; arrange on a rimmed baking sheet.\nCombine sage, rosemary, and 6 Tbsp. melted butter in a large bowl; pour half of mixture over squash on baking sheet. Sprinkle squash with allspice, red pepper flakes, and ½ tsp. salt and season with black pepper; toss to coat.\nAdd bread, apples, oil, and ¼ tsp. salt to remaining herb butter in bowl; season with black pepper and toss to combine. Set aside.\nPlace onion and vinegar in a small bowl; season with salt and toss to coat. Let sit, tossing occasionally, until ready to serve.\nPlace a rack in middle and lower third of oven; preheat to 425°F. Mix miso and 3 Tbsp. room-temperature butter in a small bowl until smooth. Pat chicken dry with paper towels, then rub or brush all over with miso butter. Place chicken in a large cast-iron skillet and roast on middle rack until an instant-read thermometer inserted into the thickest part of breast registers 155°F, 50–60 minutes. (Temperature will climb to 165°F while chicken rests.) Let chicken rest in skillet at least 5 minutes, then transfer to a plate; reserve skillet.\nMeanwhile, roast squash on lower rack until mostly tender, about 25 minutes. Remove from oven and scatter reserved bread mixture over, spreading into as even a layer as you can manage. Return to oven and roast until bread is golden brown and crisp and apples are tender, about 15 minutes. Remove from oven, drain pickled onions, and toss to combine. Transfer to a serving dish.\nUsing your fingers, mash flour and butter in a small bowl to combine.\nSet reserved skillet with chicken drippings over medium heat. You should have about ¼ cup, but a little over or under is all good. (If you have significantly more, drain off and set excess aside.) Add wine and cook, stirring often and scraping up any browned bits with a wooden spoon, until bits are loosened and wine is reduced by about half (you should be able to smell the wine), about 2 minutes. Add butter mixture; cook, stirring often, until a smooth paste forms, about 2 minutes. Add broth and any reserved drippings and cook, stirring constantly, until combined and thickened, 6–8 minutes. Remove from heat and stir in miso. Taste and season with salt and black pepper.\nServe chicken with gravy and squash panzanella alongside.	01:50:00	4	Japanese	Hard
2	Crispy Salt and Pepper Potatoes	A american recipe featuring Crispy Salt and Pepper Potatoes.	Preheat oven to 400°F and line a rimmed baking sheet with parchment. In a large bowl, whisk the egg whites until foamy (there shouldn’t be any liquid whites in the bowl). Add the potatoes and toss until they’re well coated with the egg whites, then transfer to a strainer or colander and let the excess whites drain. Season the potatoes with the salt, pepper, and herbs. Scatter the potatoes on the baking sheet (make sure they’re not touching) and roast until the potatoes are very crispy and tender when poked with a knife, 15 to 20 minutes (depending on the size of the potatoes).\nTransfer to a bowl and serve.	00:40:00	4	American	Easy
3	Thanksgiving Mac and Cheese	A american recipe featuring Thanksgiving Mac and Cheese.	Place a rack in middle of oven; preheat to 400°. Bring evaporated milk and whole milk to a bare simmer in a large saucepan over medium heat. Whisk in garlic powder, onion powder, paprika, pepper, and 1 tsp. salt. Working in batches, whisk in three fourths of the cheddar, then all of the cream cheese.\nMeanwhile, bring a large pot of generously salted water to a boil (it should have a little less salt than seawater). Cook macaroni, stirring occasionally, until very al dente, about 4 minutes. Drain in a colander.\nAdd macaroni to cheese sauce in pan and mix until well coated. Evenly spread out half of macaroni mixture in a 13x9" baking dish. Sprinkle half of remaining cheddar evenly over. Layer remaining macaroni mixture on top and sprinkle with remaining cheddar. Bake until all of the cheese is melted, about 10 minutes. Let cool slightly before serving.	00:55:00	4	American	Medium
4	Italian Sausage and Bread Stuffing	A italian recipe featuring Italian Sausage and Bread Stuffing.	Preheat oven to 350°F with rack in middle. Generously butter baking dish.\nPut bread in 2 shallow baking pans and bake, switching position of pans halfway through baking, until just dried out, about 10 minutes.\nHeat 1 tablespoon oil in a 12-inch heavy skillet over medium-high heat until it shimmers, then cook half of sausage, stirring and breaking it into small pieces, until golden brown, about 6 minutes. Transfer with a slotted spoon to a large bowl. Brown remaining sausage in remaining tablespoon oil, transferring to bowl.\nPour off fat from skillet and wipe clean. Heat butter over medium heat until foam subsides, then cook onions, celery, garlic, and ½ teaspoon each of salt and pepper, stirring occasionally, until golden, 12 to 15 minutes. Add vegetables and bread to sausage.\nWhisk together eggs, ½ cup cream, turkey stock, cheese, and parsley, then stir into stuffing and cool completely, about 30 minutes. Reserve 5 cups stuffing to stuff turkey and spoon remainder into baking dish, then drizzle with remaining ¼ cup cream. Cover stuffing and chill.\nAbout 1 hour before stuffed turkey is finished roasting, bring dish of stuffing to room temperature. When turkey is done, increase oven temperature to 425°F and bake stuffing, covered tightly with foil, until hot throughout, about 20 minutes. Remove foil and bake until top is golden and crisp, about 15 minutes more.\nCooks' Note: Bread can be toasted 3 days ahead and kept (once cool) in a sealed bag at room temperature. Stuffing can be prepared (but not baked) 4 hours before roasting turkey. If baking stuffing at the same time as potatoes, put stuffing in upper third of oven and potatoes in bottom third (allow extra time).	03:00:00	8	Italian	Hard
5	Newton's Law	A american recipe featuring Newton's Law.	Stir together brown sugar and hot water in a cocktail shaker to dissolve. Let cool, then add bourbon, lemon juice, and apple butter and fill with ice. Shake until well chilled, about 15 seconds. Strain into an ice-filled rocks glass. Garnish with orange twist and cinnamon.	00:10:00	2	American	Easy
6	Warm Comfort	A american recipe featuring Warm Comfort.	Place 2 chamomile tea bags in a heatsafe vessel, such as a large liquid measuring cup. Pour in 1 ½ cups boiling water, and let steep 5 minutes, then remove tea bags.\nAdd 1 ½ oz. reposado tequila, ¾ oz. fresh lemon juice, and 1 Tbsp. agave nectar and stir until incorporated. Pour into a 16-ounce insulated mug (or two smaller 8-ounce mugs) and drink hot.	00:10:00	2	American	Easy
7	Apples and Oranges	A american recipe featuring Apples and Oranges.	Add 3 oz. Grand Marnier, 1 oz. Amaro Averna, and a small pat of salted butter to a 16-ounce travel mug or large heatproof measuring cup. Add 1 cup hot apple cider and stir until butter melts.\nAdd 1½ tsp. fresh lemon juice and taste for sweetness, adding additional if needed. If serving in travel mug, garnish with ground pink peppercorns and seal. If serving in mugs, divide drink between two warmed mugs and garnish each with a pink peppercorn-dusted lemon wheel.	00:10:00	2	American	Hard
8	Turmeric Hot Toddy	A american recipe featuring Turmeric Hot Toddy.	For the turmeric syrup, combine ½ cup hot water and ¼ cup sugar in a liquid measuring cup or mason jar. Add ¾ tsp. ground turmeric and stir—or seal and shake—until sugar is completely dissolved. (This makes enough syrup for 4 drinks. Syrup can be used immediately or refrigerated, covered, up to 10 days. Shake or stir before using to reincorporate turmeric.)\nFor the toddy, combine 1 ½ oz. Amontillado sherry, 1 oz. bourbon (or other spirit of choice), 1 oz. Turmeric Syrup, and ½ oz. fresh lemon juice in a sturdy pint glass or 16-ounce thermos. Top with 8 oz. hot water and stir gently. Garnish with dehydrated lemon wheel if desired.	00:10:00	2	American	Easy
9	Instant Pot Lamb Haleem	A indian recipe featuring Instant Pot Lamb Haleem.	Combine dals, rice, and barley in a medium bowl. Pour in water to cover and swish dals and grains around with your fingers. Drain and repeat process until water runs clear enough to see your hands through. Pour in water to cover and let dals and grains soak at room temperature at least 2 hours, or cover and chill up to 12 hours.\nPlace lamb on a plate, pat dry with paper towels, and season all over with 2 tsp. salt; set aside. Peel ginger by scraping off skin with a spoon. Finely grate half of ginger; set aside. Thinly slice remaining ginger. Stack slices and cut crosswise into matchsticks; set aside.\nIf using an electric pressure cooker, combine shallots and ghee in pot and set to sauté function or high. Cook, stirring often and adjusting heat as needed if your cooker has that option, until shallots are just beginning to brown, about 8 minutes (or about 6 minutes if cooking in oil). Reduce to normal function or medium if possible, or, if your cooker doesn’t have a lower setting, turn off for a minute if mixture is getting too hot. Add reserved ginger matchsticks and cook, stirring often, until shallots are brown and crisp and ginger is frizzled, 4–10 minutes, depending on your cooker. Using a slotted spoon, transfer shallots and ginger to a plate, spreading out into a single layer. Season lightly with salt; let cool.\nAdd garlic, garam masala, cayenne, turmeric, and reserved grated ginger, and cook, stirring constantly, until fragrant, about 30 seconds. Add lamb and stir to coat in spices. Cook, stirring often with a wooden spoon and repeatedly adding splashes of water as spices begin to stick to bottom of pot and scraping up browned bits, until flavors come together, about 15 minutes.(Bhuna, the process of repeated sticking and scraping, is a Southeast Asian cooking technique that brings out the flavor of the spices and ensures they don’t taste raw and grainy.)\nDrain dal mixture and add to pot along with 1 tsp. salt and 5 cups water. Secure lid and bring to full pressure according to manufacturer’s directions. Cook 1½ hours. Let sit 20 minutes, then manually release pressure and open up.\nTaste haleem and add more salt and cayenne if needed. Add chiles if using. (These are for flavor, not heat; feel free to leave them out.) Simmer on normal function or medium, stirring often, 5 minutes. Stir in ½ cup cilantro.\nServe haleem with white onion, lime wedges, reserved crispy shallots and ginger, and more chopped cilantro.\nIf using a medium Dutch oven or stovetop pressure cooker, cook shallots and ghee over high heat, stirring often, until shallots are just beginning to brown, about 8 minutes (or about 6 minutes if cooking in oil). Add reserved ginger matchsticks and cook, stirring often, until shallots are brown and crisp and ginger is frizzled, 5–8 minutes. Using a slotted spoon, transfer shallots and ginger to a plate, spreading out in a single layer. Season lightly with salt; let cool.\nReduce heat to medium, add garlic, garam masala, cayenne, turmeric, and reserved grated ginger, and cook, stirring constantly, until fragrant, about 30 seconds. Add lamb and stir to coat in spices. Cook, stirring often with a wooden spoon and repeatedly adding splashes of water as spices begin to stick to bottom of pot and scraping up browned bits, until flavors come together, about 15 minutes. (Bhuna, the process of repeated sticking and scraping, is a Southeast Asian cooking technique that brings out the flavor of the spices and ensures they don’t taste raw and grainy.)\nDrain dal mixture and add to pot along with 1 tsp. salt and 6½ cups water (if using a Dutch oven) or 5 cups water (for pressure cooker). Increase heat to high and bring to a boil, then reduce heat to the low, cover pot, and cook, stirring and scraping bottom of pot every 15–20 minutes, until meat is falling off the bone and dals and grains have nearly melted into the stew, 4½–5 hours. (If using a stovetop cooker, increase heat to high and bring to a boil. Secure lid and bring to full pressure according to manufacturer’s directions. Cook 1½ hours. Let sit 20 minutes, then manually release pressure and open up.)\nTaste haleem and add more salt and cayenne if needed. Add chiles if using. (These are for flavor, not heat; feel free to leave them out.) Simmer over medium heat, stirring often, 5 minutes. Stir in ½ cup cilantro.\nServe haleem with white onion, lime wedges, reserved crispy shallots and ginger, and more chopped cilantro.\nDo ahead: Haleem can be made 1 day ahead. Let cool; cover and chill. Reheat over medium until warmed through.	03:00:00	4	Indian	Hard
10	Spiced Lentil and Caramelized Onion Baked Eggs	A american recipe featuring Spiced Lentil and Caramelized Onion Baked Eggs.	Place an oven rack in the center of the oven, then preheat to 350°F.\nIn a medium, oven-safe pan, heat 1 Tbsp. olive oil over medium heat. Add 1 large, thinly sliced onion and ½ tsp. Kosher salt. Cook, stirring often, until golden brown, about 25 minutes.\nAdd ½ tsp. turmeric, 1 tsp. cumin, ¼ tsp. Aleppo pepper (or ⅛ tsp. crushed red pepper flakes), and 2 Tbsp. tomato paste. Cook and stir constantly until the onions are coated and the tomato paste has darkened slightly, about 2 minutes. Add ⅓ cup water; stir and scrape up all the browned bits on the bottom of the pan for 1 to 2 minutes, or until the liquid looks thickened and saucy. Add one 14-oz. can of lentil soup; cook, stirring to combine, 1 to 2 minutes. Turn off the heat and season with salt, pepper, and more Aleppo pepper or red pepper flakes to taste.\nUsing a spoon, create 3 wells in the lentil mixture. Carefully crack 1 egg into each well. Transfer the pan to the oven and bake until the whites of the eggs are just set, 11 to 13 minutes.\nWhile the eggs bake, in a small pot or butter warmer, heat 2 Tbsp. unsalted butter, ghee, or olive oil over medium heat. Add ½ tsp. cumin seeds; swirl the pan until the seeds start to sizzle and brown, 30 seconds to 1 minute. Remove from the heat.\nDrizzle the finished eggs with the butter mixture, season with salt and pepper, and garnish with parsley before serving.	01:20:00	8	American	Medium
11	Hot Pimento Cheese Dip	A american recipe featuring Hot Pimento Cheese Dip.	Put the chipotle peppers and adobo sauce in a small food processor or blender and blend until the mixture turns into a smooth purée. Set aside. The chipotle purée can be made in advance, stored in an airtight container, and refrigerated for up to 2 months.\nOn a cutting board, sprinkle the garlic with a large pinch of salt and gather it into a small mound. Holding the blunt side of the knife with both hands, press and scrape the knife’s sharp end, holding it at a slight angle, across the garlic mound to flatten it. Repeat, dragging it across the garlic, until you have a smooth paste. Set aside.\nIn a small bowl, mix the cornstarch and 1½ tsp. of the evaporated milk into a slurry. Pour the rest of the evaporated milk into a medium saucepan and stir in the slurry. Bring to a boil over medium-high heat, whisking constantly. Turn the heat to low and add the Cheddar gradually by the handful, stirring until the Cheddar is melted and the mixture is smooth. Add the cream cheese and whisk until it melts. Stir in the mayonnaise, pimento peppers, 1½ tsp. of the chipotle purée, and the garlic paste. Season with salt. Transfer to a serving bowl or keep it warm in a slow cooker and serve immediately.\nTo reheat the sauce, microwave it, stirring every 30 seconds, until fully melted.	01:00:00	4	American	Medium
12	Spiral Ham in the Slow Cooker	A american recipe featuring Spiral Ham in the Slow Cooker.	Pour 3 cups of water into a 7-quart slow cooker. Add the ham, cut-side up, as well as the parsnips and carrots. Pour the maple syrup and apple juice over the ham, and sprinkle the brown sugar over the top. Cook on high, uncovered, for 30 to 45 minutes, then cover the slow cooker and cook on low until the ham is tender, 3 to 4 hours. Hams vary in size and tenderness, so be patient. When it’s tender, the meat should come off the bone with very little resistance. Taste a small piece for tenderness.\nTransfer the ham and vegetables to a deep serving platter (reserve the liquid in the pot). Use a pair of kitchen shears or scissors to cut the slices of ham off the bone and let them fall onto the platter. Stir both kinds of mustard and the vinegar into the cooking liquid left in the slow cooker and taste for seasoning—the sauce may or may not need salt. Pour the liquid over the ham and vegetables, and serve.	03:00:00	8	American	Medium
13	Butternut Squash and Apple Soup	A american recipe featuring Butternut Squash and Apple Soup.	Cook bacon in a 6-quart heavy pot over medium heat, stirring occasionally, until crisp, then transfer with a slotted spoon to paper towels to drain, reserving 2 tablespoons fat in pot. (Add vegetable oil if your bacon is very lean and doesn't yield enough fat.)\nCook celery, carrot, and onion in fat in pot over low heat, covered, stirring occasionally, until softened but not browned, 10 to 12 minutes. Add cinnamon and cook, uncovered, stirring, 1 minute.\nWhile vegetables are cooking, peel potatoes and coarsely chop. Peel and core 1 apple and coarsely chop.\nStir squash, potato, chopped apple, stock, 2 cups water, 1 teaspoon salt and 1/2 teaspoon pepper into onion mixture, then simmer, uncovered, stirring occasionally, until vegetables are very tender, 15 to 20 minutes.\nPuree soup in 4 batches in a blender (use caution when blending hot liquids), then heat in cleaned pot over medium low heat, stirring occasionally. (Add additional 1/2 cup water to thin, if necessary.)\nWhile soup is heating, cut enough of remaining apple into thin matchsticks (about 1 1/2-inches long) to measure about 1/2 cup.\nServe soup topped with sour cream, bacon, and apple matchsticks.\nCooks' Notes: Soup can be made 2 days ahead and chilled, covered once cooled. Cooked bacon can be kept refrigerated in an airtight container—reheat in a 375°F oven in a small baking pan.	00:55:00	4	American	Medium
14	Caesar Salad Roast Chicken	A american recipe featuring Caesar Salad Roast Chicken.	Place a rack in lower third of oven; preheat to 450°F. Whisk anchovies, garlic, 3 Tbsp. mayonnaise, 1 Tbsp. mustard, 1 Tbsp. oil, and 1½ tsp. pepper in a small bowl. Set aside 1 Tbsp. anchovy mayo in another small bowl.\nPat chicken dry; season outside and inside all over with salt. Arrange breast side up in a cast-iron skillet and tuck wings underneath. Arrange shallots around (if using legs, nestle under and around); season with salt and pepper. Brush remaining anchovy mayo all over chicken, making sure to get it into the nooks and crannies, then brush shallots with any leftover anchovy mayo.\nPlace chicken in oven so legs are facing toward the back (this is the hottest part of the oven and will help the legs cook before the breast dries out) and roast until some anchovy mayo and fat begin to drip onto shallots, about 15 minutes. Remove from oven and, using tongs, turn shallots to coat in drippings. Return skillet to oven and continue to roast chicken, stirring shallots once or twice, until golden brown and an instant-read thermometer inserted into the thickest part of breast registers 155°F, 45–55 minutes. If skin starts to get too dark on the top before chicken is done, tent area with foil, leaving the rest of the bird exposed. If using chicken legs, start checking at 40 minutes (a thermometer inserted right at the joint should register 160°F). Transfer chicken and shallots to a cutting board, leaving behind any juices and fat in skillet. If shallots need more time to soften and darken, roast a bit longer without chicken before proceeding. Reserve skillet.\nReduce oven temperature to 400°F. Finely grate half of zest of 1 lemon into a large bowl; cut lemon in half and squeeze in juice. Add reserved 1 Tbsp. anchovy mayo, remaining 3 Tbsp. mayo, and remaining 1 Tbsp. oil and whisk to combine, then stir in Parmesan. Season with salt and pepper. Set dressing aside.\nAdd bread to reserved skillet with fat and turn to coat. Return skillet to oven and toast bread, tossing halfway through, until golden brown and crisp, 12–15 minutes. Transfer croutons to bowl with reserved dressing. Add romaine and gently toss until lettuce is well coated. Season salad with salt and pepper.\nSlice remaining lemon into wedges. Carve chicken and nestle back into skillet or transfer to a platter; arrange shallots and lemon wedges around. Serve with salad and more mustard alongside.	01:40:00	4	American	Hard
15	Chicken and Rice With Leeks and Salsa Verde	A american recipe featuring Chicken and Rice With Leeks and Salsa Verde.	Season chicken with salt and pepper. Melt 2 Tbsp. butter in a large high-sided skillet over medium-high heat. Add leeks and half of lemon zest, season with salt and pepper, and mix to coat leeks in butter. Reduce heat to medium-low, cover, and cook, stirring occasionally, until leeks are somewhat tender, about 5 minutes. Remove lid, increase heat to medium-high, and cook, stirring occasionally, until tender and just starting to take on color, about 3 minutes. Add rice and cook, stirring often, 3 minutes, then add broth, scraping up any browned bits. Tuck short sides of each chicken thigh underneath so they are touching and nestle seam side down into rice mixture. Bring to a simmer. Cover, reduce heat to medium-low, and cook until rice is tender and chicken is cooked through, about 20 minutes. Remove from heat. Cut remaining 1 Tbsp. butter into small pieces and scatter over mixture. Re-cover and let sit 10 minutes.\nMeanwhile, pulse anchovy, garlic, capers, a few pinches of red pepper flakes, and remaining lemon zest in a food processor until finely chopped. Add herbs; process until a paste forms. With motor running, gradually stream in oil until loosened to a thick sauce. Add half of lemon juice; season salsa verde with salt.\nDrizzle remaining lemon juice over chicken and rice. Serve with salsa verde.	01:10:00	4	American	Medium
16	Gorditas con Camarones	A mexican recipe featuring Gorditas con Camarones.	Stir masa, 1 Tbsp. lard, 1 tsp. Diamond Crystal or ½ tsp. Morton salt, and 1 cup water in a medium bowl until a soft and slightly sticky dough forms. If dry, mix in another 1 Tbsp. water. Cover and let sit at least 30 minutes and up to 3 hours.\nMeanwhile, bring guajillo chiles, morita chiles, coriander, and 1½ cups water to a boil in a small saucepan. Cover, remove from heat, and let sit, stirring occasionally, 30 minutes to allow chiles to soften. Transfer to a blender and purée until smooth; set aside.\nPlace rack in lowest position in oven; preheat to 500°F. Brush a rimmed baking sheet with 2 Tbsp. lard. Divide dough into 4 pieces and form into balls. Set on work surface and cover with a damp kitchen towel. Place 1 ball between 2 sheets of parchment or wax paper. Using a small skillet or saucepan, gently press ball into a 5"-diameter disk. Carefully peel away parchment; place on prepared baking sheet. Repeat with remaining balls.\nBake gorditas until outer edges are lightly golden, 10–12 minutes. Turn over and bake until golden brown and crisp, 10–12 minutes. Transfer to plates and let cool 10 minutes. Insert a paring knife into side of gordita and, using a slow sawing motion, cut open along one side (keep other side intact).\nHeat remaining 2 Tbsp. lard in a large skillet over high. Cook shrimp until lightly browned and just cooked through, about 1 minute per side. Transfer to a medium bowl. Reduce heat to medium and cook garlic in same skillet, tossing often, until beginning to brown, about 1 minute. Add thyme sprigs, vinegar, agave, 1½ tsp. Diamond Crystal or 1 tsp. Morton kosher salt, and reserved chile purée. Cook, stirring occasionally, until brick red and the consistency of a thick sauce, 6–8 minutes. Add shrimp and any juices and cook 1 minute. Remove from heat; add butter and stir constantly until melted and sauce is glossy. Season with more salt if needed. Remove and discard thyme.\nFill gorditas with shrimp mixture, onion, avocado, and cilantro. Serve with lime wedges for squeezing over.	03:00:00	4	Mexican	Medium
17	Enfrijoladas	A mexican recipe featuring Enfrijoladas.	Using 2 Tbsp. oil, brush both sides of each tortilla. Heat a large skillet over medium-high. Working in batches, cook until lightly browned and starting to crisp, about 1 minute per side. Set aside.\nHeat remaining 3 Tbsp. oil in same skillet over medium-high. Cook chorizo, breaking up with a wooden spoon, until browned and cooked through, 7–9 minutes. Using a slotted spoon, transfer to a medium bowl; set aside.\nAdd garlic and ½ onion to same skillet, season with salt, and cook, tossing occasionally, until tender and beginning to brown, 6–8 minutes. Using slotted spoon, transfer garlic mixture to a blender; reserve pan with oil. Add beans and broth to blender and purée until smooth (it should be the consistency of yogurt); season with salt.\nSet reserved pan over medium-high and heat oil. Transfer bean purée to skillet and bring to a boil. Reduce heat to low. Working one at a time and using tongs, dip tortillas in bean purée, turning to coat and leaving until softened, about 3 seconds per side (they will soften more as they sit). Transfer to a baking sheet as you go. Spoon 1 Tbsp. chorizo and 1 Tbsp. queso fresco across the center of each tortilla; fold over like a taco.\nDivide among plates and spoon remaining bean purée over. Top with cilantro, avocado, more onion, remaining chorizo, and remaining queso.	01:10:00	4	Mexican	Medium
18	Caramelized Plantain Parfait	A american recipe featuring Caramelized Plantain Parfait.	Heat oil in a large nonstick skillet over medium-high. Cook plantains, turning once, until deep golden brown, about 3 minutes per side. Transfer to paper towels to drain; season with salt.\nDivide yogurt among bowls; top with plantains and mangoes, then nuts, seeds, and/or coconut as desired.	00:35:00	8	American	Easy
19	Chicken and Potato Gratin With Brown Butter Cream	A american recipe featuring Chicken and Potato Gratin With Brown Butter Cream.	Season chicken all over with 4 tsp. salt. Place in an airtight container and cover. Chill at least 1 hour and up to 1 day.\nPlace a rack in middle of oven; preheat to 425°F. Toss potatoes, shallots, and 2 tsp. salt in a large bowl.\nMelt 4 Tbsp. butter in a small saucepan over medium heat and cook, stirring often, until butter foams, then browns, 5–8 minutes. Immediately remove from heat (it will continue to darken) and stir in cream, garlic, pepper, nutmeg, and remaining 1½ tsp. salt. Set saucepan over medium-low heat and cook, stirring, until salt is dissolved and mixture is warm to the touch. Stir in thyme and sage; remove from heat.\nHeat remaining 1 Tbsp. butter in a large stainless-steel skillet over medium-high until melted and bubbling. Working in 2 batches, cook chicken, skin side down, until golden underneath, about 5 minutes. Transfer chicken to a 13x9" or 3-qt. baking dish and arrange skin side up. Set skillet with pan drippings aside. Nestle potatoes and shallots around chicken (don’t place on top). Pour brown butter cream over chicken and vegetables, making sure herbs and spices are evenly dispersed and tucking herbs into vegetables so they don’t get too crispy when they bake.\nBake gratin until cream is mostly reduced and chicken and vegetables are dark golden brown, about 40 minutes. Let gratin cool 5–10 minutes.\nMeanwhile, pulse bread in a food processor until pieces are about oat-size (you should have about 1¼ cups). Toss breadcrumbs in pan drippings in reserved skillet to coat. Cook over medium heat, scraping up browned bits with a spatula, until deep golden brown, 5–7 minutes. Let cool.\nTo serve, top gratin with breadcrumbs. Serve lemon wedges alongside for squeezing over if desired.	01:25:00	4	American	Medium
20	Roasted Beets With Crispy Sunchokes and Pickled Orange-Ginger Purée	A american recipe featuring Roasted Beets With Crispy Sunchokes and Pickled Orange-Ginger Purée.	Place the zest strips in a small saucepan and cover with water. Bring the water to a boil, then drain. Repeat this process two more times (blanching the orange zest removes any bitter flavors). Place the ginger and orange zest in a jar or heatproof container. In a saucepan, bring the lime juice, vinegar, sugar, and ¾ teaspoon salt to a boil. Pour over the ginger and orange. Let cool to room temperature, then cover and refrigerate overnight. The pickled ginger can be refrigerated for a couple of months.\nDrain the pickled ginger and orange and save 3 tablespoons of the pickling liquid. Add both to a blender or mini food processor, along with the olive oil, chile, and remaining 2 tablespoons salt. Blend until very smooth, scraping down the side of the blender as needed. Transfer to a container and refrigerate until ready to use. The puree can be made a couple of days ahead. (Makes about 1 cup.)\nPreheat the oven to 375°F. Place the beets in a baking dish (if using a mix of red and golden beets, separate them into two smaller dishes and divide the oil, vinegar, and water between the two dishes). Drizzle with the oil and add the water and vinegar. Season with salt and pepper. Cover the pan with foil and roast until the beets are tender when pierced with a knife; this can take anywhere from 30 minutes to an hour, depending on the thickness of the beets. Let the beets cool, then peel and cut into 1-inch wedges. Place each color of beet, along with any accumulated juices, into a small mixing bowl.\nIn a skillet, heat the oil over medium-low heat. Add the cashews and cook, stirring constantly, until golden brown. Transfer to a heat-proof bowl.\nPour 1 inch of oil into a small saucepan and add the sunchokes (there should be just enough oil to cover the sunchokes; add more oil if needed). Turn the heat to medium and stir occasionally; when the sunchokes begin to sizzle and foam, increase the temperature to high and continue frying, stirring constantly, until the sunchokes are light golden brown. At this point the sunchokes will rapidly go from golden brown to burnt, so quickly transfer the chips to paper towels to drain. Lightly season with salt. The sunchoke chips can be stored in an airtight container at room temperature for a day or two, or until they start to soften. (Makes about ½ cup.)\nUsing a sharp knife, cut the peel and pith off the orange. Working over a bowl, cut the orange between the membranes to release the segments. Dice the segments, then return them to the bowl.\nDrizzle the beet wedges with a little bit of olive oil, season with salt, and toss.\nSpread the ginger puree on the bottom of a shallow serving bowl or plate. Arrange the beets over the puree. Sprinkle the chopped orange segments over the beets and grind some pepper over the dish. Top with the cashews, herbs, and sunchoke chips. Serve.	02:05:00	4	American	Hard
21	Kale and Pumpkin Falafels With Pickled Carrot Slaw	A middle eastern recipe featuring Kale and Pumpkin Falafels With Pickled Carrot Slaw.	Preheat oven to 220°C (425°F).\nPlace the pepitas into the bowl of a food processor and process until finely chopped. Add the kale, garlic, chickpeas, turmeric, coriander, salt and pepper and process until well combined. Add the pumpkin and stir through to combine. Shape large tablespoonfuls of pumpkin mixture into balls. Place on a baking tray lined with non-stick baking paper and flatten slightly. Brush well with oil, then bake for 25 minutes or until golden and crisp.\nTo make the pickled carrot slaw, place the carrots, vinegar, honey, chile and coriander in a bowl and toss to combine. Set aside for 5 minutes to pickle.\nTo serve, divide the pickled carrot slaw between bowls and top with pumpkin falafels and serve with yoghurt and tahini.	01:00:00	4	Middle Eastern	Medium
22	Maple and Chile Roasted Squash With Quinoa Tabouli	A middle eastern recipe featuring Maple and Chile Roasted Squash With Quinoa Tabouli.	Preheat oven to 220°C (425°F).\nScoop the seeds from the squash and discard. Place squash, cut side up, onto a baking tray. Using the tip of a sharp knife, make some shallow slashes into the squash flesh. Combine the oil, maple, chile, salt and pepper and brush over the squash. Cover with aluminium foil and roast for 20 minutes. Remove the foil and roast for a further 40 minutes or until the squash is golden and soft.\nTo make the quinoa tabouli, in a large bowl combine the quinoa, mint, and arugula.\nTo make the lemon tahini dressing, in a small bowl, place the tahini, lemon juice, water, garlic and salt. Mix to combine.\nTo serve, place the squash onto a serving platter and top with the tabouli. Drizzle with the lemon tahini dressing and sprinkle over almonds.	01:00:00	4	Middle Eastern	Medium
23	Chhena Poda (Spiced Cheesecake)	A indian recipe featuring Chhena Poda (Spiced Cheesecake).	Preheat the oven to 350°F. Butter a 9-inch nonstick metal cake pan with some ghee.\nIn a large bowl, stir together the paneer, confectioners’ sugar, and cardamom until incorporated but still slightly chunky. Add the semolina, ghee, and milk and whisk until smooth. Stir in the cashews and raisins and set aside.\nSprinkle the granulated sugar over the bottom of the prepared cake pan. Set the pan on the stove over medium heat and once the sugar just begins to bubble and turn pale golden brown (the sugar will continue to caramelize in the oven, so don’t let it get any darker right now), after 8 to 10 minutes, remove the pan from the heat using tongs. (This step is a bit tricky and you might be tempted to move the sugar around with a spoon while it is bubbling, but don’t touch it—just let it caramelize on its own.) You will know it’s ready for the cake batter when it’s bubbling but is still slightly grainy and just turning a pale golden color. Pour the batter into the pan, using a rubber spatula to scrape the bowl clean. It should settle into an even layer on its own, but if it doesn’t, use the spatula to create a smooth surface.\nWearing oven mitts, carefully transfer the pan to the oven and bake until a toothpick inserted into the center of the cake comes out clean, 40 to 45 minutes. Transfer to a wire rack and cool in the pan to room temperature. Run a paring knife around the cake’s edges and then place a serving platter larger than the diameter of the cake over the cake and gently flip the cake over—it should slide out, with caramel coming out with it like you would see in a flan (though some caramel will be left in the pan—this is fine).\nSlice and serve with freshly whipped cream or sliced almonds, if desired. The cake will keep in a covered container in the refrigerator for up to 3 days.\nNote: To clean the pan, add some boiling water to the pan and let it sit for at least 30 minutes to loosen up the browned sugar sticking to the surface of the pan before cleaning it.	01:05:00	8	Indian	Hard
24	Paneer	A indian recipe featuring Paneer.	In a medium saucepan, heat the milk to 195°F over medium heat. Using a wooden spoon, stir frequently during the heating process to prevent the milk from scalding. Be sure to scrape the bottom of the pan when you stir because this is where the milk is most prone to sticking. The milk will become foamy and bubbles will form on its surface once it reaches the desired temperature.\nRemove from the heat and stir in the lemon juice until evenly distributed, which will cause the separation of curds from the whey. The process should begin right away, but don’t fret if it takes a minute or two. Cover the pan and set aside at room temperature for 10 minutes to let the acid work its magic. Check the mixture at this point: It should be slightly yellow and the curds should have completely separated from the whey. Don’t panic if this hasn’t happened completely yet. Simply add another teaspoon of acid and set aside for a few minutes more. This should do the trick.\nLine a fine-mesh sieve with cheesecloth and set the sieve over a bowl. Ladle the curds and whey into the sieve. Reserve the whey for another use. Season the curds (still in the sieve) with salt, stirring it in using a wooden spoon, then gather up the edges of the cheesecloth into a tight bundle and squeeze the excess whey from the curds. Place the cheesecloth and curds on a large plate and shape them into a square. Wrap the cheesecloth edges around the paneer and place a second plate on top of it to compress it. Set aside at room temperature for 30 minutes. At this point the paneer is ready to use or it can be refrigerated in a covered container for up to 3 days.	00:50:00	4	Indian	Hard
25	Sloppy Joe Shirred Eggs With Spinach	A american recipe featuring Sloppy Joe Shirred Eggs With Spinach.	Preheat your oven to 400°F. Combine the carrot, tomatoes plus their juice, and 1 cup water in a blender. Blitz till it’s as smooth as your blender allows.\nIn an ovenproof 12-inch sauté pan or skillet set over medium heat, cook 1 tablespoon of the olive oil and the minced garlic. Watch for the garlic to start sizzling, then stir in the spinach and ½ teaspoon of the salt. Continue stirring for a minute, until all the spinach is wilted. Remove it from the pan and set aside.\nAdd the final tablespoon olive oil to the pan, raise the heat to medium, and add the turkey plus 1 teaspoon salt. Using a wooden spoon or spatula, break the turkey up into small morsels as it browns. When you have browned turkey, add the cumin, paprika, and black pepper. Stir to incorporate, toasting the spices for about 30 seconds.\nAdd the carrot-tomato mixture, the R-Rated Onions, vinegar, and ½ teaspoon salt. Let this cook for about 15 minutes, uncovered, stirring occasionally. You may need to lower the heat to prevent Joe from sticking or splattering. When the ragout is done it will be thick and juicy. If it seems too dry, stir in a little water. Taste the ragout for seasoning and adjust as you like.\nTurn the heat off and make four indentions in the ragout. Divide the spinach and put equal amounts in each indentation. Top each section of spinach with a cracked egg. Sprinkle the eggs with the remaining 1 teaspoon salt.\nSlide the skillet onto the middle rack of your preheated oven. Bake for 10 to 12 minutes, until the whites are set and the yolks are slightly runny.\nTo serve, scatter ribbons of Parmigiano Reggiano or another hard cheese over the top. If bread is your thing, this is great with toast.	01:20:00	4	American	Hard
26	R-Rated Onions	A american recipe featuring R-Rated Onions.	Peel your onions and cut them in half through their stem ends—longways, if you will. Slice them thinly with the grain, following the line from root to stem rather than cutting the onion across its belly. This is actually important because slicing it the other way makes the path to silky onions a longer one.\nOnce your onions are sliced, heat your skillet over medium-high heat and add the oil, then the onions and the salt. Let the onions sizzle for a couple minutes. Stir with a wooden spoon or a heatproof spatula and watch as they wilt for about 3 more minutes. At this point, reduce the heat to medium low. Put a lid on and step away for a few minutes. Give the onions a stir every now and then. You don’t have to stand over it like risotto, but don’t go for a walk around the block either. Caramelized bits will accumulate at the bottom and sides of the pan, and that’s good. Just scrape them up and stir them in. A little color building as you go is okay, but don’t rush to brown them. The point is to cook the onions gently, coaxing them through stages of raw, wilted, sweaty, soft, light brown, and finally deeply caramelized\nAbout 45 minutes in, remove the lid for the last time. They should be a light caramel color. Now, with the lid off, you will need to watch more closely and stir more frequently. At some point you may find that despite your best efforts some of the caramelized bits, verging on burnt, cling to the pan and threaten over all onion ruin. Do not fret! Just add a ½ cup or so of water and use its energy to help scrape up the stubborn but tasty film. Let the water cook out of course. When you’re smiling over a soft, creamy, fragrant pile of mahogany onions, you’re done.\nNote: R-Rated Onions will keep in the fridge for a week and in the freezer for 3 months.	00:55:00	4	American	Hard
27	Miso-Squash Ramen	A japanese recipe featuring Miso-Squash Ramen.	Preheat oven to 400°F. Whisk oil, miso, maple syrup, and soy sauce in a small bowl until a thick paste forms. Place squash on a rimmed baking sheet and scrape dressing over; toss to coat. Arrange squash in a single layer and roast until fork-tender (it will be a little caramelized in spots), 25–30 minutes.\nHeat oil in a medium pot over medium-high. Add ginger and garlic and cook, stirring, 1 minute. Add broth and bring to a boil. Remove from heat.\nSet 8 roasted squash wedges (or about 2 cups if using butternut) aside for serving. Add miso and remaining squash to pot and blend with an immersion blender until mostly smooth; season with salt and pepper. (Alternatively, you can let broth cool slightly, then purée with sqush and miso in a regular blender.)\nMeanwhile, bring a large pot of salted water to the boil and cook broccolini until crisp-tender, about 3 minutes. Using tongs, transfer to a plate.\nAdd noodles to same pot and cook according to packet directions. Drain and divide noodles among bowls.\nLadle broth over noodles and arrange broccolini and reserved squash (cut in half if they are very big) on top. Scatter cilantro over.	01:05:00	4	Japanese	Hard
28	Spicy Coconut Pumpkin Soup	A american recipe featuring Spicy Coconut Pumpkin Soup.	Heat the coconut oil in a large saucepan over medium heat. Add the pumpkin, stir well, and cook, covered, for 15 minutes.\nAdd the onion, garlic, and ají dulce and stir well. Sauté until the onion becomes translucent, 3 to 5 minutes, then add the brown sugar and cumin. Mix well. Cook until the sugar melts, 2 to 3 minutes.\nStir in the coconut milk and broth. Bring to a simmer and cook, uncovered, until the pumpkin is very soft, about 15 minutes.\nUsing an immersion blender, blend the soup into a smooth purée. Alternatively, remove the solids with a slotted spoon and place in a blender or food processor. Purée until smooth and return to the pan.\nBring back to a simmer and cook gently for 5 minutes so the flavors combine. Season with salt and black pepper to taste. Serve hot, garnished with the cilantro.	01:00:00	4	American	Medium
29	Baigan Chokha	A indian recipe featuring Baigan Chokha.	Prepare a hot grill or preheat the broiler.\nWith a fork, pierce the eggplants all over, and place on the grill or under the broiler. Grill or broil until completely charred and soft, about 20 minutes, turning frequently (the eggplants will brown and blister quickly). Remove and allow to cool.\nOnce cool, cut open the eggplants and scrape out the flesh. The flesh should be soft to the touch and pulpy, and should easily come away from the skin. Set aside.\nHeat the canola oil in a frying pan. Add the onion and sauté until translucent. Add the garlic and fry until the garlic turns a dark golden brown, then add the tomato and fry for 1 to 2 minutes.\nStir in the mashed eggplant and cook for about 2 minutes. Season with salt and black pepper to taste. Garnish with the cilantro and serve with roti.	00:55:00	4	Indian	Medium
30	Dad’s Curried Chicken	A american recipe featuring Dad’s Curried Chicken.	Place the chicken pieces in a bowl and toss with the lime juice. Drain, rinse the chicken with cold water, and drain again. Remove the chicken from the bowl and pat dry with paper towels.\nPlace the chicken in another bowl with the Green Seasoning, salt, chili pepper, and garlic. Toss well to coat and refrigerate for at least 30 minutes but ideally overnight.\nCombine the curry powder with just enough water to form a thick paste. Heat the oil in a heavy-bottomed pot. Add the curry paste and onion. Cook, stirring constantly, for 1 to 2 minutes over medium-low heat—do not allow the curry to scorch. Add the chicken pieces and stir well to coat. Add the stock or water, cover, and simmer for 30 to 40 minutes, or until the chicken is tender.\nRemove the lid and simmer for 5 minutes more over medium-high heat, until the sauce reduces by one-third. Serve with roti or white rice.	01:00:00	4	American	Medium
\.


--
-- Data for Name: recipe_ingredient_requirement; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.recipe_ingredient_requirement (recipe_id, ingredient_id, quantity, units) FROM stdin;
1	1	1.00	each
1	2	2.75	tsp + to taste
1	3	2.00	each
1	4	2.00	tbsp
1	5	1.00	tbsp
1	6	8.00	tbsp
1	7	0.25	tsp
1	8	1.00	pinch
1	9	1.00	as listed
1	10	0.33	loaf
1	11	2.00	each
1	12	2.00	tbsp
1	13	0.50	each
1	14	3.00	tbsp
1	15	5.00	tsp
1	16	0.25	cup
1	17	0.25	cup
1	18	2.00	cup
1	19	1.00	as listed
2	20	2.00	each
2	21	1.00	lb
2	2	2.00	tsp
2	9	0.75	tsp
2	5	1.00	tsp
2	22	1.00	tsp
2	23	1.00	tsp
3	24	1.00	cup
3	25	1.00	cup
3	26	1.00	tsp
3	27	1.00	tsp
3	28	1.00	tsp
3	9	0.50	tsp
3	2	1.00	tsp
3	29	2.00	lb
3	30	4.00	oz
3	31	1.00	lb
4	32	1.00	each
4	12	2.00	tbsp
4	33	2.00	lb
4	6	1.00	stick
4	34	3.00	each
4	35	4.00	each
4	36	5.00	each
4	37	4.00	each
4	38	0.75	cup
4	39	0.50	cup
4	40	1.00	cup
4	23	0.50	cup
5	41	1.00	tsp
5	42	1.00	tsp
5	43	1.50	oz
5	44	0.50	oz
5	45	2.00	tsp
5	162	1.00	garnish
5	100	1.00	garnish
6	47	2.00	each
6	48	1.50	oz
6	44	0.75	oz
6	49	1.00	tbsp
7	50	3.00	oz
7	51	1.00	oz
7	52	1.00	as listed
7	53	1.00	cup
7	44	2.25	tsp
7	54	1.00	garnish
7	109	2.00	each
8	56	0.25	cup
8	57	0.75	tsp
8	58	1.50	oz
8	43	1.00	oz
8	59	1.00	oz
8	44	0.50	oz
8	60	1.00	garnish
9	61	0.75	cup
9	62	0.25	cup
9	63	0.25	cup
9	64	1.50	lb
9	2	3.00	tsp
9	65	1.00	piece
9	66	3.00	each
9	67	0.33	cup
9	36	4.00	each
9	68	2.00	tbsp
9	69	1.00	tsp
9	57	1.00	tsp
9	70	3.00	each
9	71	0.50	cup
9	72	0.50	each
9	73	2.00	each
10	75	1.00	each
10	76	1.00	each
10	57	0.50	tsp
10	77	1.00	tsp
10	78	0.25	tsp
10	79	2.00	tbsp
10	37	3.00	each
10	67	2.00	tbsp
10	80	0.50	tsp
10	12	1.00	as listed
10	81	1.00	to taste
10	23	1.00	as listed
11	83	1.00	each
11	84	0.50	each
11	2	1.00	to taste
11	85	1.50	tsp
11	24	1.00	each
11	86	8.00	oz
11	87	2.00	oz
11	88	0.25	cup
11	89	1.00	each
11	90	1.50	tsp
12	91	1.00	each
12	92	5.00	each
12	93	5.00	each
12	94	1.00	cup
12	95	2.00	cup
12	41	0.50	cup
12	96	0.50	cup
12	97	0.50	cup
12	14	2.00	tbsp
12	2	1.00	to taste
13	98	6.00	slices
13	35	2.00	each
13	99	1.00	each
13	76	1.00	each
13	100	0.25	tsp
13	101	0.75	lb
13	102	2.00	each
13	103	1.50	lb
13	104	2.00	cup
13	105	2.25	cup
13	106	1.00	as listed
14	107	8.00	each
14	36	8.00	each
14	88	6.00	tbsp
14	108	1.00	tbsp
14	12	2.00	tbsp
14	9	1.50	tsp
14	1	1.00	each
14	2	1.00	to taste
14	66	8.00	each
14	109	2.00	each
14	110	1.00	oz
14	111	4.00	oz
14	112	2.00	each
15	115	1.50	lb
15	2	1.00	to taste
15	6	3.00	tbsp
15	116	2.00	each
15	151	1.00	as listed
15	118	1.50	cup
15	119	2.75	cup
15	120	1.00	each
15	36	2.00	each
15	121	1.00	tbsp
15	8	1.00	as listed
15	122	1.00	cup
15	12	4.50	tbsp
16	123	1.33	cup
16	124	5.00	tbsp
16	2	2.50	tsp
16	126	4.00	each
16	127	2.00	each
16	128	1.00	tsp
16	129	1.50	lb
16	36	4.00	each
16	22	2.00	sprigs
16	14	1.00	tbsp
16	130	1.00	tsp
16	6	3.00	tbsp
16	76	1.00	as listed
16	131	1.00	as listed
16	132	1.00	as listed
16	133	1.00	as listed
17	134	5.00	tbsp
17	135	8.00	each
17	136	12.00	oz
17	36	3.00	each
17	72	0.50	each
17	2	1.00	to taste
17	137	2.00	each
17	119	1.50	cup
17	138	6.00	oz
17	131	1.00	as listed
17	132	1.00	as listed
18	140	6.00	tbsp
18	141	4.00	each
18	2	1.00	to taste
18	142	3.00	cup
18	143	2.00	each
18	144	1.00	as listed
18	145	1.00	as listed
18	146	1.00	as listed
19	147	3.00	lb
19	2	7.50	tsp
19	21	1.00	lb
19	66	8.00	oz
19	6	5.00	tbsp
19	38	0.75	cup
19	36	2.00	each
19	9	0.50	tsp
19	149	0.25	tsp
19	22	8.00	sprigs
19	150	8.00	each
19	111	3.50	oz
19	151	1.00	each
20	152	1.00	as listed
20	65	2.50	oz
20	153	0.25	cup
20	154	0.25	cup
20	155	0.25	cup
20	156	2.00	tbsp
20	12	21.00	tsp + to taste
20	157	0.50	each
20	158	1.50	lb + to taste
20	159	0.25	cup
20	105	0.25	cup
20	81	1.00	to taste
20	160	0.50	cup + to taste
20	161	4.00	each
20	134	1.00	as listed
20	2	2.00	to taste
20	162	1.00	each
20	163	0.25	cup
20	164	1.00	tbsp
20	165	1.00	tbsp
20	166	1.00	as listed
21	167	0.75	cup
21	168	3.00	cup
21	36	1.00	clove
21	170	1.00	each
21	57	1.50	tsp
21	132	1.00	cup
21	81	1.00	as listed
21	173	3.00	cup
21	12	1.00	as listed
21	221	1.00	as listed
21	183	1.00	as listed
21	93	6.00	each
21	14	2.00	tbsp
21	175	2.00	tbsp
21	176	2.00	each
22	103	1.00	each
22	12	2.00	tbsp
22	94	1.00	tbsp
22	8	1.00	tsp
22	81	1.00	as listed
22	179	0.25	cup
22	180	2.00	cup
22	181	0.50	cup
22	182	60.00	g
22	183	0.50	cup
22	44	0.67	cup
22	105	1.00	cup
22	36	1.00	clove
22	184	1.00	as listed
23	67	1.50	tbsp + to taste
23	185	8.00	oz
23	186	0.25	cup
23	187	0.50	tsp
23	188	2.00	tbsp
23	25	0.25	cup
23	160	2.00	tbsp
23	189	2.00	tbsp
23	56	3.00	tbsp
23	190	1.00	as listed
24	25	2.00	qt
24	109	1.00	as listed
24	2	0.50	tsp
25	99	1.00	each
25	193	1.00	each
25	12	2.00	tbsp
25	36	3.00	each
25	194	8.00	oz
25	2	3.00	tsp
25	195	1.00	lb
25	77	2.00	tsp
25	28	1.00	tsp
25	9	0.50	tsp
25	196	0.50	cup
25	197	2.00	tbsp
25	37	4.00	each
25	40	1.00	as listed
26	76	4.50	each
26	12	1.00	tbsp
26	2	1.00	tsp
27	12	2.00	tbsp
27	15	3.00	tbsp
27	94	2.00	tsp
27	200	1.00	tsp
27	201	1.00	each
27	65	1.00	each
27	36	2.00	each
27	202	4.00	cup
27	81	1.00	to taste
27	203	1.00	each
27	204	4.00	each
27	132	1.00	as listed
28	206	2.00	tbsp
28	207	1.00	lb
28	76	1.00	each
28	36	3.00	each
28	208	1.00	each
28	41	1.00	tsp
28	77	0.50	tsp
28	209	2.00	cup
28	18	1.00	cup
28	81	1.00	to taste
28	71	2.00	tbsp
29	210	2.00	each
29	211	1.00	tbsp
29	76	0.50	each
29	36	2.00	clove
29	212	1.00	each
29	2	0.25	tsp
29	9	1.00	as listed
29	71	1.00	tbsp
29	215	1.00	as listed
30	1	1.00	each
30	153	1.00	tbsp
30	217	2.00	tbsp
30	2	1.00	tsp
30	218	1.00	each
30	36	2.00	clove
30	219	0.25	cup
30	211	2.00	tbsp
30	76	1.00	each
30	220	1.00	cup
30	215	1.00	as listed
\.


--
-- Data for Name: user_dietary_restrictions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.user_dietary_restrictions (user_id, dietary_id) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	1
\.


--
-- Data for Name: wishlist; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.wishlist (wishlist_id, user_id, create_time) FROM stdin;
1	1	2026-12-01 22:30:50.344575-08
2	2	2026-12-01 22:30:50.344575-08
3	3	2026-12-01 22:30:50.344575-08
4	4	2026-12-01 22:30:50.344575-08
5	5	2026-12-01 22:30:50.344575-08
6	6	2026-12-01 22:30:50.344575-08
7	7	2026-12-01 22:30:50.344575-08
8	8	2026-12-01 22:30:50.344575-08
9	9	2026-12-01 22:30:50.344575-08
10	10	2026-12-01 22:30:50.344575-08
\.


--
-- Data for Name: wishlist_entry; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.wishlist_entry (wishlist_id, recipe_id, quantity) FROM stdin;
1	1	1
1	2	1
1	13	1
1	14	1
1	15	1
2	5	1
2	6	1
2	7	1
2	8	1
2	9	1
3	9	1
3	10	1
3	11	1
3	12	1
3	13	1
4	3	1
4	4	1
4	5	1
4	6	1
4	7	1
5	16	1
5	17	1
5	18	1
5	19	1
5	20	1
6	4	1
6	12	1
6	19	1
6	5	1
6	6	1
7	20	1
7	1	1
7	2	1
7	3	1
7	4	1
8	15	1
8	16	1
8	17	1
8	18	1
8	19	1
9	6	1
9	7	1
9	8	1
9	9	1
9	10	1
10	11	1
10	12	1
10	13	1
10	14	1
10	15	1
\.


--
-- Name: dietary_restrictions_dietary_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dietary_restrictions_dietary_id_seq', 9, true);


--
-- Name: ingredient_ingredient_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ingredient_ingredient_id_seq', 221, true);


--
-- Name: pantry_pantry_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pantry_pantry_id_seq', 10, true);


--
-- Name: recipe_recipe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.recipe_recipe_id_seq', 30, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_user_id_seq', 10, true);


--
-- Name: wishlist_wishlist_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.wishlist_wishlist_id_seq', 10, true);


--
-- PostgreSQL database dump complete
--

\unrestrict WZ7JAIgNYZNfHVcKO78a1cA2Zxe7tICFQ8CDS0eIffwTgv45RjBRqNcmjAo8UzA

