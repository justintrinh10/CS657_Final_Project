--
-- PostgreSQL database dump
--

\restrict kGMykjiLFKVooz6gGhAbfM4FZucdKicQ6h78089njrMBfsPw0VNd3uvjCl7d6bE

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
1	Gluten-free	Keyword-matched ingredients may contain gluten; heuristic only.
2	Dairy-free	Keyword-matched ingredients may contain dairy; heuristic only.
3	Egg-free	Keyword-matched ingredients may contain egg; heuristic only.
4	Soy-free	Keyword-matched ingredients may contain soy; heuristic only.
5	Peanut-free	Keyword-matched ingredients may contain peanuts; heuristic only.
6	Tree-nut-free	Keyword-matched ingredients may contain tree nuts; heuristic only.
7	Fish-free	Keyword-matched ingredients may contain fish; heuristic only.
8	Shellfish-free	Keyword-matched ingredients may contain shellfish; heuristic only.
9	Sesame-free	Keyword-matched ingredients may contain sesame; heuristic only.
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
14	apple cider vinegar	Produce	0.40	45
15	white miso	Pantry ingredient	0.60	200
16	all-purpose flour	Grain or bread	0.35	300
17	dry white wine	Pantry ingredient	0.60	200
18	chicken broth	Meat or poultry	1.75	220
19	pepper	Pantry ingredient	1.00	280
20	egg whites	Pantry ingredient	0.60	200
21	potatoes	Produce	0.40	45
22	thyme	Produce	0.40	45
23	parsley	Produce	0.40	45
24	evaporated milk	Dairy	0.65	160
25	milk	Dairy	0.65	160
26	garlic powder	Produce	0.40	45
27	onion powder	Produce	0.40	45
28	smoked paprika	Pantry ingredient	1.00	280
29	cheddar	Pantry ingredient	0.60	200
30	full-fat cream cheese	Dairy	1.45	350
31	elbow macaroni	Grain or bread	0.35	300
32	round Italian loaf	Pantry ingredient	0.60	200
33	sweet Italian sausage	Produce	1.75	220
34	onions	Produce	0.40	45
35	celery	Produce	0.40	45
36	garlic cloves	Produce	1.00	280
37	eggs	Pantry ingredient	0.60	200
38	heavy cream	Dairy	0.65	160
39	turkey giblet stock	Meat or poultry	1.75	220
40	Parmigiano-Reggiano	Pantry ingredient	0.60	200
41	dark brown sugar	Pantry ingredient	0.35	380
42	hot water	Pantry ingredient	0.10	10
43	bourbon	Pantry ingredient	0.60	200
44	lemon juice	Produce	0.40	45
45	apple butter	Produce	0.85	717
46	orange twist and freshly grated	Produce	0.40	45
47	chamomile tea bags	Meat or poultry	1.75	220
48	reposado tequila	Pantry ingredient	0.60	200
49	agave nectar	Pantry ingredient	0.60	200
50	Grand Marnier	Pantry ingredient	0.60	200
51	Amaro Averna	Pantry ingredient	0.60	200
52	pat salted butter	Dairy	0.85	717
53	hot apple cider	Produce	0.40	45
54	pink peppercorns	Pantry ingredient	1.00	280
55	plus 2 lemon wheels	Produce	0.40	45
56	granulated sugar	Pantry ingredient	0.35	380
57	turmeric	Pantry ingredient	1.00	280
58	Amontillado sherry	Pantry ingredient	0.60	200
59	Turmeric Syrup	Pantry ingredient	0.35	380
60	Dehydrated lemon wheel	Produce	0.40	45
61	assorted dals	Pantry ingredient	0.60	200
62	white jasmine rice	Grain or bread	0.35	300
63	pearl barley	Grain or bread	0.35	300
64	bone-in lamb stew meat	Meat or poultry	1.75	220
65	ginger	Produce	0.40	45
66	shallots	Pantry ingredient	0.60	200
67	ghee	Dairy	0.85	717
68	plus 1½ tsp. garam masala	Pantry ingredient	0.60	200
69	cayenne pepper	Pantry ingredient	1.00	280
70	green Thai chiles	Pantry ingredient	0.60	200
71	cilantro	Pantry ingredient	0.60	200
72	white onion	Produce	0.40	45
73	limes	Produce	0.40	45
74	cut into wedges	Pantry ingredient	0.60	200
75	basic lentil soup	Pantry ingredient	0.60	200
76	onion	Produce	0.40	45
77	cumin	Pantry ingredient	1.00	280
78	Aleppo pepper	Pantry ingredient	1.00	280
79	tomato paste	Produce	0.40	45
80	cumin seeds	Pantry ingredient	1.00	280
81	salt and freshly ground black pepper	Pantry ingredient	0.05	0
82	for finishing	Pantry ingredient	0.60	200
83	chipotle in adobo sauce	Pantry ingredient	0.60	200
84	garlic clove	Produce	1.00	280
85	cornstarch	Pantry ingredient	0.60	200
86	sharp	Pantry ingredient	0.60	200
87	cream cheese	Dairy	1.45	350
88	mayonnaise	Pantry ingredient	0.60	200
89	jar diced pimento peppers	Pantry ingredient	1.00	280
90	Chipotle Pepper Purée	Pantry ingredient	1.00	280
91	bone-in	Pantry ingredient	0.60	200
92	parsnips	Pantry ingredient	0.60	200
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
104	reduced-sodium chicken stock	Meat or poultry	1.75	220
105	water	Pantry ingredient	0.10	10
106	Sour cream	Dairy	0.65	160
107	anchovies	Seafood	2.25	150
108	Dijon mustard	Pantry ingredient	0.60	200
109	lemons	Produce	0.40	45
110	Parmesan	Pantry ingredient	0.60	200
111	country-style bread	Grain or bread	0.35	300
112	romaine hearts	Pantry ingredient	0.60	200
113	leaves separated	Pantry ingredient	0.60	200
114	torn	Pantry ingredient	0.60	200
115	skinless	Pantry ingredient	0.60	200
116	large	Pantry ingredient	0.60	200
117	Zest and juice of 1 lemon	Produce	0.40	45
118	long-grain white rice	Grain or bread	0.35	300
119	low-sodium chicken broth	Meat or poultry	1.75	220
120	oil-packed anchovy fillet	Seafood	0.65	884
121	drained capers	Pantry ingredient	0.60	200
122	tender herb leaves	Pantry ingredient	0.60	200
123	instant corn masa flour	Grain or bread	0.35	300
124	lard	Pantry ingredient	0.60	200
125	Diamond Crystal	Pantry ingredient	0.60	200
126	guajillo	Pantry ingredient	0.60	200
127	morita chiles	Pantry ingredient	0.60	200
128	coriander	Pantry ingredient	1.00	280
129	shrimp	Seafood	2.25	150
130	agave syrup	Pantry ingredient	0.35	380
131	avocado	Pantry ingredient	0.60	200
132	cilantro leaves with tender stems	Pantry ingredient	0.60	200
133	and lime wedges	Produce	0.40	45
134	vegetable oil	Pantry ingredient	0.65	884
135	corn tortillas	Pantry ingredient	0.60	200
136	chorizo	Pantry ingredient	0.60	200
137	black beans	Pantry ingredient	0.60	200
138	queso fresco	Pantry ingredient	0.60	200
139	Cilantro leaves with tender stems and sliced avocado	Pantry ingredient	0.60	200
140	virgin coconut oil	Pantry ingredient	0.65	884
141	plátanos manzanos	Pantry ingredient	0.60	200
142	unsweetened coconut milk yogurt	Dairy	0.65	160
143	mangoes	Produce	0.40	45
144	nuts	Pantry ingredient	0.60	200
145	seeds	Pantry ingredient	0.60	200
146	and/or unsweetened shredded coconut	Pantry ingredient	0.60	200
147	skin-on	Pantry ingredient	0.60	200
148	small	Pantry ingredient	0.60	200
149	grated	Pantry ingredient	0.60	200
150	sage leaves	Produce	0.40	45
151	lemon	Produce	0.40	45
152	Strips of zest from 1 medium orange	Produce	0.40	45
153	lime juice	Produce	0.40	45
154	champagne vinegar	Meat or poultry	1.75	220
155	sugar	Pantry ingredient	0.35	380
156	plus ¾ teaspoon kosher salt	Pantry ingredient	0.05	0
157	Thai chile	Pantry ingredient	0.60	200
158	beets	Produce	0.40	45
159	white wine vinegar	Pantry ingredient	0.60	200
160	cashews	Nuts or seeds	1.50	580
161	sunchokes	Produce	0.40	45
162	orange	Produce	0.40	45
163	Pickled Orange-Ginger Puree	Produce	0.40	45
164	tarragon	Pantry ingredient	0.60	200
165	dill fronds	Pantry ingredient	0.60	200
166	Sunchoke Chips	Produce	0.40	45
167	pepitas	Grain or bread	0.35	300
168	kale	Produce	0.40	45
169	garlic	Produce	0.40	45
170	chickpeas	Pantry ingredient	0.60	200
171	coriander leaves	Pantry ingredient	1.00	280
172	Sea salt and cracked black pepper	Pantry ingredient	0.05	0
173	firmly packed grated pumpkin	Pantry ingredient	0.60	200
174	Greek-style yogurt and hulled tahini	Dairy	1.50	580
175	honey	Pantry ingredient	0.35	380
176	red chiles	Pantry ingredient	0.60	200
177	pure maple syrup	Pantry ingredient	0.35	380
178	chile flakes	Pantry ingredient	0.60	200
179	almonds	Nuts or seeds	1.50	580
180	cooked quinoa	Grain or bread	0.35	300
181	torn mint leaves	Pantry ingredient	0.60	200
182	wild rocket leaves	Pantry ingredient	0.60	200
183	hulled tahini	Nuts or seeds	1.50	580
184	Sea salt flakes	Pantry ingredient	0.05	0
185	paneer	Pantry ingredient	0.60	200
186	confectioners’ sugar	Pantry ingredient	0.35	380
187	cardamom	Pantry ingredient	0.60	200
188	semolina	Grain or bread	0.35	300
189	golden raisins	Pantry ingredient	0.60	200
190	whipped cream	Dairy	0.65	160
191	for serving	Pantry ingredient	0.60	200
192	Juice of 2 lemons	Produce	0.40	45
193	diced tomatoes	Produce	0.40	45
194	spinach	Produce	0.40	45
195	turkey	Meat or poultry	1.75	220
196	R-Rated Onions	Produce	0.40	45
197	red wine vinegar	Pantry ingredient	0.60	200
198	eggs Parmigiano Reggiano	Pantry ingredient	0.60	200
199	olive	Pantry ingredient	0.60	200
200	regular soy sauce	Pantry ingredient	0.60	200
201	kabocha squash	Produce	0.40	45
202	low-sodium vegetable broth	Pantry ingredient	0.10	10
203	broccolini	Produce	0.40	45
204	wavy ramen noodles	Grain or bread	0.35	300
205	Handful of cilantro leaves with tender stems	Pantry ingredient	0.60	200
206	coconut oil	Pantry ingredient	0.65	884
207	calabaza pumpkin	Pantry ingredient	0.60	200
208	ají dulce pepper	Pantry ingredient	1.00	280
209	coconut milk	Dairy	0.65	160
210	Italian eggplants	Pantry ingredient	0.60	200
211	canola oil	Pantry ingredient	0.65	884
212	tomato	Produce	0.40	45
213	coarse salt	Pantry ingredient	0.05	0
214	black pepper to taste	Pantry ingredient	1.00	280
215	Roti	Grain or bread	0.35	300
216	squeezed lime juice	Produce	0.40	45
217	Green Seasoning	Pantry ingredient	0.60	200
218	Scotch bonnet pepper	Pantry ingredient	1.00	280
219	Trinidad Curry Powder	Pantry ingredient	0.60	200
220	chicken stock	Meat or poultry	1.75	220
221	cardamom pods	Pantry ingredient	0.60	200
222	coriander seeds	Pantry ingredient	1.00	280
223	mustard seeds	Pantry ingredient	0.60	200
224	fenugreek seeds	Pantry ingredient	0.60	200
225	curry leaves	Pantry ingredient	0.60	200
226	black peppercorns	Pantry ingredient	1.00	280
227	cloves	Pantry ingredient	1.00	280
228	plus 1 Tbsp. ground turmeric	Pantry ingredient	1.00	280
229	red bell pepper	Pantry ingredient	1.00	280
230	green bell pepper	Pantry ingredient	1.00	280
231	whole tomatoes	Produce	0.40	45
232	bay leaf	Pantry ingredient	0.60	200
233	Accompaniment: 1 cup uncooked rice	Grain or bread	0.35	300
234	prepared according to package instructions but without butter	Dairy	0.85	717
235	chives	Pantry ingredient	0.60	200
236	shado beni	Pantry ingredient	0.60	200
237	oregano	Pantry ingredient	0.60	200
238	dry	Pantry ingredient	0.60	200
239	long-grain rice	Grain or bread	0.35	300
240	scallions	Pantry ingredient	0.60	200
241	cubed fresh calabaza	Pantry ingredient	0.60	200
242	ketchup	Pantry ingredient	0.60	200
243	Yukon Gold potatoes	Produce	0.40	45
244	plus 2 teaspoons kosher salt	Pantry ingredient	0.05	0
245	thyme sprigs	Produce	0.40	45
246	plus 2 tablespoons unsalted butter	Dairy	0.85	717
247	A potato ricer	Produce	0.35	300
248	London Dry gin	Pantry ingredient	0.60	200
249	Cynar	Pantry ingredient	0.60	200
250	Fino sherry	Pantry ingredient	0.60	200
251	Orange twist	Produce	0.40	45
252	to garnish	Pantry ingredient	0.60	200
253	graham cracker crumbs	Meat or poultry	1.75	220
254	firmly packed light brown sugar	Pantry ingredient	0.35	380
255	Creole Cream Cheese	Dairy	1.45	350
256	vanilla bean paste	Pantry ingredient	0.60	200
257	Ingredient Info: You can substitute 1 cup sour cream mixed with 1/4 cup buttermilk for the 1⅓ cup...	Dairy	0.85	717
258	peeled	Pantry ingredient	0.60	200
259	lemon zest	Produce	0.40	45
260	vanilla extract	Pantry ingredient	0.60	200
261	skim milk	Dairy	0.65	160
262	buttermilk	Dairy	0.85	717
263	rennet tablet	Pantry ingredient	0.60	200
264	nonfat dry milk powder	Dairy	0.65	160
265	baking powder	Pantry ingredient	0.60	200
266	vegetable shortening	Pantry ingredient	0.60	200
267	or vegan butter	Dairy	0.85	717
268	room temperature	Pantry ingredient	0.60	200
269	cayenne	Pantry ingredient	0.60	200
270	Garnishes: paprika and chopped fresh chives	Pantry ingredient	1.00	280
271	Pastry bag fitted with 1/2-inch star tip	Pantry ingredient	0.60	200
272	green	Pantry ingredient	0.60	200
273	Indian	Pantry ingredient	0.60	200
274	coconut vinegar	Pantry ingredient	0.60	200
275	black mustard seeds	Pantry ingredient	0.60	200
276	Fried Onions for garnish	Produce	0.40	45
277	Basmati Rice to serve	Grain or bread	0.35	300
278	piloncillo	Pantry ingredient	0.60	200
279	canela	Pantry ingredient	0.60	200
280	allspice berries	Pantry ingredient	1.00	280
281	wide strips orange zest	Produce	0.40	45
282	cold-brew coffee	Pantry ingredient	0.60	200
283	Unsweetened coconut milk	Dairy	0.65	160
284	pumpkin purée	Pantry ingredient	0.60	200
285	nutmeg	Pantry ingredient	1.00	280
286	apple cider	Produce	0.40	45
287	Powdered sugar	Pantry ingredient	0.35	380
288	chicken legs	Meat or poultry	1.75	220
289	fennel bulbs	Pantry ingredient	0.60	200
290	Red Flame	Pantry ingredient	0.60	200
291	Calabrian chile paste	Pantry ingredient	0.60	200
292	sharp Cheddar	Pantry ingredient	0.60	200
293	dry bread crumbs	Grain or bread	0.35	300
294	salmon fillet	Seafood	2.25	150
295	Greek yogurt	Dairy	0.65	160
296	garlic granules	Produce	0.40	45
297	heaped tablespoon rose harissa	Pantry ingredient	0.60	200
298	paprika	Pantry ingredient	1.00	280
299	zest of 1 unwaxed lime and a good squeeze of juice	Produce	0.40	45
300	Generous amount of Maldon sea salt flakes and freshly ground black pepper	Pantry ingredient	0.05	0
301	Tortilla wraps	Pantry ingredient	0.60	200
302	tomatoes	Produce	0.40	45
303	warm water	Pantry ingredient	0.10	10
304	instant yeast	Pantry ingredient	0.60	200
305	bread flour	Grain or bread	0.35	300
306	Morton kosher salt	Pantry ingredient	0.05	0
307	white vinegar	Pantry ingredient	0.60	200
308	One 2-pound boneless pork butt	Meat or poultry	1.75	220
309	beef	Meat or poultry	1.75	220
310	celery stalks	Produce	0.40	45
311	head of green cabbage	Produce	0.40	45
312	Idaho potatoes	Produce	0.40	45
313	One 15-ounce can lima beans	Pantry ingredient	0.60	200
314	red snapper fillets	Seafood	2.25	150
315	okra salt	Pantry ingredient	0.05	0
316	Alligator pepper	Pantry ingredient	1.00	280
317	cubeb pepper	Pantry ingredient	1.00	280
318	bird chiles	Pantry ingredient	0.60	200
319	puna	Pantry ingredient	0.60	200
320	coconut sugar	Pantry ingredient	0.35	380
321	chile powder	Pantry ingredient	0.60	200
322	Drunk Apricot Shito	Pantry ingredient	0.60	200
323	A spice mill	Pantry ingredient	1.00	280
324	apricots	Pantry ingredient	0.60	200
325	dark rum	Pantry ingredient	0.60	200
326	plus 1 tsp. coconut sugar	Pantry ingredient	0.35	380
327	grains of selim pods	Pantry ingredient	0.60	200
328	peanut oil	Nuts or seeds	0.65	884
329	prawn	Seafood	2.25	150
330	tomato purée	Produce	0.40	45
331	Scotch bonnet	Pantry ingredient	0.60	200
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
174	2
174	9
179	6
183	9
188	1
190	2
190	6
198	2
198	3
200	4
204	1
246	2
253	1
255	2
257	2
261	2
262	2
264	2
292	2
293	1
294	7
295	2
305	1
328	5
329	8
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (user_id, name, email, username, password_hash, created_at) FROM stdin;
1	Alice Nguyen	alice.nguyen@example.test	alice_nguyen	$2b$12$QE6VJDglmJk.rf2pAtx28uDRD5370X34OpJM9R1ymZKNgQfnxJys6	2026-11-30 18:51:14.983153-08
2	Mateo Rivera	mateo.rivera@example.test	mateo_rivera	$2b$12$L5.rKQhF42F8kejzClfpC.2oihTqCxylm54/ltx9.3QcxpOxGBjHm	2026-11-30 18:51:14.983153-08
3	Priya Shah	priya.shah@example.test	priya_shah	$2b$12$95HRwGX3wZaUtnmzqLyySu.BKstt6jU4YWvhkliA25EXOVZPd8Uty	2026-11-30 18:51:14.983153-08
4	Daniel Kim	daniel.kim@example.test	daniel_kim	$2b$12$Vf.F6gIuOlQvWApokVdpveHMFw8nJK2THJ3PWombUEGodtYdB91C6	2026-11-30 18:51:14.983153-08
5	Sofia Martinez	sofia.martinez@example.test	sofia_martinez	$2b$12$tUNJgbBM/4ARYnQNe6EpM.nKwMURLKakhpgpSW3DvYf72nAJVllqW	2026-11-30 18:51:14.983153-08
6	Jordan Brooks	jordan.brooks@example.test	jordan_brooks	$2b$12$e.nwtJbatwUYvtIkN/aTJuUgisj/Gpir2DfIDPggwDer8NEgVScGC	2026-11-30 18:51:14.983153-08
7	Amina Hassan	amina.hassan@example.test	amina_hassan	$2b$12$mvSqEQ9RZUaSpHH0xj4my.IqVtohWz0NuHRjTXQOi8Ms9eFa6XngC	2026-11-30 18:51:14.983153-08
8	Ethan Chen	ethan.chen@example.test	ethan_chen	$2b$12$9miSlW5m.tNAuxuA2R0n0uL8nWJGT9sACSk49qlKCmIUKrrNUbvDe	2026-11-30 18:51:14.983153-08
9	Olivia Patel	olivia.patel@example.test	olivia_patel	$2b$12$6Qjkkhnrvs53hmLkT8JCM..oA0yHw0hq01bSYaGdM0Pwr2sYCruc.	2026-11-30 18:51:14.983153-08
10	Noah Thompson	noah.thompson@example.test	noah_thompson	$2b$12$qO8rtgIOTWGM.Ugp9BilpuYtxy3hoJeVgdfMJkaMQoNPj0wzBNOdW	2026-11-30 18:51:14.983153-08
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
31	Trinidad Curry Powder	A trinidadian recipe featuring Trinidad Curry Powder.	Break open the cardamom pods, remove the seeds, and discard the pods.\nPlace the cardamom seeds, coriander, seeds, cumin seeds, mustard seeds, fenugreek seeds, and curry leaves in a heavy frying pan and toast, swirling for about 5 minutes, until the spices begin to release their aromas.\nPlace the toasted spices in a food processor or spice grinder and add the peppercorns and cloves. Grind the mixture to a find powder. Stir in the turmeric.\nStore in an airtight container. If stored properly, curry powder will keep for at least two months.	00:45:00	8	Trinidadian	Easy
32	Shrimp Creole	A creole recipe featuring Shrimp Creole.	In a large heavy kettle cook garlic, onions, celery, and bell peppers in oil over moderately low heat, stirring occasionally, until softened. Add all remaining ingredients except shrimp and simmer, uncovered, 30 minutes, or until thickened. Stir in shrimp and cook, covered, over moderately high heat, stirring occasionally, until shrimp are cooked through, about 5 minutes.\nServe shrimp and sauce over coked rice.	00:50:00	4	Creole	Medium
33	Green Seasoning	A american recipe featuring Green Seasoning.	Process all the ingredients in a food processor until the mixture forms a thick paste. (Alternatively, process in a blender with 2 Tbsp. vinegar.)\nUse immediately, or store in a tightly sealed glass jar in the refrigerator for up to 1 week.	00:30:00	8	American	Easy
34	Chicken Pelau	A trinidadian recipe featuring Chicken Pelau.	If using dried peas, soak them overnight in 3 cups of water. Drain. Bring 3 fresh cups of water to a boil in a saucepan and add the peas. Simmer for 15 minutes, or until cooked almost completely through. Drain and set aside. If using canned beans, drain, rinse with cold water, drain again, and set aside. Wash the rice by placing it in a colander or fine-mesh sieve and running cold water over it until the water runs clear, about 1 minute. Drain well and set aside.\nHeat the oil over medium heat in a Dutch oven or other heavy, deep pot. Add the sugar and swirl in the pot, stirring constantly; allow it to caramelize to a dark brown color. Add the chicken and stir well to coat. Add the onion and garlic and cook for 1 to 2 minutes, stirring constantly.\nStir in 2 cups of water, the coconut milk, bay leaf, Green Seasoning, parsley, thyme, carrots, and scallions. Season with salt. Reduce the heat to medium-low, cover, and simmer for 10 minutes.\nStir the rice, squash, peas, hot pepper, ketchup, and butter into the chicken. Cover and cook for 20 minutes, or until the peas and vegetables are tender. Remove lid and fluff the rice. The rice should be moist but not sticky. Remove bay leaf, thyme sprig, and hot pepper.\nNote: Pigeon peas are traditional in this dish, but pinto beans or black-eyes peas also work well because, like pigeon peas, they hold their shape well after cooking. Brown sugar is preferable for deeper flavor and color. Chicken is the most common meat in pelau, but cuts of stew beef or lamb work just as well. If using meat, up the cooking time before adding the rice to 40 minutes to allow the meat to get tender. In Tobago, pelau is often made with crab. West Indian pumpkin (also called calabaza) is ideal for this recipe, although the pie or "cheese" pumpkin common in the U.S., if in season, makes a very good substitute. Butternut squash will also work, although it will be slightly less sweet.	01:35:00	4	Trinidadian	Hard
35	Our Favorite Creamy Mashed Potatoes	A american recipe featuring Our Favorite Creamy Mashed Potatoes.	Cover potatoes, garlic, and 1 Tbsp. salt with cold water in a large pot. Bring to a low boil, then reduce heat and simmer (do not boil) until potatoes are very tender when pierced with the tip of a paring knife but not falling apart, 20–25 minutes.\nMeanwhile, heat milk, thyme, and 3/4 cup butter in a small pot over medium, stirring, until butter is melted. Remove from heat; set aside.\nDrain potatoes and garlic; return to pot. Toss over low heat until moisture evaporates, 1–2 minutes. Using potato ricer or food mill, immediately press potatoes and garlic into a large bowl (do not let cool).\nDiscard thyme from milk mixture and gradually stir into potatoes, reserving about 1/2 cup if you plan to make in advance (see Do Ahead). Season with 2 tsp. salt and 3/4 tsp. pepper. Fold in sour cream and stir with a spoon until incorporated and very smooth (do not overmix or potatoes will become gummy). Taste and adjust seasonings. Serve topped with remaining 2 Tbsp. butter and more pepper.\nMashed potatoes can be made 2 hours ahead; cover and store at room temperature. Or chill, covered, up to 8 hours; reheat over medium with reserved 1/2 cup milk mixture.	03:00:00	8	American	Hard
36	Remember the Alimony	A american recipe featuring Remember the Alimony.	Combine all the ingredients in a chilled rocks glass. Add one large ice cube and stir for 10 seconds. Garnish with an orange twist.	00:10:00	2	American	Easy
37	Creole Cream Cheesecake With Caramel-Apple Topping	A creole recipe featuring Creole Cream Cheesecake With Caramel-Apple Topping.	Make the crust. Preheat the oven to 375°F. In a medium bowl, stir together the graham cracker crumbs, granulated sugar, brown sugar, salt, and butter to combine. Pat the mixture into a 10-inch springform pan, pressing the crumbs firmly in an even layer on the bottom and making sure they come at least halfway up the side of the pan. Bake for 7 to 10 minutes, until the crust is fragrant, dry, and toasty. Let cool, then wrap the entire outside of the pan tightly in two layers of foil, all the way to the top.\nIn the bowl of a stand mixer fitted with the paddle attachment or in a large bowl using a handheld mixer, cream the plain cream cheese and sugar on medium-high speed for about 4 minutes, until incredibly smooth and light. Stop the mixer and scrape down the bottom and sides of the bowl with a rubber spatula. Add the Creole Cream Cheese and vanilla paste and beat on medium-high speed for about 2 minutes, scraping down the bowl once more. Decrease the speed to medium and beat in the eggs, one at a time, incorporating each one before adding the next. Mix just until the batter is smooth and uniform. Continuing to mix past that point, even though the batter won’t look different, only incorporates extra air, which will cause the cheesecake to bubble excessively and the surface to crack as that air tries to escape during the baking process.\nDecrease the oven temperature to 350°F. Pour the batter into the prepared crust and tap the pan gently on the counter a few times to remove any large air bubbles. Place the springform pan in a large baking or roasting pan (just big enough for the springform pan to fit in) and set the pan on the middle rack in the oven. Fill the pan with enough hot water to reach the rim of the springform pan. Bake for about 1 hour, or until the sides of the custard are set and the middle is still just slightly wobbly. Generally, if the entirety of the custard is fully set, your cheesecake is overbaked. Don’t panic—it’ll still be delicious, and you’ll do better next time!\nLet the cheesecake cool in the water until it is about room temperature. (You don’t want to have to try to grab the pan out of hot water if you can help it.) However, if you’re worried that your cheesecake might be slightly overbaked, you’ll want to pull it out rather quickly, and let it cool at room temperature. Refrigerate for at least 3 hours before slicing. The cake can be refrigerated, covered, for up to 4 days.\nIn a large heavy-bottomed sauté pan, heat the butter until melted. Stir in the granulated sugar, brown sugar, and honey and let cook until bubbling. Add the apples and toss to coat. Stir in the lemon zest, lemon juice, salt, cinnamon, cardamom, and ginger; stir to combine. Cook for about 4 minutes, or until the apples just start to soften. Remove from the heat, stir in the vanilla, and transfer to a bowl to cool completely before use. The filling can be made up to 3 days ahead of time and stored in an airtight container in the refrigerator.	03:00:00	8	Creole	Hard
38	Creole Cream Cheese	A creole recipe featuring Creole Cream Cheese.	In a large heavy-bottomed saucepot over medium heat with a kitchen thermometer attached to the rim, warm the milk and buttermilk to 85°F. Add one-quarter of the rennet tablet and transfer the mixture to a plastic container or bowl. Cover with plastic wrap and then poke a few holes in the plastic to allow the steam to escape. Let stand at room temperature in a cool spot in your house for 48 hours.\nUse a slotted spoon to transfer the solids to a double layer of cheesecloth set over a bowl and discard the liquid. Wrap the solids in the cheesecloth and hang it over the bowl (to catch the whey) in the refrigerator for 24 hours.\nDiscard the whey. Pack the cheese into an airtight plastic container and store in the refrigerator for up to 1 week.	03:00:00	8	Creole	Hard
39	Buss Up Shut (Paratha Roti)	A trinidadian recipe featuring Buss Up Shut (Paratha Roti).	Whisk milk powder, baking powder, granulated sugar, and 2 cups (240 g) flour in a large shallow bowl. Add about a fourth of ¾ cup warm water (110°) and mix in a wide circular motion with your fingers to gently combine (do not knead). As mixture becomes dry, add more of the water, little by little, and keep mixing gently until a shaggy dough forms; it should be soft and sticky, without dry spots. (Depending on the humidity, you may not need all of the water.)\nDrizzle 1 Tbsp. oil over dough and gently press with your knuckles so that the top of dough is covered with oil. Cover bowl with a damp kitchen towel or plastic wrap and let rest in a warm spot 15 minutes.\nMeanwhile, mix shortening and ghee in a small bowl until smooth.\nTurn out dough onto a lightly floured surface. Flour your hands and gently fold dough over on itself once or twice, then roll into a fat cylinder. Working quickly, without handling the dough too much, divide dough into four equal pieces and gently form each piece into a ball. Cover balls with a damp kitchen towel or plastic wrap and let rest 10 minutes.\nRoll out a dough ball on a lightly floured surface into a 5-6"–diameter round. Brush with a quarter of shortening mixture and sprinkle evenly with flour. Cut a slit halfway across the dough, from the center to the edge. Starting on one side of slit, fold cut edge of dough at about a ¾" interval. Continue folding process until you reach the other side of the slit and have formed a cone. Pinch together edges at wide end of cone to seal, then bring both point ends together at the top and gently push in toward center of cone to create a dimple (you don’t need to push in too far). Push point at narrow end of cone in toward the center. You should now have a ball with a dimple on each end. Transfer to a lightly floured surface and repeat with remaining balls of dough. Cover balls with a damp kitchen towel or plastic wrap and let rest 20 minutes.\nHeat a tawa or griddle over medium until a drop of water immediately sizzles on surface, about 2 minutes.\nMeanwhile, place a ball of dough on a dimpled side on a lightly floured surface. Gently flatten into a round with your hands, turning once if desired, then roll, rotating often, to a ⅛"-thick round, about 10–12".\nBrush tawa with a thin layer of oil. Cook roti until it begins to bubble slightly across the surface, about 20 seconds. Brush surface of roti with oil and continue to cook until bubbles across surface increase and roti is stiff enough on bottom side to turn, about 1 minute more. Turn roti over and brush surface with oil (bubbles may deflate; that’s okay). Using a spatula, move roti around to avoid hot spots and ensure even cooking, pressing on edges and uncooked spots to increase contact with pan. Continue to cook, turning every 30 seconds or so, until cooked through and both sides are speckled with golden brown spots, 1–2 minutes more. Using 2 spatulas, push opposite edges of roti toward the center. Smack down on the bunched roti with the ends of the spatulas to break up and flake, then turn roti over. Repeat process, scrunching and smacking roti from different directions, until flaky and lightly shredded. Transfer to a clean kitchen towel set inside a bowl or basket and wrap up to keep warm. Repeat with remaining dough balls and more oil, adding finished roti to bowl and covering tightly with towel as you go.	01:25:00	8	Trinidadian	Hard
40	Best Deviled Eggs	A american recipe featuring Best Deviled Eggs.	Cover eggs with cold water by 1 1/2 inches in a 3-quart heavy saucepan and bring to a rolling boil, partially covered. Reduce heat to low and cook eggs, covered completely, 30 seconds. Remove from heat and let stand, covered, 15 minutes. Transfer eggs with a slotted spoon to a bowl of ice and cold water to stop cooking and let stand 5 minutes.\nPeel eggs and halve lengthwise. Carefully remove yolks and mash in a bowl with a fork. Add mayonnaise, mustard, and cayenne and stir with fork until smooth, then season with salt and pepper. Fill pastry bag with yolk mixture and pipe into egg whites.	00:40:00	4	American	Easy
41	Mango Curry	A indian recipe featuring Mango Curry.	In a bowl, combine mangoes, shallots, green chiles, ginger, garlic, vinegar, and salt and mix well. Set aside for 2 hours.\nIn a large saucepan, combine mango mixture and coconut milk and bring to a boil. Reduce heat and simmer for 5 minutes, or until mangoes are softened.\nHave a splash guard and measured spices nearby. Heat oil in a small frying pan over medium-high heat until nearly smoking. Immediately reduce heat to medium. (You can test the heat of the oil by dropping in a couple of seeds. The oil is at the correct temperature when the seeds crackle, but do not burn.) Add mustard seeds and temper for a few seconds, until they stop popping. (Cover with the splash guard, if needed.) Add red chiles and curry leaves and cook for 15–20 seconds. Add the tempered spice mixture to the saucepan and stir to combine.\nGarnish with fried onions (if using). Serve with rice.\nTempering is a traditional method of extracting optimal flavor from Indian spices, and it is a skill learned with practice! Reducing the heat a little before adding the spices prevents the spices from burning and adding a bitterness to your dish. If they do burn, simply start again with fresh spices.	02:00:00	4	Indian	Hard
42	Iced Café de Olla	A mexican recipe featuring Iced Café de Olla.	Bring piloncillo, canela, cardamom, allspice, peppercorns, salt, and 1 cup water to a boil in a small saucepan. Reduce heat, cover, and simmer 15 minutes. Add orange zest; let cool.\nStrain spiced syrup through a fine-mesh sieve into a measuring glass; discard spices. (You should have about 1 cup.)\nTo make 1 drink, pour 1 cup cold-brew coffee into an ice-filled glass. Stir in 2–3 Tbsp. spiced syrup; top with 2–3 Tbsp. coconut milk.\nDo Ahead: Syrup can be made 1 week ahead. Cover and chill.	00:10:00	2	Mexican	Easy
43	Pumpkin Dutch Baby With Pumpkin Butter	A american recipe featuring Pumpkin Dutch Baby With Pumpkin Butter.	Place an 8-inch ovenproof skillet or cast-iron pan in the oven and preheat to 425°.\nOnce the oven reaches temperature, blend 3 large eggs in a blender until well combined and frothy, 1 minute. Add ¼ cup of the pumpkin purée, then 1 cup milk, and then 1 Tbsp. of the butter, blending for 30 seconds after each addition. Add 1 cup all-purpose flour, ¼ tsp. allspice, ¼ tsp. ground ginger, ¼ tsp. nutmeg, ½ tsp. salt, and 1 tsp. of the cinnamon in one addition. Blend again until combined and frothy, 1 minute (scraping down the sides of the blender if necessary).\nPull the hot pan from the oven and add the remaining 2 Tbsp. butter, swirling the pan so it melts evenly across the bottom (it will bubble and brown). Once the butter is melted, immediately pour in the Dutch baby batter and return to the oven. Bake until golden brown and slightly puffed, 20 minutes.\nWhile the Dutch baby bakes, combine ½ cup apple cider, 3 Tbsp. maple syrup, the remaining ½ tsp. cinnamon, a pinch of salt, and the rest of the can of pumpkin purée (about 1 ¼ cups) in a small saucepan. Cook over medium-high heat until the mixture starts to bubble, then reduce to medium and cook, stirring frequently and scraping down the sides of the pot with a spatula, until dark and thickened with no raw pumpkin flavor remaining, 20 to 25 minutes. Slice the Dutch baby (it will start to sink as soon as you take it out of the oven) and serve with the pumpkin butter and powdered sugar.	01:15:00	4	American	Hard
44	Braised Chicken Legs With Grapes and Fennel	A american recipe featuring Braised Chicken Legs With Grapes and Fennel.	Place a rack in middle of oven; preheat to 375°F. Season chicken legs all over with 3 tsp. salt.\nSwirl 1 Tbsp. oil in a large Dutch oven or other heavy pot to coat and heat over medium-high. Place 2 chicken legs, skin side down, in pot, making sure skin is in direct contact with pan. Cook, undisturbed, until dark golden, about 5 minutes. Turn over and cook until golden on other side, about 2 minutes. Transfer to a large plate. Repeat with remaining 2 chicken legs; reserve pot.\nMeanwhile, working one at a time, stand a bulb, root end down, on a cutting board and slice off a short end to create a flat surface. Turn cut side down and slice ½" thick, starting from the top end of bulb so the root end can hold the layers in place while you slice. Discard last ¼" (root end) of each bulb and pop out and discard tougher center from slices. Transfer fennel to a large bowl and add half of the grapes, ½ tsp. salt, and remaining 1 Tbsp. oil; toss to coat. Set aside.\nReduce heat to medium and combine broth, honey, chile paste, and remaining 1 tsp. salt in reserved pot. Stir to combine and dissolve salt. Place remaining grapes in pot and arrange chicken legs, skin side up and overlapping if needed, over grapes. Top with dressed fennel and grapes. (Don’t worry if it looks crowded: Fennel will soften as it cooks.)\nTransfer pot, uncovered, to oven and roast until fennel is slightly softened, with some crispy, caramelized edges, grapes on top are swollen and browned in spots, and chicken is cooked through, 30–40 minutes. Let cool 5 minutes.\nUsing a slotted spoon or tongs, transfer grapes and fennel to a bowl and chicken to a platter. Place pot over medium-high heat and bring braising liquid to a simmer. Cook until reduced by half (you should have about 1 cup liquid), 8–10 minutes. Remove from heat and stir in vinegar and fennel fronds.\nSpoon sauce over chicken and serve with fennel and grapes alongside.	01:15:00	4	American	Hard
45	Old-Fashioned Scalloped Potatoes	A american recipe featuring Old-Fashioned Scalloped Potatoes.	Preheat oven to 400°. In a skillet, cook the onion and 2 tablespoons of the butter over moderately low heat, stirring, until it is very soft. In a heavy saucepan, melt 6 tablespoons of the remaining butter over moderately low heat, whisk in the flour, and cook the roux, whisking, for 3 minutes. Add the milk, scalded, in a stream, whisking, and bring the sauce to a boil. Simmer the sauce, whisking, for 1 minute and add salt and pepper to taste.\nPeel the potatoes and slice them ⅛-inch thick. Spread about one third of the sauce in the bottom of a well-buttered 3-quart gratin dish at least 2 ½-inches deep, cover it with a layer of potato slices, overlapping the slices slightly, and cover the potatoes with one third of the onions. Sprinkle the onions with one third of the Cheddar and continue to layer the remaining sauce, potatoes, onions, and Cheddar in the same manner. Sprinkle the top with bread crumbs, and dot it with the remaining 1 tablespoon butter, cut into bits.\nBake the mixture, covered with foil, in the middle of preheated oven for 20 minutes. Remove the foil and bake the potato mixture for 35 minutes more, or until the top is golden and the potatoes are tender.	00:45:00	4	American	Medium
46	Yogurt and Spice Roasted Salmon	A american recipe featuring Yogurt and Spice Roasted Salmon.	Preheat your oven to its highest setting (with fan if it has one). Line a baking tray with baking paper.\nMix all the marinade ingredients together in a mixing bowl. Add the salmon and turn until well coated in the marinade.\nSpread the salmon out on the prepared baking tray and roast for 10 minutes until cooked through. Remove from the oven and serve immediately with tortilla wraps, tomatoes, finely sliced onion, coriander leaves and Greek yogurt.	00:50:00	4	American	Medium
47	Pita	A american recipe featuring Pita.	Combine the water and yeast in a large mixing bowl (if you have a stand mixer, use that bowl) and let sit for 5 minutes.\nReserve ½ cup (60 grams) bread flour and add the remaining 4 cups to the mixing bowl along with the canola oil.\nIf you have a stand mixer, fit it with the dough hook and knead the mixture on low speed for about 3 minutes, until a sticky but cohesive dough starts to form. Pause occasionally to scrape down the bowl if the flour is clinging to the sides and bottom or climbing up the hook. If you’re making the dough without a stand mixer, mix it with a wooden spoon. In either case, loosely cover the bowl with plastic wrap or a dish towel and let rest for 30 minutes.\nWith your stand mixer on low or while stirring by hand in the mixing bowl, add the salt and, over the course of 2 or 3 minutes, add the remaining ½ cup flour, 2 tablespoons at a time. The dough should be more tense; it will feel soft but tacky, although it will pull from the sides of the bowl.\nFlour your hands generously and use them to pull the dough onto a clean, unfloured work surface. Cup your hands around the dough, rolling it in short, circular strokes and using the sides of your hands to nudge it into a relatively smooth ball.\nLightly wipe the inside of a large bowl with canola oil and place the dough inside, flipping it once or twice to coat. Loosely cover the bowl and let the dough rise at a warm room temperature for 1 hour.\nAfter 1 hour, the dough will be stretchy but very soft. Leaving it inside the bowl, stretch opposite sides of the dough over the center. Rotate the bowl a quarter- turn and stretch the dough in the same way, then flip the whole mound of dough upside down and cover again. Let rise for 1 hour.\nRepeat this series of folds one more time, allow it to rise at room temperature for 1 hour, then tightly cover the bowl and refrigerate overnight or up to 2 days. The longer the dough is refrigerated, the more flavor it will have. After this rise, it’s ready to be shaped; bear in mind that, once it’s shaped, it will need more time for a final rise, so plan ahead.\nWipe a bit of canola oil on a large baking sheet. Dump the dough onto a clean, dry counter, and use a bench scraper or sharp knife to cut it into eight equal pieces; make clean, decisive cuts rather than use a sawing motion, so you don’t deflate all the air inside.\nLightly flour your hands and place one palm directly over the dough ball, with all your fingertips touching the counter to make a sort of “cage” around the dough. Roll it in brisk, small circles on the countertop so it tightens itself into a smoother, more taut ball.\nSpace the rounds of dough a few inches apart, seam side down, on the sheet, and roll to coat them lightly in oil. Tightly cover the sheet with plastic wrap so the dough doesn’t dry out, and let them rise at room temperature for 2 to 4 more hours, until they’re pillowy.\nMeanwhile, set a baking stone on the center rack of your oven and turn on the broiler. You’re emulating a 700°F wood- burning oven, so you need to give the stone a good long while to preheat before you bake.\nWhen the dough is ready, lightly flour a work surface, and use a bench scraper or thin metal spatula to coax one piece into your palm; be sure you don’t manhandle it or you’ll force out the pockets of air that formed while it rose. Dust a little more flour on the top of the dough and onto your rolling pin.\nWith firm, even pressure, briskly roll the dough a few times along its length. Flip it upside down, rotate it a quarter- turn, and roll it the same way, keeping it as round as possible. Repeat, dusting a little extra flour as needed, until it’s about 6 inches across.\nThis next part happens fast and furiously, so make sure you have no distractions—screaming children and natural disasters will have to wait. Use tongs or a good oven mitt to pull the oven rack with the baking stone partially out. Carefully pick up the pita, drape it over your palm, and slap it down onto the stone as if you’re giving it a high- five (just be careful not to touch the hot stone!). Set a timer for 1 minute, and close the oven. Broilers vary in strength but all are quite hot, so don’t turn your back on the oven or the pita may burn. Check on it— it should puff up and build in color, with some beautiful blistered spots. If it’s still pale, close the oven and let it keep baking for 30- second intervals.\nUse tongs to flip the pita, and let it finish baking with the oven door cracked so you can watch it finish. Pull it out when the second side is as pretty as the first; this can take anywhere from 30 seconds to 2 minutes, depending on your broiler.\nBake off the rest of the dough this way; as you get the hang of it, feel free to bake two pitas at a time. Serve these hot or at room temperature.	01:30:00	8	American	Hard
48	Veselka's Famous Borscht	A ukrainian recipe featuring Veselka's Famous Borscht.	To make the “beet water,” roughly chop 2 pounds of the beets (select the smaller ones), preferably in a food processor fitted with the metal blade. Place the chopped beets in a large stockpot. Add 10 cups of water and 1 tablespoon vinegar.\nPlace the stockpot over high heat and bring to a boil, then reduce the heat to low, and simmer for 2 hours. (If it seems like the liquid is evaporating too quickly, you may need to cover the pot partially with an offset lid.) The beets should be extremely soft and the liquid bright red.\nStrain the liquid, pressing the cooked beets against the side of the strainer to extract as much liquid as possible. Discard the pulp or reserve. Set aside the beet water. You should have just about 4 cups.\nMeanwhile, place the remaining 1 pound of whole beets in a separate large stockpot. Add water to cover and bring to a boil. Reduce the heat to low, and simmer until the beets are tender-firm, about 40 minutes. When the beets are cooked, add 1 tablespoon white vinegar and set them aside to cool.\nWhen the whole cooked beets are cool enough to handle, peel them; the skins should slip off easily. Grate the peeled beets on the largest holes of a box grater or in a food processor fitted with the grating blade.\nTo make the broth, place the pork butt in a large stockpot and add the beef stock. If necessary, add a little more stock or water to cover. Add the bay leaf, allspice berries, and peppercorns. Bring to a boil, reduce the heat to low, and simmer until the meat is tender and beginning to fall apart, about 2 hours. Set the pork aside to cool. When the pork is cool enough to handle, remove it from the pot and cut the meat into ½-inch cubes. Strain the broth and discard the bay leaf, allspice berries, and peppercorns. Reserve the cubed meat and 4 cups of the broth.\nTo cook the vegetables, place the carrots and celery in a large stockpot and pour the reserved meat broth over them. Bring to a boil, reduce the heat, and simmer until the carrots and celery are just tender, about 8 minutes. Add the cabbage and potatoes and continue to cook until the potatoes and carrots are easily pierced with a pairing knife but keep their shape, 15 to 20 additional minutes. Add the lima beans and cook for 5 additional minutes, just to meld the flavors. Gradually add the remaining 7 tablespoons white vinegar, tasting between additions and stopping when the flavor is to your liking. Remove the soup from the heat and set aside.\nTo compose the soup, in a large soup pot combine the “beet water” and meat broth with the vegetables. Add the cubed pork and the grated beets. Stir to combine and bring to a simmer over low heat. Season to taste with salt and serve immediately.	02:00:00	4	Ukrainian	Hard
49	Papaya-and-Cubeb-Marinated Snapper With Baked Yam Chips	A american recipe featuring Papaya-and-Cubeb-Marinated Snapper With Baked Yam Chips.	Using a sharp chef’s knife, score skin of each fish fillet in a crosshatch pattern, making cuts about ½" apart. Season fillets on both sides with salt and alligator pepper.\nToast cubeb peppers in a dry small skillet over medium-low heat, shaking occasionally, until fragrant, about 3 minutes. Transfer to a spice mill or mortar and pestle. Let cool and coarsely grind; set aside. Coarsely chop half of papaya into 1" pieces; set remaining half aside. Coarsely chop half of cilantro (leaves and stems); set remaining cilantro aside.\nTransfer chopped papaya to a blender; add oil and blend, adding 1–2 Tbsp. water to get it going if needed, until smooth. Add chopped cilantro, onion, garlic, ginger, ground chile, ¼ tsp. salt, and reserved ground cubeb pepper. Blend mixture to a smooth paste.\nCoat fillets all over with marinade, rubbing into score marks. Place fish, skin side down, in a single layer in a large baking dish. Squeeze juice from half a lemon over. Set remaining lemon half aside for serving. Cover with plastic wrap or a lid and chill at least 2 hours and up to 12 hours.\nFill a large bowl with water. Peel yams and slice in half lengthwise, then slice in half crosswise. Cut each quarter into ½"-thick slabs. (Length of slabs will depend on yam’s size, but you’re going for something that looks like steak fries.) Add yam slices to bowl as you work to prevent oxidation. When all yams are cut, swish in water to remove excess starch, then drain. Refill bowl and repeat process until water is clear, about 2 more times. Add sugar and ½ tsp. salt and stir until dissolved; add the drained chips. (Yams, like many foods that are good for you, can be quite bitter; the sugar will help counter this.) Let soak 30 minutes.\nPlace a rack in middle of oven; preheat to 450°. Drain chips and pat dry with a clean kitchen towel. Transfer to a rimmed baking sheet and drizzle with 2 Tbsp. oil. Season with black pepper, then sprinkle with chili powder and remaining 1 tsp. salt. Toss to coat, then spread out into an even layer. Roast chips, turning halfway through, until golden brown and crisp, about 20 minutes.\nHeat broiler. Scrape off excess marinade from fish and place fillets, skin side up, on another rimmed baking sheet. Broil until browned and crisp on top and cooked through, 5–7 minutes.\nUsing a vegetable peeler, shave reserved papaya into ribbons, pick leaves from reserved cilantro stems, and cut reserved lemon half into wedges.\nTransfer fish to plates and top with papaya and cilantro. Mound yam chips next to fillets. Serve with shito and lemon wedges alongside.	03:00:00	4	American	Hard
50	Drunk Apricot Shito (Ghanaian Hot Pepper Sauce)	A ghanaian recipe featuring Drunk Apricot Shito (Ghanaian Hot Pepper Sauce).	Place apricots in a small bowl and pour in hot water to cover. Let sit 20 minutes, then drain and coarsely chop. Return apricots to same bowl and add rum; stir to coat. Chill at least 30 minutes and up to 1 day. Drain into a mesh sieve set over another small bowl or container. Reserve apricots and rum separately.\nMelt butter in a medium saucepan over medium heat. Add cinnamon, 3 Tbsp. coconut sugar, and reserved apricots. Cook, stirring occasionally, until apricots are slightly softened and coated in caramel, 6–8 minutes. Add reserved rum and cook, stirring often, until thickened and syrupy, about 5 minutes. Let cool slightly. (Just FYI: You can eat these drunk apricots right away over vanilla ice cream and be very happy.)\nToast grains of selim pods and cubeb peppers in a small skillet over medium-low heat, shaking occasionally, until fragrant, about 3 minutes. Transfer to a spice mill or mortar and pestle and let cool. Grind as well as you can. The grains of selim won’t completely break up, so cracked open but mostly whole is okay—you just want to release some of their flavor.\nHeat oil in a large Dutch oven or other heavy pot over medium. Cook white and red onions, stirring occasionally, until softened and just starting brown, 20–25 minutes. Stir in ground grains of selim and cubeb pepper, garlic, ginger, and remaining 1 tsp. coconut sugar. Cook, stirring occasionally, 5 minutes. Add red pepper flakes, rosemary, thyme, prawn powder, and 1 tsp. salt to pot and cook, stirring occasionally, about 2 minutes. Add drunk apricots along with any syrup and cook, stirring often, about 2 minutes.\nAdd tomato purée to pot and cook, stirring occasionally, 4 minutes, then stir in chile powder. Add broth and fresh chile. Cover pot and cook, stirring occasionally to prevent sticking, until a loose dark brown paste forms, 30–40 minutes. The oil will rise to the surface when the sauce is ready. Remove from heat; taste and season with more salt if needed. If you like texture, leave as is, or blend with an immersion blender (or let it cool slightly and blend it in a blender) to make it smooth. Let cool completely.\nSpoon shito into jars or an airtight container with at least a ¼" layer of oil on top.\nDo ahead: Shito can made 1 week ahead. Cover and chill.\nNote: The amount of chile described in this recipe is what I would classify as pretty hot—some West Africans might call this medium hot, some very hot. Folks familiar with heat will enjoy this, but if you don’t like super-jacked heat you should probably err on the lower end of the range. West African pantry staples can be found at Zoe's Ghana Kitchen.	01:55:00	4	Ghanaian	Hard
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
5	46	1.00	garnish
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
7	55	1.00	as listed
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
9	74	1.00	as listed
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
10	82	1.00	as listed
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
14	113	1.00	as listed
14	114	1.00	as listed
15	115	1.50	lb
15	2	1.00	to taste
15	6	3.00	tbsp
15	116	2.00	each
15	117	1.00	as listed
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
16	125	2.50	tsp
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
17	139	1.00	as listed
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
19	148	8.00	oz
19	6	5.00	tbsp
19	38	0.75	cup
19	36	2.00	each
19	9	0.50	tsp
19	149	0.25	tsp
19	22	8.00	sprigs
19	150	8.00	each
19	111	3.50	oz
19	151	1.00	each
19	74	1.00	as listed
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
21	169	1.00	clove
21	170	1.00	each
21	57	1.50	tsp
21	171	1.00	cup
21	172	1.00	as listed
21	173	3.00	cup
21	12	1.00	as listed
21	174	1.00	as listed
21	93	6.00	each
21	14	2.00	tbsp
21	175	2.00	tbsp
21	176	2.00	each
22	103	1.00	each
22	12	2.00	tbsp
22	177	1.00	tbsp
22	178	1.00	tsp
22	172	1.00	as listed
22	179	0.25	cup
22	180	2.00	cup
22	181	0.50	cup
22	182	60.00	g
22	183	0.50	cup
22	44	0.67	cup
22	105	1.00	cup
22	169	1.00	clove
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
23	191	1.00	as listed
24	25	2.00	qt
24	192	1.00	as listed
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
25	198	4.00	each
25	191	1.00	as listed
26	116	4.50	each
26	199	1.00	tbsp
26	2	1.00	tsp
27	12	2.00	tbsp
27	15	3.00	tbsp
27	177	2.00	tsp
27	200	1.00	tsp
27	201	1.00	each
27	65	1.00	each
27	36	2.00	each
27	202	4.00	cup
27	2	1.00	to taste
27	203	1.00	each
27	204	4.00	each
27	205	1.00	as listed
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
29	169	2.00	clove
29	212	1.00	each
29	213	0.25	tsp
29	214	1.00	as listed
29	71	1.00	tbsp
29	215	1.00	as listed
29	191	1.00	as listed
30	1	1.00	each
30	216	1.00	tbsp
30	217	2.00	tbsp
30	213	1.00	tsp
30	218	1.00	each
30	169	2.00	clove
30	219	0.25	cup
30	211	2.00	tbsp
30	76	1.00	each
30	220	1.00	cup
30	215	1.00	as listed
30	191	1.00	as listed
31	221	6.00	each
31	222	1.00	cup
31	80	0.25	cup
31	223	1.00	tbsp
31	224	1.00	tbsp
31	225	12.50	each
31	226	0.25	cup
31	227	6.00	each
31	228	0.33	cup
32	36	3.00	each
32	34	2.00	each
32	35	1.00	cup
32	229	1.00	each
32	230	0.50	each
32	12	2.00	tbsp
32	18	2.00	cup
32	231	1.00	each
32	232	1.00	each
32	77	1.00	tsp
32	2	1.00	tsp
32	9	0.50	tsp
32	129	1.50	lb
32	233	1.00	as listed
32	234	1.00	as listed
33	235	3.00	tbsp
33	236	1.00	tbsp
33	22	2.00	tbsp
33	237	1.00	tbsp
33	23	1.00	tbsp
33	169	4.00	clove
34	238	1.00	cup
34	239	2.00	cup
34	211	3.00	tbsp
34	155	0.75	cup
34	1	1.00	each
34	76	1.00	each
34	169	1.00	clove
34	209	1.00	cup
34	232	1.00	each
34	217	2.00	tsp
34	23	0.50	cup
34	22	1.00	sprig
34	93	2.00	each
34	240	5.00	each
34	2	1.00	to taste
34	241	2.00	cup
34	218	1.00	each
34	242	0.50	cup
34	6	1.00	tbsp
35	243	4.00	lb
35	36	6.00	each
35	244	1.00	tbsp
35	25	1.25	cup
35	245	4.00	each
35	246	0.75	cup
35	9	0.75	tsp
35	106	0.50	cup
35	247	1.00	as listed
36	248	0.75	oz
36	249	1.50	oz
36	250	1.50	oz
36	251	1.00	as listed
36	252	1.00	as listed
37	253	2.00	cup
37	56	93.00	tsp
37	254	21.00	tsp
37	2	1.00	tsp
37	6	35.25	tsp
37	87	2.00	lb
37	255	1.33	cup
37	256	1.00	tsp
37	37	2.00	each
37	257	1.00	as listed
37	175	1.50	tbsp
37	258	4.00	cup
37	259	1.50	tsp
37	44	1.00	tbsp
37	100	0.75	tsp
37	187	0.33	tsp
37	65	0.33	tsp
37	260	1.00	tsp
38	261	2.00	qt
38	262	0.25	cup
38	263	1.00	each
39	264	2.25	tsp
39	265	2.00	tsp
39	56	2.00	tsp
39	16	2.00	cup
39	134	1.00	tbsp
39	266	2.00	tbsp
39	67	1.00	tbsp
39	6	1.00	as listed
39	267	1.00	as listed
39	268	1.00	as listed
40	37	6.00	each
40	88	0.25	cup
40	108	1.00	tsp
40	269	0.13	tsp
40	270	1.00	as listed
40	271	1.00	as listed
41	272	2.00	each
41	66	4.00	each
41	273	4.00	each
41	65	1.00	each
41	169	3.00	clove
41	274	3.00	tbsp
41	2	1.50	tsp
41	209	3.00	cup
41	206	1.00	tbsp
41	275	1.50	tsp
41	176	4.00	each
41	225	20.00	each
41	276	1.00	as listed
41	277	1.00	as listed
42	278	0.75	cup
42	279	1.00	each
42	221	5.00	each
42	280	5.00	each
42	226	1.00	tsp
42	2	1.00	pinch
42	281	3.00	each
42	282	6.50	cup
42	283	1.00	as listed
43	37	3.00	each
43	284	1.00	each
43	25	1.00	cup
43	6	3.00	tbsp
43	16	1.00	cup
43	100	1.50	tsp
43	7	0.25	tsp
43	65	0.25	tsp
43	285	0.25	tsp
43	2	1.00	to taste
43	286	0.50	cup
43	94	3.00	tbsp
43	287	1.00	as listed
43	191	1.00	as listed
44	288	4.00	each
44	2	4.50	tsp
44	12	2.00	tbsp
44	289	2.00	each
44	290	1.00	lb
44	18	1.00	cup
44	175	0.25	cup
44	291	4.00	tsp
44	197	1.00	tbsp
45	76	2.00	cup
45	6	9.00	tbsp
45	16	6.00	tbsp
45	25	3.50	cup
45	101	2.50	lb
45	292	1.50	cup
45	293	0.33	cup
46	294	500.00	g
46	295	4.00	tbsp + to taste
46	296	1.00	tbsp
46	297	1.00	each
46	57	1.00	tsp
46	298	1.00	tsp
46	299	1.00	as listed
46	12	1.00	tsp
46	300	1.00	as listed
46	301	1.00	as listed
46	302	1.00	as listed
46	76	1.00	as listed
46	171	1.00	as listed
47	303	1.50	cup
47	304	1.00	tsp
47	305	4.50	cup
47	211	2.00	tbsp
47	306	3.50	tsp
48	158	3.00	lb
48	307	9.00	tbsp
48	308	1.00	as listed
48	309	8.00	cup
48	232	1.00	each
48	280	1.00	tsp
48	226	1.00	tbsp
48	93	3.00	each
48	310	3.00	each
48	311	1.00	each
48	312	2.00	each
48	313	1.00	as listed
48	2	1.00	to taste
49	314	4.00	each
49	315	0.25	tsp
49	316	1.00	as listed
49	317	0.50	tsp
49	272	0.50	each
49	71	1.00	each
49	12	5.00	tbsp
49	13	1.00	each
49	84	1.00	each
49	65	1.00	piece
49	318	0.38	tsp
49	151	1.00	each
49	319	1.00	lb
49	320	1.00	tsp
49	2	1.50	tsp
49	9	1.00	as listed
49	321	0.50	tsp
49	322	1.00	as listed
49	323	1.00	as listed
50	324	4.00	oz
50	325	0.25	cup
50	6	1.00	tbsp
50	100	0.25	tsp
50	326	3.00	tbsp
50	327	2.00	each
50	317	0.50	tsp
50	328	0.50	cup
50	72	1.00	each
50	13	1.00	each
50	36	2.00	each
50	65	1.00	piece
50	8	1.00	tbsp
50	5	1.00	tsp
50	22	1.00	tsp
50	329	0.75	tsp
50	315	1.00	tsp
50	330	2.00	tbsp
50	321	3.50	tbsp
50	119	0.67	cup
50	331	1.00	each
50	323	1.00	as listed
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
1	1	2026-11-30 18:51:14.983153-08
2	2	2026-11-30 18:51:14.983153-08
3	3	2026-11-30 18:51:14.983153-08
4	4	2026-11-30 18:51:14.983153-08
5	5	2026-11-30 18:51:14.983153-08
6	6	2026-11-30 18:51:14.983153-08
7	7	2026-11-30 18:51:14.983153-08
8	8	2026-11-30 18:51:14.983153-08
9	9	2026-11-30 18:51:14.983153-08
10	10	2026-11-30 18:51:14.983153-08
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
2	36	1
3	9	1
3	10	1
3	23	1
3	24	1
3	41	1
4	3	1
4	27	1
4	30	1
4	35	1
4	45	1
5	16	1
5	17	1
5	18	1
5	28	1
5	32	1
6	4	1
6	12	1
6	19	1
6	37	1
6	44	1
7	20	1
7	21	1
7	22	1
7	29	1
7	33	1
8	25	1
8	26	1
8	34	1
8	39	1
8	42	1
9	40	1
9	43	1
9	46	1
9	48	1
9	49	1
10	11	1
10	31	1
10	38	1
10	47	1
10	50	1
\.


--
-- Name: dietary_restrictions_dietary_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dietary_restrictions_dietary_id_seq', 9, true);


--
-- Name: ingredient_ingredient_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ingredient_ingredient_id_seq', 331, true);


--
-- Name: pantry_pantry_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pantry_pantry_id_seq', 10, true);


--
-- Name: recipe_recipe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.recipe_recipe_id_seq', 50, true);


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

\unrestrict kGMykjiLFKVooz6gGhAbfM4FZucdKicQ6h78089njrMBfsPw0VNd3uvjCl7d6bE

