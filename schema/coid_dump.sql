--
-- PostgreSQL database dump
--

\restrict svebeKpNapWoREF7cVb3SAth7aXLOtCkz9c9IsDHiA9wDWzqhYJfeKKDThgChBj

-- Dumped from database version 18.3 (Postgres.app)
-- Dumped by pg_dump version 18.3 (Postgres.app)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: category; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.category (
    category_id integer NOT NULL,
    category_name character varying(50) NOT NULL
);


--
-- Name: category_category_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.category_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: category_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.category_category_id_seq OWNED BY public.category.category_id;


--
-- Name: country; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.country (
    country_alpha3 character(3) NOT NULL,
    country_name character varying(100) NOT NULL
);


--
-- Name: incident; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.incident (
    incident_id integer NOT NULL,
    title character varying(300) NOT NULL,
    incident_date date,
    description text,
    affiliations text,
    response text,
    sources text,
    sponsor_country character(3)
);


--
-- Name: incident_incident_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.incident_incident_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: incident_incident_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.incident_incident_id_seq OWNED BY public.incident.incident_id;


--
-- Name: incident_target; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.incident_target (
    target_id integer NOT NULL,
    incident_id integer NOT NULL,
    country_alpha3 character(3) NOT NULL,
    type_id integer,
    category_id integer,
    victims text
);


--
-- Name: incident_target_target_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.incident_target_target_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: incident_target_target_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.incident_target_target_id_seq OWNED BY public.incident_target.target_id;


--
-- Name: type; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.type (
    type_id integer NOT NULL,
    type_name character varying(50) NOT NULL
);


--
-- Name: type_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.type_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: type_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.type_type_id_seq OWNED BY public.type.type_id;


--
-- Name: category category_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.category ALTER COLUMN category_id SET DEFAULT nextval('public.category_category_id_seq'::regclass);


--
-- Name: incident incident_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident ALTER COLUMN incident_id SET DEFAULT nextval('public.incident_incident_id_seq'::regclass);


--
-- Name: incident_target target_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_target ALTER COLUMN target_id SET DEFAULT nextval('public.incident_target_target_id_seq'::regclass);


--
-- Name: type type_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.type ALTER COLUMN type_id SET DEFAULT nextval('public.type_type_id_seq'::regclass);


--
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.category (category_id, category_name) FROM stdin;
1	Government
2	Military
3	Private sector
4	Civil society
\.


--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.country (country_alpha3, country_name) FROM stdin;
USA	United States
EST	Estonia
DEU	Germany
FRA	France
AUS	Australia
NZL	New Zealand
SYR	Syria
CHN	China
IND	India
GEO	Georgia
RUS	Russia
ESP	Spain
ITA	Italy
KAZ	Kazakhstan
POL	Poland
LVA	Latvia
LTU	Lithuania
GBR	United Kingdom
UKR	Ukraine
IRN	Iran
BGD	Bangladesh
KOR	South Korea
PAK	Pakistan
TWN	Taiwan
THA	Thailand
IDN	Indonesia
PHL	the Philippines
PRT	Portugal
BRB	Barbados
VNM	Vietnam
AZE	Azerbaijan
MYS	Malaysia
UZB	Uzbekistan
CAN	Canada
NLD	Netherlands
JPN	Japan
SDN	Sudan
ARG	Argentina
SGP	Singapore
CZE	Czech Republic
FIN	Finland
ISR	Israel
LBN	Lebanon
SAU	Saudi Arabia
HKG	Hong Kong
DNK	Denmark
CHE	Switzerland
NOR	Norway
BEL	Belgium
LUX	Luxembourg
ARE	United Arab Emirates
ZAF	South Africa
HUN	Hungary
BLR	Belarus
LKA	Sri Lanka
MNG	Mongolia
KGZ	Kyrgyzstan
TJK	Tajikstan
CHL	Chile
MAR	Morocco
BRA	Brazil
LBY	Libya
VEN	Venezuela
TUN	Tunisia
IRQ	Iraq
TUR	Turkey
IRL	Ireland
GRC	Greece
ROU	Romania
AUT	Austria
ARM	Armenia
DZA	Algeria
AFG	Afghanistan
FJI	Fiji
KIR	Kiribati
KWT	Kuwait
MEX	Mexico
QAT	Qatar
PRK	North Korea
KHM	Cambodia
LAO	Laos
UGA	Uganda
JOR	Jordan
MMR	Myanmar
SWE	Sweden
BHR	Bahrain
ECU	Ecuador
RWA	Rwanda
EGY	Egypt
MNE	Montenegro
PAN	Panama
BGR	Bulgaria
ETH	Ethiopia
DJI	Djibouti
OMN	Oman
SRB	Serbia
SOM	Somalia
GTM	Guatemala
NPL	Nepal
SVK	Slovakia
VAT	Vatican City
BIH	Bosnia and Herzegovina
CRI	Costa Rica
GHA	Ghana
KEN	Kenya
MLT	Malta
MOZ	Mozambique
NIC	Nicaragua
NGA	Nigeria
PER	Peru
TZA	Tanzania
TGO	Togo
URY	Uruguay
ZMB	Zambia
UAE	UAE
YEM	Yemen
SLV	El Salvador
PSE	Palestine
ALB	Albania
\.


--
-- Data for Name: incident; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.incident (incident_id, title, incident_date, description, affiliations, response, sources, sponsor_country) FROM stdin;
1	Titan Rain	2005-08-25	Titan Rain was a string of cyber operations that compromised a number of agencies within the U.S. and UK government. Chinese state-sponsored actors are suspected of breaching the unclassified networks of the U.S. Departments of State, Homeland Security, and Energy, and UK defense and foreign ministries. Although the attacks were first publicly revealed in 2005, the United States reported that they had been ongoing since at least 2003. The United Kingdom reported that the campaign continued as late as 2007.\n\nTitan Rain was the first instance of state-sponsored espionage from China that was made public, triggering a decades-long effort by the U.S. government to reduce the breadth and scope of Chinese cyber operations against U.S. targets.	BelievedÂ to be partially the work of PLA Unit 61398.	\N	http://www.washingtonpost.com/wp-dyn/content/article/2005/08/24/AR2005082402318.html | http://content.time.com/time/magazine/article/0,9171,1098961,00.html | http://www.theguardian.com/technology/2007/sep/04/news.internet; http://www.theguardian.com/politics/2006/jan/19/technology.security	CHN
2	Compromise at the State Department	2006-07-11	Threat actors exfiltrated sensitive but unclassified information.	\N	\N	http://www.cbsnews.com/news/state-department-computers-hacked/	CHN
3	Compromise of the Pentagonâ€™s NIPRNet	2006-08-17	Threat actors accessed unclassified information and email and probed the Pentagon network.	\N	\N	http://www.csmonitor.com/2007/0914/p01s01-woap.html | http://gcn.com/articles/2006/08/17/red-storm-rising.aspx	CHN
4	Compromise at U.S. Naval War College	2006-12-04	This undefined cyber incident at the U.S. Naval War College led the college to shut down its internal- and external-facing computer networks.	\N	\N	http://fcw.com/articles/2006/12/04/china-is-suspected-of-hacking-into-navy-site.aspx?sc_lang=en | http://www.nbcnews.com/id/16057306/ns/technology_and_science-security/t/hackers-attack-us-naval-war-college/#.VckLXflVhBc	CHN
5	Compromise of National Defense University	2007-01-12	During routine maintenance, the National Defense University discovered malware that gave threat actors persistent access to its network.	\N	\N	http://www.washingtontimes.com/news/2007/jan/12/20070112-123024-8199r/?page=1	CHN
6	Estonian denial of service incident	2007-05-16	In April 2007, Russia-based attackers launched a series of denial of service attacks against Estonian public and private sector organizations in response to the government's removal of a Soviet war monument from downtown Tallinn. For three weeks, threat actors targeted state and commercial websites, ranging from foreign and defense ministries to banks and media outlets, by overloading their bandwidth and flooding their servers with junk traffic, rendering them inaccessible to the public. In order to mitigate the onslaught, Estonia briefly closed its digital borders and blocked all international web traffic.\n\nThis series of denial of service operations in Estonia in 2007 was the first time that a foreign actor threatened another nationâ€™s security and political independence primarily through cyber operations.	\N	Denouncement   http://www.csmonitor.com/2007/0517/p99s01-duts.html	http://www.theguardian.com/world/2007/may/17/topstories3.russia | http://foreignpolicy.com/2010/12/07/who-was-behind-the-estonia-cyber-attacks/ | http://news.bbc.co.uk/2/hi/europe/6665195.stm	RUS
7	Secretary of defense email incident	2007-06-22	A DDoS and defacement attack targeted Estonian government websites, news outlets, and financial institutions.	\N	\N	https://web.archive.org/web/20070625081555/http://www.theregister.co.uk/2007/06/22/department_of_defense_email_hacked/ | http://www.ft.com/intl/cms/s/0/9dba9ba2-5a3b-11dc-9bcd-0000779fd2ac.html#axzz3iRQx70kq | http://news.bbc.co.uk/2/hi/americas/6977533.stm	CHN
8	Compromise of German government networks	2007-08-27	Threat actors compromised computers in the chancellery and in the foreign, economic, and research ministries.	\N	Denouncement   http://www.spiegel.de/international/world/espionage-report-merkel-s-china-visit-marred-by-hacking-allegations-a-502169.html	http://www.spiegel.de/international/world/espionage-report-merkel-s-china-visit-marred-by-hacking-allegations-a-502169.html	CHN
9	Compromise of French Defense Ministry website	2007-09-09	A compromise of the French Defense Ministry's website	\N	\N	https://web.archive.org/web/20080118141424/http://www.france24.com/france24Public/en/news/france/20070909-Internet-piracy-france-secuirty-china-hacker.html | http://www.theregister.co.uk/2007/09/12/french_cyberattacks/	CHN
10	Attempted compromise of Australian and New Zealand government computers	2007-09-12	An attempted compromise of government computer systems	\N	\N	https://wikileaks.org/gifiles/docs/35/355203_-os-china-australia-new-zealand-china-s-cyber-raid-on.html | http://www.spamfighter.com/News-9096-Foreign-Hackers-Attack-New-Zealand-Government-Network.htm | https://web.archive.org/web/20071013131220/http://in.news.yahoo.com/070912/139/6kngv.html	CHN
11	Compromise at the Department of Homeland Security	2007-09-24	Threat actors exfiltrated unclassified information from Department of Homeland Security (DHS) computers to Chinese servers. Threat actors are believed to have penetrated the DHS network through a U.S. contractor.	\N	\N	http://www.cnn.com/2007/US/09/24/homelandsecurity.computers/index.html?eref= | http://www.washingtonpost.com/wp-dyn/content/article/2007/09/23/AR2007092301471.html	CHN
12	Attack on the Syrian Air Force	2007-10-04	A threat actor disrupts Syrian radar and air defense systems, rendering them ineffective and paving the way for an air strike. This was possibly a case of electronic warfare instead of a cyber operation.	\N	\N	https://web.archive.org/web/20101007181725/http://www.haaretz.com/news/report-iran-worried-over-syrian-air-defense-failure-in-iaf-strike-1.230487 | http://www.wired.com/2007/10/how-israel-spoo/	ISR
13	Compromise of Chinese government computers	2007-10-23	The Chinese government accused Taiwan's intelligence agency of compromising Chinese government computers.	\N	\N	http://www.scmp.com/article/613904/beijing-seeks-taiwanese-secret-agent-over-hacking	\N
14	Targeting of U.S. National Laboratories	2007-12-07	Phishing attempts were made at several U.S. Department of Energy National Laboratories, and at least one was successful against the Oak Ridge National Laboratory.	\N	\N	http://abcnews.go.com/TheLaw/Technology/story?id=3966047&page=1 | http://www.nytimes.com/2007/12/09/us/nationalspecial3/09hack.html	CHN
15	Targeting of pro-Tibet activist groups	2008-03-21	Attempted compromises of pro-Tibet groups using spear phishing techniques	\N	\N	http://www.washingtonpost.com/wp-dyn/content/article/2008/03/21/AR2008032102605.html | http://www.theregister.co.uk/2008/03/22/pro_tibetan_groups_targeted/	CHN
16	Compromise of Indian military computers	2008-05-05	A threat actor compromised Indian military computer networks for espionage purposes.	\N	\N	http://timesofindia.indiatimes.com/india/China-mounts-cyber-attacks-on-Indian-sites/articleshow/3010288.cms | http://www.spamfighter.com/News-13575-Chinese-Hack-Indian-Army-Computers-Along-Northeast-Border.htm	CHN
53	SabPub	2012-04-16	Malware, believed to be linked to Lucky Cat, that facilitates cyber espionage on activists through spear phishing	A variant of Lucky Cat for Mac computers	\N	https://securelist.com/blog/incidents/33208/new-version-of-osx-sabpub-confirmed-mac-apt-attacks-19/ | http://www.securityweek.com/mac-malware-linked-luckycat-attack-campaign | http://www.infoworld.com/article/2617225/malware/sabpub-malware-proves-macs-are-an-apt-target.html	CHN
17	Offensive cyber campaign against Georgia	2008-08-13	A series of denial of service incidents and defacements of Georgian government and nongovernment websites coincided with Russiaâ€™s military operation in the country.	Believed to be linked to Sandworm.	Denouncement   http://uk.reuters.com/article/2008/08/11/us-georgia-ossetia-hackers-idUKLB2050320080811	http://www.nytimes.com/2008/08/13/technology/13cyber.html | http://uk.reuters.com/article/2008/08/11/us-georgia-ossetia-hackers-idUKLB2050320080811 | http://www.zdnet.com/article/coordinated-russia-vs-georgia-cyber-attack-in-progress/; http://defensetech.org/2008/08/13/cyber-war-2-0-russia-v-georgia/	RUS
18	Compromise of U.S. presidential campaigns in 2008	2008-11-04	In 2008, a foreign entity waged cyber espionage operations against the presidential campaigns of Barack Obama and John McCain. Phishing emails sent to top campaign aides delivered malware, allowing threat actors to exfiltrate data from both campaigns. U.S. intelligence officials believe that Chinese threat actors were seeking internal policy papers in order to gain leverage with the winner of the election.\n\nThis was the first time that a foreign actor was discovered exfiltrating large quantities of information from a U.S. presidential race for potential use by a foreign government.	\N	\N	http://www.cnn.com/2008/TECH/11/06/campaign.computers.hacked/ | http://investigations.nbcnews.com/_news/2013/06/06/18807056-chinese-hacked-obama-mccain-campaigns-took-internal-documents-officials-say	CHN
19	Compromise at NASA Kennedy Space Center	2008-11-19	Malware gathered data from computer networks associated with the Discovery Space Shuttle.	\N	\N	http://www.bloomberg.com/bw/stories/2008-11-19/network-security-breaches-plague-nasa	CHN
20	Compromise of NASA network in Washington, DC	2008-11-19	Spear phishing compromised computers at NASA headquarters	\N	\N	http://www.bloomberg.com/bw/stories/2008-11-19/network-security-breaches-plague-nasa	CHN
21	Agent.btz	2008-11-28	Agent.btz was malicious software designed to steal documents from classified and unclassified U.S. military networks in 2008. A flash drive infected with Agent.btz was reportedly inserted into a laptop at a U.S. military base in the Middle East, and from there the worm spread undetected to U.S. computers at the Department of Defense and in combat zones. Russia is suspected of being behind the incident. Once the compromise was detected, it took fourteen months to remove Agent.btz from the Pentagonâ€™s networks and the incident triggered a departmental ban of USB drives.\n\nAgent.btz was a significant breach of U.S. military systems, and the vulnerabilities it exposed ultimately led to the creation of U.S. Cyber Command, a military command with the mission of defending Department of Defense networks and conducting offensive cyber operations for the U.S. military.	Associated with Turla	\N	http://articles.latimes.com/2008/nov/28/nation/na-cyberattack28 | https://www.washingtonpost.com/national/national-security/cyber-intruder-sparks-response-debate/2011/12/06/gIQAxLuFgO_story.html	RUS
22	Compromise of the office of Senator Ben Nelson	2009-03-20	Threat actors compromised computers associated with Senator Ben Nelson and data was exfiltrated.	\N	\N	http://web.archive.org/web/20090323095526/http://www.cqpolitics.com/wmspage.cfm?docid=news-000003080993 | http://www.govinfosecurity.com/senator-office-computers-breached-a-1305 | http://foreignpolicy.com/2010/01/22/the-top-10-chinese-cyber-attacks-that-we-know-of/	CHN
23	GhostNet	2009-03-28	GhostNet was a large-scale electronic espionage program used to spy on individuals, organizations, and governments. The threat actors breached 1,295 computers in 103 countries over a two-year period, predominately focusing on governments in Southeast Asia. The GhostNet operation was discovered after an investigation into a potential breach of the office of the Dalai Lama in India. Investigators at the University of Torontoâ€™s Citizen Lab confirmed that the threat actors were based in China.\n\nThe report about GhostNet was one of the first publicly available in which computer security researchers outlined their methodology and backed up their claims with forensic evidence [PDF], demystifying cyber operations and demonstrating that private actors had significant capabilities to attribute threat actors.	\N	\N	https://www.scribd.com/doc/13731776/Tracking-GhostNet-Investigating-a-Cyber-Espionage-Network | http://www.nytimes.com/2009/03/29/technology/29spy.html?_r=2&hp=&pagewanted=print | http://www.nytimes.com/2010/12/05/world/asia/05wikileaks-china.html?pagewanted=all%20	CHN
24	Compromise of computers associated with the Joint Strike Fighter program	2009-04-21	Computers associated with the U.S. Air Force's Joint Strike Fighter (also known as the F-35 Lightning II) project at Lockheed Martin, also known as the were compromised. The similarities between the F-35 and the Chinese J-20 have fueled speculation that the Chinese government may have been behind the compromise.	Sneaky Panda is among some of the actors suspected to be behind this incident.	\N	http://www.wsj.com/articles/SB124027491029837401#mg%253Dcom-wsj%2526articleTabs%253Darticle | http://www.csmonitor.com/Technology/Horizons/2009/0421/did-hackers-break-into-a-top-secret-usaf-program | http://www.washingtontimes.com/news/2014/mar/13/f-35-secrets-now-showing-chinas-stealth-fighter/?page=all	CHN
25	Fourth of July incident	2009-07-08	A series of denial of service incidents affecting at least thirty-five government and commercial websites in South Korea and the United States	\N	Denouncement   http://english.yonhapnews.co.kr/northkorea/2009/10/30/0401000000AEN20091030002200315.HTML	http://www.csmonitor.com/Technology/Horizons/2009/0708/north-korean-hackers-blamed-for-sweeping-cyber-attack-on-us-networks | http://www.seattletimes.com/nation-world/whos-behind-cyber-assaults/ | http://www.cnn.com/2009/TECH/07/08/government.hacking/index.html?iref=24hours	PRK
26	Defacement of Baidu	2010-01-12	Threat actors disrupted access to Baidu, China's most popular search engine. A group calling itself the Iran Cyber Army, which could be state sponsored, claims credit for the incident.	\N	\N	https://web.archive.org/web/20150909180441/http://news.xinhuanet.com/english/2010-01/12/content_12797829.htm | http://thelede.blogs.nytimes.com/2010/01/12/iranian-cyber-army-strikes-chinese-site/?_r=0 | http://news.bbc.co.uk/2/hi/technology/8453718.stm	IRN
38	Denial of service incident against South Korean and U.S. targets	2011-04-09	Dubbed â€œTen Days of Rain,â€ this attack was a ten-day denial of service campaign that targeted websites associated with the South Korean government and U.S. military forces in South Korea.	Believed to be the work of the Lazarus Group	\N	https://web.archive.org/web/20140602010545/http://blogs.mcafee.com/mcafee-labs/10-days-of-rain-in-korea | https://threatpost.com/mcafee-fingers-north-korea-attacks-south-korean-sites-070611/75398/ | http://www.bbc.com/news/technology-12646052	PRK
39	Denial of service incident against a South Korean bank	2011-04-18	South Korean prosecutors allege that North Korean intelligence conducted a denial of service campaign against a South Korean bank, causing millions of customers to be unable to use the bank's credit cards and ATMs for more than a week.	\N	Denouncement   http://www.bbc.com/news/world-asia-pacific-13263888	http://www.koreatimes.co.kr/www/news/nation/2011/05/117_86369.html | http://www.reuters.com/article/korea-north-cyber-idUSL3E7G31BT20110503 | https://www.washingtonpost.com/world/national-security/suspected-north-korean-cyber-attack-on-a-bank-raises-fears-for-s-korea-allies/2011/08/07/gIQAvWwIoJ_story.html	PRK
27	Operation Aurora	2010-01-14	Operation Aurora was a series of cyberattacks from China that targeted U.S. private sector companies in 2010. The threat actors conducted a phishing campaign that compromised the networks of Yahoo, Adobe, Dow Chemical, Morgan Stanley, Google, and more than two dozen other companies to steal their trade secrets. Google was the only company that confirmed it was a victim and disclosed to the public that the Gmail accounts of certain Chinese human rights activists had been compromised. Google also publicly attributed the incident to China, something companies were reluctant to do for fear of jeopardizing their access to the Chinese market. Â \n\nThe incident is viewed as a milestone in the recent history of cyber operations because it raised the profile of cyber operations as a tool for industrial espionage. It led Google to cease its operations in China, though it continues to operate a localized version of its search engine in Hong Kong. As a result of the Gmail compromise, Google began notifying users if it believed their accounts had been targeted or compromised by a state-sponsored actor. This practice later spread to other email providers.	Believed to be the work of PLA Unit 61398 with possible assistance from Sneaky Panda.Â Believed to be associated with Winnti Umbrella	Denouncement   http://www.nytimes.com/2010/01/22/world/asia/22diplo.html	http://www.wired.com/2010/01/operation-aurora/ | https://web.archive.org/web/20160417132538/https://kc.mcafee.com/resources/sites/MCAFEE/content/live/CORP_KNOWLEDGEBASE/67000/KB67957/en_US/Combating%20Threats%20-%20Operation%20Aurora.pdf | http://www.washingtonpost.com/wp-dyn/content/article/2010/01/13/AR2010011300359.html	CHN
28	Compromise of the Indian Prime Minister's Office	2010-01-14	Threat actors compromised computers in the office of the Indian prime minister.	\N	Denouncement   http://www.thetimes.co.uk/tto/news/world/asia/article2611832.ece	http://indiatoday.intoday.in/story/Chinese+hackers+target+PMO/1/79215.html | http://archive.indianexpress.com/news/chinese-hacked-pmo-computers-says-narayanan/569075/ | http://www.ndtv.com/india-news/chinese-attempt-to-hack-into-pmo-e-mails-409077	CHN
29	Night Dragon	2010-01-25	A threat actor compromised U.S. oil companies through spear phishing and remote administration tools	\N	\N	http://www.mcafee.com/us/resources/white-papers/wp-global-energy-cyberattacks-night-dragon.pdf | http://www.csmonitor.com/USA/2010/0125/US-oil-industry-hit-by-cyberattacks-Was-China-involved | http://www.wired.com/2010/01/hack-for-oil	CHN
30	APT 5	2010-03-12	This threat actor targets telecommunications and technology companies, particularly regional telecommunication providers, high-tech manufacturers, firms specializing in technology with military applications, and Asia-based employees of global tech firms. Believed to have been active since at least 2007, this large threat group consists of several subgroups with distinct tactics and infrastructure.	Also known as Manganese	\N	https://www.fireeye.com/content/dam/fireeye-www/current-threats/pdfs/rpt-southeast-asia-threat-landscape.pdf	CHN
31	Malware targets Vietnamese users	2010-03-30	Google announced that botnets and malware were targeting computer users in Vietnam with the intention of muting critics of a controversial government-approved plan that allowed a Chinese company to mine there.	\N	\N	https://googleonlinesecurity.blogspot.com/2010/03/chilling-effects-of-malware.html | http://www.itnews.com.au/news/google-finds-botnet-targeting-vietnamese-users-171087 | http://www.deseretnews.com/article/700020931/Google-Online-attacks-aimed-at-Vietnams-critics.html?pg=all	VNM
32	Shadow Network	2010-04-06	A cyber threat actor that compromised government, business, academic, and other computer network systems, such as the Office of His Holiness the Dalai Lama and the United Nations, for espionage purposes.	Has links to Lucky Cat and GhostNet	\N	http://www.nartv.org/mirror/shadows-in-the-cloud.pdf	CHN
33	Compromise of three Australian mining companies	2010-04-19	A threat actor compromised the computer networks of Rio Tinto, BHP Billiton, and Fortescue Metals and exfiltrated data.	\N	\N	http://www.abc.net.au/4corners/content/2010/s2876920.htm | http://www.zdnet.com/article/chinese-cyber-attacks-on-miners-report/ | http://www.itnews.com.au/news/abc-fingers-china-over-cyber-attacks-172554	CHN
34	Stuxnet	2010-07-22	Believed to have been developed as a joint operation between U.S. and Israeli intelligence services, the Stuxnet malware compromised industrial control systems at the Natanz nuclear material enrichment facility in Iran. Stuxnet was specifically designed to cause centrifuges to fail while providing readings to their operators that they were running normally. Reports indicate that the United States pursued the Stuxnet operation as a way of degrading Iranâ€™s nuclear weapons program without resorting to an airstrike or an attack by special operation forces.\n\nStuxnet was the first publicly known instance in which a cyber operation caused physical damage outside of a controlled testing environment. It demonstrated the potential effectiveness and value of a cyber weapon. Many experts and former government officials feared that the attack on Natanz would open the door to other states conducting destructive cyberattacks and Stuxnet would represent, in the words of former Director of the National Security Agency Michael Hayden, a moment when â€œsomebody crossed the Rubicon.â€ However, nation-states have so far exercised restraint.	Codenamed â€œOlympic Gamesâ€ and believed to be the work of the Equation Group	Denouncement   http://www.reuters.com/article/us-iran-nuclear-stuxnet-idUSTRE73G0NB20110417	http://www.symantec.com/connect/blogs/w32stuxnet-network-information | http://www.bbc.com/news/technology-11388018 | http://www.pcmag.com/article2/0,2817,2369745,00.asp	\N
35	Syrian Electronic Army	2011-01-01	A loosely organized collective of Syrian governmentâ€“affiliated threat actors that has targeted a wide range of entities since 2011.	Allosh, Syrian GovernmentÂ	\N	https://www.cyberscoop.com/coronavirus-syria-surveillance-apps-lookout/ | https://blog.lookout.com/nation-state-mobile-malware-targets-syrians-with-covid-19-lures | https://www.opencanada.org/features/new-face-syrian-electronic-army/	\N
36	Compromise of Canadian government departments	2011-02-16	A threat actor compromised the computer networks of multiple government departments, which led the government to shut down internet access at the affected departments for almost two months.	\N	\N	http://www.cbc.ca/news/politics/foreign-hackers-attack-canadian-government-1.982618 | http://www.nytimes.com/2011/02/18/world/americas/18canada.html?_r=0 | http://www.bbc.com/news/world-us-canada-12498254	CHN
37	Compromise of RSA SecureID tokens	2011-03-19	Threat actors attacked computer security company RSA and compromised millions of SecureID tokens. Linked to the compromise of data from the U.S. F-35 Joint Strike Fighter program at Lockheed Martin.	This incident is believed to be the work of Unit 61398 and at least two other Chinese groups, according to the New York Times. The threat actor Sneaky Panda may also have assisted.	\N	http://bits.blogs.nytimes.com/2011/04/02/the-rsa-hack-how-they-did-it/?_r=0%20 | https://web.archive.org/web/20110319214522/http://www.rsa.com/node.aspx?id=3872 | https://www.wired.com/2011/08/how-rsa-got-hacked/	CHN
76	Compromise of unclassified U.S. Navy network	2013-09-27	A threat actor compromised an unclassified U.S. Navy computer network for espionage purposes.	\N	\N	http://www.wsj.com/articles/SB10001424052702304526204579101602356751772	IRN
40	Compromise of Oak Ridge National Laboratory	2011-04-19	A compromise at the computer network of Oak Ridge National Laboratory led to the exfiltration of approximately one gigabyte of data and the shutdown of the network.	\N	\N	http://www.computerworld.com/article/2507715/cybercrime-hacking/oak-ridge-national-lab-shuts-down-internet--email-after-cyberattack.html | http://www.wired.com/2011/04/oak-ridge-lab-hack/ | http://securitywatch.pcmag.com/google/283508-oak-ridge-national-laboratory-hacked	CHN
41	Shady RAT	2011-08-03	A threat actor targeted government entities (primarily in the United States), defense contractors, think tanks, and companies in the advanced information technology and aerospace industries for espionage purposes using a tool called Shady RAT.	Believed to be a tool used by PLA Unit 61398	\N	http://www.mcafee.com/us/resources/white-papers/wp-operation-shady-rat.pdf | http://www.vanityfair.com/news/2011/09/operation-shady-rat-201109 | https://www.washingtonpost.com/national/national-security/report-identifies-widespread-cyber-spying/2011/07/29/gIQAoTUmqI_story.html	CHN
42	Compromise of a Taiwanese political party	2011-08-09	A threat actor compromised the computer network of the Democratic Progressive Party (a political party in Taiwan) and exfiltrated data.	\N	Denouncement   http://www.taipeitimes.com/News/front/archives/2011/08/10/2003510374/1	http://www.taipeitimes.com/News/front/archives/2011/08/10/2003510374/1 | http://www.theepochtimes.com/n3/1494970-chinese-state-media-denies-hacking-taiwan-e-mails/ | http://www.news24.com/SciTech/News/Taiwan-party-Chinese-hacked-us-20110809	CHN
43	Compromise of certificate issuer DigiNotar	2011-09-06	DigiNotar was a Dutch issuer of the digital security certificates [PDF] that authenticate the identities of servers on the internet. This authentication process is essential for online transactions; the certificates allow users to trust that the website they reached is the one they intended and not a decoy that could be used for fraud. An unknown threat actor breached DigiNotarâ€™s network in 2011 and stole authentication certificates to masquerade as other online properties. For example, the threat actors used the certificates to pose as Google and spy on approximately three hundred thousand Iranian Gmail accounts. The fallout from the cyberattack caused DigiNotar to file for bankruptcy, as it was no longer considered a reliable provider for digital security certificates.Â \n\nDigiNotar was a certificate issuer for the Dutch government at the time, so the compromise jeopardized the information of Dutch citizens. The breach also revealed the previously hidden insecurities of online trust infrastructure, leading to new certificate authentication standards to better ensure the future protection of online consumers.	\N	\N	http://www.computerworld.com/article/2510951/cybercrime-hacking/hackers-spied-on-300-000-iranians-using-fake-google-certificate.html | http://scholarcommons.usf.edu/cgi/viewcontent.cgi?article=1246&context=jss | https://www.enisa.europa.eu/media/news-items/operation-black-tulip	\N
44	Compromise at Mitsubishi Heavy Industries	2011-09-19	A threat actor compromised Mitsubishi Heavy Industries, a Japanese defense contractor, targeting shipyards and research and development facilities.	Possibly linked to the Nitro incident	\N	http://www.reuters.com/article/us-mitsubishiheavy-computer-idUSTRE78I0EL20110919 | http://www.bbc.com/news/world-asia-pacific-14982906 | http://www.computerworld.com/article/2499789/security0/-nitro--hackers-use-stock-malware-to-steal-chemical--defense-secrets.html	\N
45	Duqu	2011-10-26	Threat actors, using a tool dubbed Duqu, targeted industrial control systems in certain countries.	This is believed be a tool set used by the Equation Group. It is related to StuxnetÂ and Flame.	\N	http://www.crysys.hu/publications/files/bencsathPBF11duqu.pdf | http://www.wsj.com/articles/spy-virus-linked-to-israel-targeted-hotels-used-for-iran-nuclear-talks-1433937601 | https://www.wired.com/2011/10/son-of-stuxnet-in-the-wild/	ISR
46	Nitro attacks	2011-10-31	A threat actor targeted defense contractors and private companies involved in research and manufacture of chemicals.	Possibly linked to the Mitsubishi Heavy Industries incident.	\N	https://www.symantec.com/content/en/us/enterprise/media/security_response/whitepapers/the_nitro_attacks.pdf | http://www.reuters.com/article/us-cyberattack-chemicals-idUSTRE79U4K920111031 | http://www.computerworld.com/article/2499789/security0/-nitro--hackers-use-stock-malware-to-steal-chemical--defense-secrets.html	CHN
47	Interference with NASA satellite Landsat 7	2011-11-09	Recurring interference with a joint NASA-U.S. Geological Survey satellite in 2007 and 2008	\N	\N	https://web.archive.org/web/20111124012100/http://www.uscc.gov/annual_report/2011/annual_report_full_11.pdf | http://www.bloomberg.com/bw/stories/2008-11-19/network-security-breaches-plague-nasa | http://www.reuters.com/article/2011/10/31/us-china-us-hacking-idUSTRE79U1YI20111031?feedType=RSS&feedName=scienceNews&utm_source=dlvr.it&utm_medium=twitter&dlvrit=309301	CHN
48	Interference with NASA satellite Terra (EOS AM-1)	2011-11-09	Recurring interference with a NASA observation satellite	\N	\N	https://web.archive.org/web/20111124012100/http://www.uscc.gov/annual_report/2011/annual_report_full_11.pdf | https://web.archive.org/web/20111119045231/http://abcnews.go.com/blogs/politics/2011/11/us-satellites-compromised-by-malicious-cyber-activity/ | http://www.reuters.com/article/2011/10/31/us-china-us-hacking-idUSTRE79U1YI20111031?feedType=RSS&feedName=scienceNews&utm_source=dlvr.it&utm_medium=twitter&dlvrit=309301	CHN
49	Compromise of the U.S. Chamber of Commerce	2011-12-21	Threat actors compromised the computer networks of the U.S. Chamber of Commerce	\N	Denouncement   http://venturebeat.com/2011/12/21/china-chamber-of-commerce-hack/	http://www.wsj.com/articles/SB10001424052970204058404577110541568535300 | http://venturebeat.com/2011/12/21/china-chamber-of-commerce-hack/ | http://abcnews.go.com/International/chinese-hack-us-chamber-commerce-authorities/story?id=15207642	CHN
50	Compromise of Nortel	2012-02-14	Threat actors compromised the networks of Nortel, a now-defunct telecommunications equipment provider, over an extended period of time for the purposes of espionage.	\N	\N	https://www.wsj.com/articles/SB10001424052970203363504577187502201577054 | http://www.cbc.ca/news/business/nortel-collapse-linked-to-chinese-hackers-1.1260591	CHN
51	Attempted compromise of the BBC Persian TV service	2012-03-14	A threat actor attempted to jam BBC satellite feeds into Iran and launched a series of automated calls to flood the BBC London office. The incident occurred after the BBC announced a spike in viewership of its Persian TV service.	\N	\N	http://www.bbc.com/news/technology-17365416 | http://www.theguardian.com/media/2012/mar/14/bbc-fears-iran-cyber-attack-persian	IRN
52	Lucky Cat	2012-03-30	A threat actor targets computer networks associated with Tibetan activists, as well as military research and development, aerospace, engineering, and shipping industries in India and Japan.	Has links to the Shadow NetworkÂ andÂ SabPub. Also known as TA413.	\N	http://blog.trendmicro.com/trendlabs-security-intelligence/luckycat-redux-inside-an-apt-campaign/ | https://malpedia.caad.fkie.fraunhofer.de/actor/ta413 | https://www.proofpoint.com/us/blog/threat-insight/chinese-apt-ta413-resumes-targeting-tibet-following-covid-19-themed-economic	CHN
54	Flame	2012-05-28	A threat actor, using a tool called Flame, targeted computers in the Middle East region; the most compromises were in Iran. This compromise gained widespread coverage due to the modular nature of the malware the threat actors used.	This tool is believed to be the work of the Equation Group. The tool GaussÂ is believed to be based on the Flame platform.	\N	https://www.securelist.com/en/blog/208193522/The_Flame_Questions_and_Answers | http://www.wired.com/2012/05/flame/ | https://www.washingtonpost.com/world/national-security/us-israel-developed-computer-virus-to-slow-iranian-nuclear-efforts-officials-say/2012/06/19/gJQA6xBPoV_story.html	\N
55	Madi	2012-07-17	This threat actor compromises engineering firms, government entities, and financial and academic institutions in the United States, Israel, Iran, and Pakistan	\N	\N	https://securelist.com/blog/incidents/33693/the-madi-campaign-part-i-5/ | https://securelist.com/blog/incidents/33701/the-madi-campaign-part-ii-53/	IRN
56	Gauss	2012-08-09	A threat actor used a tool called Gauss to target the accounts of several Lebanon-based banks, including BlomBank, ByblosBank, Credit Libanais.	Believed to be based on the Flame platform and possibly the work of the Equation Group	\N	https://web.archive.org/web/20160304022846/http://www.kaspersky.com/about/news/virus/2012/Kaspersky_Lab_and_ITU_Discover_Gauss_A_New_Complex_Cyber_Threat_Designed_to_Monitor_Online_Banking_Accounts | https://securelist.com/blog/incidents/33854/gauss-nation-state-cyber-surveillance-meets-banking-trojan-54/ | https://www.wired.com/2012/08/gauss-espionage-tool/	\N
57	Compromise of Saudi Aramco and RasGas	2012-08-16	In 2012, threat actors wiped data from approximately thirty-five thousand computers belonging to Saudi Aramco, one of the worldâ€™s largest oil companies. Malware called Shamoon stole passwords, wiped data, and prevented computers from rebooting. Hackers calling themselves the "Cutting Sword of Justice" claimed responsibility for the incident, asserting they were retaliating against the al-Saud regime for what the group called widespread crimes against humanity. U.S. intelligence sources have attributed the attack to Iran. Less than two weeks after the Aramco incident, the Qatari gas giant RasGas was also knocked offline by suspected state-sponsored Â attackers.Â \n\nThe Saudi Aramco incident signaled Iranâ€™s growing cyber capabilities and Tehranâ€™s willingness to use them to promote its interests, particularly in its battle of influence in the Middle East with Saudi Arabia. At the time, some countries had the capability to remotely destroy computer data, but there were few publicly known instances of a country using them, and Iran may have been responding to a previous attack against the Iranian Oil Ministry and the National Iranian Oil Company that used a malware called Wiper.	Believed to have been partially the work of Chrysene	Denouncement   http://www.bloomberg.com/news/articles/2012-12-09/saudi-arabia-says-aramco-cyberattack-came-from-foreign-states	https://securelist.com/blog/incidents/57854/shamoon-the-wiper-copycats-at-work/ | http://www.nytimes.com/2012/10/24/business/global/cyberattack-on-saudi-oil-firm-disquiets-us.html?_r=0 | http://www.computerworld.com/article/2491501/malware-vulnerabilities/kill-timer-found-in-shamoon-malware-suggests-possible-connection-to-saudi-ar.html	IRN
58	Sneaky Panda	2012-09-14	This threat actor targets private sector companies in the defense, shipping, aeronautics, arms, and energy sectors, as well as nonprofits and financial firms.	Possibly assisted in Operation Aurora, the RSA incident, and the Joint Strike Fighter Program compromise	\N	http://www.symantec.com/content/en/us/enterprise/media/security_response/whitepapers/the-elderwood-project.pdf | http://www.csmonitor.com/USA/2012/0914/Stealing-US-business-secrets-Experts-ID-two-huge-cyber-gangs-in-China	CHN
59	Denial of service attacks against U.S. banks in 2012â€“2013	2012-09-18	The websites of Bank of America, JPMorgan Chase, Wells Fargo, and other U.S. financial institutions suffered simultaneous outages due to a coordinated denial of service cyberattack in September 2012. Attackers flooded bank servers with junk traffic, preventing users from online banking. An Iranian group called Izz ad-Din al-Qassam Cyber Fighters initially claimed responsibility for the incident. At the time, the media reported that U.S. intelligence believed the denial of service was in response to U.S. imposed economic sanctions to counter Iranâ€™s nuclear program. Seven Iranian individuals linked to the Islamic Revolutionary Guard Corps were eventually indicted by the U.S. Department of Justice in 2016 for their involvement in the incident.Â \n\nThe denial of service attacks against U.S. banks is significant for two reasons. First, the size and scale of the attacks led the State Department to seek other countriesâ€™ assistance in taking down the compromised computers that were flooding the banks with junk traffic. Second, the attacks would indicate that Iranâ€”if it was in fact using the attacks as retaliation for U.S. financial sanctionsâ€”was acting proportionally in its dispute with the United States.	Also known as Operation Ababil	Criminal charges   https://www.justice.gov/opa/pr/seven-iranians-working-islamic-revolutionary-guard-corps-affiliated-entities-charged	http://pastebin.com/mCHia4W5 | http://www.nytimes.com/2013/01/09/technology/online-banking-attacks-were-work-of-iran-us-officials-say.html | https://www.washingtonpost.com/world/national-security/iran-blamed-for-cyberattacks/2012/09/21/afbe2be4-0412-11e2-9b24-ff730c7f6312_story.html	IRN
60	ITSecTeam	2012-09-18	One of the threat actors responsible for the denial of service attacks against U.S in 2012â€“2013. Three individuals associated with the groupâ€”believed to be have been working on behalf of Iranâ€™s Islamic Revolutionary Guard Corpsâ€”were indicted by the Justice Department in 2016.	\N	Criminal charges   https://www.justice.gov/opa/pr/seven-iranians-working-islamic-revolutionary-guard-corps-affiliated-entities-charged	http://pastebin.com/mCHia4W5 | http://www.nytimes.com/2013/01/09/technology/online-banking-attacks-were-work-of-iran-us-officials-say.html | https://www.washingtonpost.com/world/national-security/iran-blamed-for-cyberattacks/2012/09/21/afbe2be4-0412-11e2-9b24-ff730c7f6312_story.html	IRN
61	Compromise of Coca-Cola	2012-11-04	A threat actor compromised Coca-Colaâ€™s network coinciding with the company's attempted acquisition of China Huiyuan Juice Group.	Believed to be the work of PLA Unit 61398	\N	http://www.bloomberg.com/news/articles/2012-11-04/coke-hacked-and-doesn-t-tell | http://www.nytimes.com/2013/02/19/technology/chinas-army-is-seen-as-tied-to-hacking-against-us.html	CHN
62	Deep Panda	2013-01-01	This threat actor compromises high-tech sector companies, the U.S. defense industrial base, nongovernmental organizations, and state and federal government entities for espionage purposes. It is also suspected of being behind the breaches at Anthem, the U.S. Office of Personnel Management, and United Airlines.	Also known as Shell Crew, Web Masters, APT 19, Kung Fu Kittens, Black Vine, Temp.Avengers, and Group 13	\N	http://cybercampaigns.net/wp-content/uploads/2013/06/Deep-Panda.pdf | http://krebsonsecurity.com/2015/02/china-to-blame-in-anthem-hack/ | https://web.archive.org/web/20150801000426/https://www.isightpartners.com/2015/07/threatscape-media-highlights-update-week-of-july-29th/	CHN
63	The Dukes	2013-02-01	This threat actor targets government ministries and agencies in the West, Central Asia, East Africa, and the Middle East; Chechen extremist groups; Russian organized crime; and think tanks. It is suspected to be behind the 2015 compromise of unclassified networks at the White House, Department of State, Pentagon, and the Joint Chiefs of Staff. The threat actor includes all of the Dukes tool sets, including MiniDuke, CosmicDuke, OnionDuke, CozyDuke, SeaDuke, CloudDuke (aka MiniDionis), and HammerDuke (aka Hammertoss).	Also known as APT 29, Cozy Bear, Dark Halo, Nobelium, and Cloaked Ursa.Â Estonian intelligence services associate this group with the Russian Federal Security Service (FSB) and Foreign Intelligence Service (SVR).	\N	https://www.f-secure.com/documents/996508/1030745/dukes_whitepaper.pdf | https://www2.fireeye.com/rs/848-DID-242/images/rpt-apt29-hammertoss.pdf | https://www.volexity.com/blog/2016/11/09/powerduke-post-election-spear-phishing-campaigns-targeting-think-tanks-and-ngos/	RUS
64	PLA Unit 61398	2013-02-19	U.S. cybersecurity firm Mandiant, later purchased by FireEye, released a report in February 2013 that exposed one of Chinaâ€™s cyber espionage units, Unit 61398. The group, which FireEye called APT 1, is a unit within Chinaâ€™s Peopleâ€™s Liberation Army (PLA) that has been linked to a wide range of cyber operations targeting U.S. private sector entities for espionage purposes. The comprehensive report detailed evidence connecting APT 1 and the PLA, offered insight into APT 1â€™s operational malware and methodologies, and provided timelines of the espionage it conducted.\n\nFireEye termed Unit 61398 â€œAPT 1â€ to indicate that the threat actor was an Advanced Persistent Threat, a type of operation in which the goal of the network intrusion is not only to gain access to a server or system, but also to retain ongoing access and engage in protracted cyber operations. The APT 1 report exposed the infrastructure of a cyber threat actor and gave both government and nongovernment organizations insight into the escalating nature of state-sponsored cyber operations.	Also known as APT 1, Comment Crew, Comment Panda, TG-8223, Group 3, GIF89a, and Byzantine Candor	Criminal charges   https://www.justice.gov/opa/pr/us-charges-five-chinese-military-hackers-cyber-espionage-against-us-corporations-and-labor	https://web.archive.org/web/20130219155150/http://intelreport.mandiant.com/Mandiant_APT1_Report.pdf | http://www.mcafee.com/us/resources/white-papers/wp-operation-shady-rat.pdf | http://www.nytimes.com/2013/02/19/technology/chinas-army-is-seen-as-tied-to-hacking-against-us.html	CHN
65	Compromise of EADS and ThyssenKrupp	2013-02-25	Threat actors compromised the networks of European Aeronautic Defense and Space Company (EADS) and ThyssenKrupp, defense contractors with offices in Germany.	\N	\N	http://www.spiegel.de/international/world/digital-spying-burdens-german-relations-with-beijing-a-885444.html	CHN
66	Compromise of the Indian Defense Research and Development Organization	2013-03-13	A threat actor compromised India's Defense Research and Development Organization for espionage purposes.	\N	Denouncement   http://www.newindianexpress.com/nation/2013/mar/14/chinese-hack-drdo-computers-antony-seeks-report-458371.html	http://thehackernews.com/2013/03/chinese-hackers-infiltrate-indian.html | http://www.newindianexpress.com/nation/article1500336.ece | https://www.hackread.com/indian-defence-organisation-drdo-servers-hacked-china-among-the-suspects/	CHN
67	Team Spy Crew	2013-03-20	This threat actor primarily compromises government entities and human rights activists in Eastern Europe and Central Asia for espionage purposes. It has also compromised private and public sector entities in the Middle East and in Western countries.	\N	\N	http://kasperskycontenthub.com/wp-content/uploads/sites/43/vlpdfs/theteamspystory_final_t2.pdf	RUS
68	Anchor Panda	2013-03-22	This threat actor targets government and private sector entities interested in maritime issues in the South China Sea for espionage purposes	\N	\N	https://www.crowdstrike.com/blog/whois-anchor-panda/	CHN
69	Patchwork	2013-05-19	This threat actor targets multiple entities, primarily around India but also in the United States, the Middle East, and China.	Believed to be responsible for the attempted compromise of U.S. think tanks	\N	https://s3-us-west-2.amazonaws.com/cymmetria-blog/public/Unveiling_Patchwork.pdf | https://www.forcepoint.com/sites/default/files/resources/files/forcepoint-security-labs-monsoon-analysis-report.pdf | https://www.bluecoat.com/security-blog/2013-05-20/hangover-report	IND
70	Unresponsive computer networks in South Korea	2013-05-20	Threat actors compromised the computer networks of South Korean broadcastersÂ and two banks, making them unresponsive.	Also known as Operation Troy and Dark Seoul	\N	https://www.theguardian.com/world/2013/mar/20/south-korea-under-cyber-attack | http://www.nytimes.com/2013/03/21/world/asia/south-korea-computer-network-crashes.html?_r=0 | http://www.mcafee.com/us/resources/white-papers/wp-dissecting-operation-troy.pdf	PRK
71	Compromise of Australian government agencies	2013-05-27	Threat actors compromised various Australian government ministries for the purposes of espionage. Threat actors allegedly infiltrated blueprints of the Australian Security Intelligence Organization's new headquarters.	\N	\N	http://www.abc.net.au/news/2013-05-27/asio-blueprints-stolen-in-major-hacking-operation/4715960	CHN
72	NetTraveler	2013-06-04	This threat actor targets computer networks associated with Tibetan and Uighur activists for espionage purposes.	Also known as APT 21	\N	https://securelist.com/blog/research/35936/nettraveler-is-running-red-star-apt-attacks-compromise-high-profile-victims/ | https://securelist.com/blog/incidents/57455/nettraveler-is-back-the-red-star-apt-returns-with-new-tricks/	CHN
73	Sykipot	2013-09-04	This threat actor has been targeting the U.S. defense industrial base, telecommunications, computer hardware, government contractors, and aerospace firms since at least 2006. It was also seen targeting "Umbrella revolution" activists.	Also known as JS Sykipot, Backdoor Sykipot, and Maverick Panda	\N	http://blog.trendmicro.com/trendlabs-security-intelligence/sykipot-now-targeting-us-civil-aviation-sector-information/ | https://web.archive.org/web/20150322214113/https://www.sans.org/reading-room/whitepapers/malicious/detailed-analysis-sykipot-smartcard-proxy-variant-33919 | http://www.symantec.com/connect/blogs/sykipot-attacks	CHN
74	Kimsuky	2013-09-11	This threat actor targets South Korean think tanks, industry, nuclear power operators, and the Ministry of Unification for espionage purposes. Also responsible for launching aÂ launching a spear-phishing campaign targetingÂ UN officials, including those affiliated with the UN Security Council.	Also known as APT 43	Denouncement   http://www.reuters.com/article/us-nuclear-southkorea-northkorea-idUSKBN0MD0GR20150317	https://securelist.com/analysis/publications/57915/the-kimsuky-operation-a-north-korean-apt/ | http://www.reuters.com/article/us-nuclear-southkorea-northkorea-idUSKBN0MD0GR20150317 | https://www.mandiant.com/resources/mapping-dprk-groups-to-government	PRK
75	Icefog	2013-09-25	This threat actor targets government institutions, military contractors, maritime and shipbuilding groups, telecommunications operators, and others, primarily in Japan and South Korea.	Also known as Dagger Panda and possibly linked to Onion Dog	\N	http://kasperskycontenthub.com/wp-content/uploads/sites/43/vlpdfs/icefog.pdf | http://www.darkreading.com/attacks-and-breaches/java-icefog-malware-variant-infects-us-businesses/d/d-id/1113451	CHN
77	admin@338	2013-10-31	This threat actor targets prodemocratic activists and organizations in Hong Kong, European and international financial institutions, and a U.S.-based think tank.	\N	\N	https://www.fireeye.com/blog/threat-research/2013/10/know-your-enemy-tracking-a-rapidly-evolving-apt-actor.html | https://www.fireeye.com/blog/threat-research/2015/11/china-based-threat.html	CHN
78	Compromise of the Finnish Ministry of Foreign Affairs	2013-11-01	A threat actor compromised Finlandâ€™s Ministry of Foreign Affairs for espionage purposes. The threat actor specifically targeted communications between Finland and the European Union.	Believed to be the work of Turla	\N	http://www.mtv.fi/uutiset/kotimaa/artikkeli/mtv3-suomen-ulkoministerio-laajan-verkkovakoilun-kohteena-vuosia/2369718 | http://arstechnica.com/tech-policy/2013/10/finlands-foreign-ministry-gets-pwned-by-red-october-malware/ | https://yle.fi/uutiset/osasto/news/russian_group_behind_2013_foreign_ministry_hack/8591548	RUS
79	Mirage	2013-12-11	This threat actor uses phishing techniques to compromise the networks of foreign ministries of European countries for espionage purposes.	Mirage is possibly linked to the HellsingÂ threat actor. It is also known as Vixen Panda, GREF, APT 15, Playful Dragon, and Playful Taurus.Â Believed to be associated with Winnti Umbrella	\N	https://www.fireeye.com/content/dam/fireeye-www/global/en/current-threats/pdfs/wp-operation-ke3chang.pdf | http://researchcenter.paloaltonetworks.com/2016/05/operation-ke3chang-resurfaces-with-new-tidepool-malware/ | https://www.nccgroup.trust/uk/about-us/newsroom-and-events/press-releases/2018/march/new-tools-uncovered-from-hacking-group-apt15/	CHN
80	Careto	2014-02-10	This threat actor targets governments, diplomatic missions, private companies in the energy sector, and academics for espionage purposes.	Also known as Mask and Ugly Face	\N	https://securelist.com/blog/research/58254/the-caretomask-apt-frequently-asked-questions/ | http://www.wired.com/2014/02/mask/ | https://www.schneier.com/blog/archives/2014/02/the_mask_espion.html	ESP
81	Snowglobe	2014-03-21	A threat actor, confirmed to be the French government, that targets governments, companies, media organizations, military contractors, and humanitarian organizations.	Animal Farm	\N	http://www.lemonde.fr/international/article/2014/03/21/quand-les-canadiens-partent-en-chasse-de-babar_4387233_3210.html | https://apt.securelist.com/#secondPage/attack=33 | http://blogs.cfr.org/cyber/2016/09/15/shouting-at-americans-a-peek-into-french-signals-intelligence/	FRA
82	Saffron Rose	2014-05-12	This threat actor is focused on espionage and targets companies within the U.S. defense industrial base and Iranians who use anticensorship technology.	Also known as Flying Kitten, Sayad, Ajax Security Team, and Group 26	\N	https://www.fireeye.com/content/dam/fireeye-www/global/en/current-threats/pdfs/rpt-operation-saffron-rose.pdf | https://www.crowdstrike.com/blog/cat-scratch-fever-crowdstrike-tracks-newly-reported-iranian-actor-flying-kitten/index.html | https://www.nccgroup.trust/uk/about-us/newsroom-and-events/blogs/2014/july/a-new-flying-kitten/	IRN
83	Indictment of PLA officers	2014-05-19	In May 2014, the U.S. Department of Justice indicted five members of the Peopleâ€™s Liberation Army (PLA) Unit 61398, a Chinese army unit dedicated to cyber espionage. According to the Department of Justice, Unit 61398 compromised U.S. corporate networks for trade information potentially useful to Chinese state-owned enterprises.\n\nThe PLA indictments were the most direct confrontation to date between Washington and Beijing regarding Chinese government sponsorship of hacking groups. It was the first time that the U.S. Department of Justice indicted state-sponsored actors, and was part of a broader effort by the United States to halt Chinaâ€™s cyber industrial espionage programs and define an international norm against cyber espionage for commercial gain.	\N	Criminal charges   https://www.justice.gov/opa/pr/us-charges-five-chinese-military-hackers-cyber-espionage-against-us-corporations-and-labor	https://www.justice.gov/opa/pr/us-charges-five-chinese-military-hackers-cyber-espionage-against-us-corporations-and-labor	CHN
84	Charming Kitten	2014-05-28	This threat actor uses watering hole attacks and fake profiles to lure targets from the U.S. government for espionage purposes. Also believed to target scholars who study Iran, human rights organizations, and the media. At least one cybersecurity company claims that Behzah Mesri, who was indicted by the U.S. Department of Justice for compromising the networks of HBO, was a member of this threat actor group	Also known as Charming Kitten, APT 35, Newscaster, Ajax Security Team, Phosphorus, Group 83, TA453, and Cobalt Illusion. Possibly linked to Rocket Kitten	\N	http://go.crowdstrike.com/rs/281-OBQ-266/images/ReportGlobalThreatIntelligence.pdf | https://www.washingtonpost.com/world/national-security/iranian-hackers-are-targeting-us-officials-through-social-networks-report-says/2014/05/28/7cb86672-e6ad-11e3-8f90-73e071f3d637_story.html	IRN
85	Putter Panda	2014-06-10	This threat actor targets firms in the technology (communications, space, aerospace), research, defense, and government sectors in the United States for espionage purposes. The tools and infrastructure it uses overlap with PLA Unit 61398.	Also known as APT 2, PLA Unit 61486, and TG-6952	\N	http://cdn0.vox-cdn.com/assets/4589853/crowdstrike-intelligence-report-putter-panda.original.pdf | https://www.crowdstrike.com/blog/hat-tribution-pla-unit-61486/ | http://motherboard.vice.com/read/chinas-putter-panda-cyber-spies-have-been-hacking-the-us-aerospace-industry	CHN
86	Compromise of Boeing	2014-07-12	Su Bin, a Chinese national, pleaded guilty to hacking Boeing and other U.S. defense contractors for the purpose of passing confidential information to the People's Liberation Army.	\N	Criminal charges   https://www.justice.gov/opa/pr/chinese-national-pleads-guilty-conspiring-hack-us-defense-contractors-systems-steal-sensitive	http://www.cbc.ca/news/canada/british-columbia/su-bin-chinese-man-accused-by-fbi-of-hacking-in-custody-in-b-c-1.2705169 | http://www.theglobeandmail.com/news/national/vancouver-businessman-gets-jail-sentence-for-stealing-us-military-data/article30932488/ | https://www.justice.gov/opa/pr/chinese-national-pleads-guilty-conspiring-hack-us-defense-contractors-systems-steal-sensitive	CHN
87	Lotus Blossom	2014-07-28	This threat actor compromises government and military targets in Hong Kong, Japan, Taiwan, Vietnam, the Philippines, and Indonesia for espionage purposes.	Also known as Spring Dragon and Eslie	\N	http://researchcenter.paloaltonetworks.com/2015/06/operation-lotus-blossom/ | https://securelist.com/spring-dragon-updated-activity/79067/ | http://www.trendmicro.com.my/vinfo/my/security/news/cyber-attacks/esile-targeted-attack-campaign-hits-apac-governments	CHN
88	Compromise of Canada's National Research Council	2014-07-29	A threat actor compromised the networks of Canada's National Research Council and exfiltrated data for espionage purposes. The government of Canada confirmed that Chinese state-sponsored actors were responsible.	\N	Denouncement   http://news.gc.ca/web/article-en.do?nid=871449	https://web.archive.org/web/20140729142533/http://news.gc.ca/web/article-en.do?nid=871449 | http://www.cbc.ca/news/politics/chinese-cyberattack-hits-canada-s-national-research-council-1.2721241 | http://www.bbc.com/news/world-us-canada-28548925	CHN
89	Crouching Yeti	2014-07-31	Also known as Bromine. This threat actor targets companies in the education, energy, construction, information technology, and pharmaceutical sectors for the purposes of espionage. It uses malware tailored to target industrial control systems.	Also known as Energetic Bear, Dragonfly, Group 24, and Koala Team. Possibly associated with Allanite and Dymalloy.Â Believed to be behind the targeting of critical infrastructure entities in the United States and Germany, prompting both countries to issue technical alerts	\N	https://cdn.securelist.com/files/2014/07/EB-YetiJuly2014-Public.pdf | http://www.symantec.com/content/en/us/enterprise/media/security_response/whitepapers/Dragonfly_Threat_Against_Western_Energy_Suppliers.pdf | http://www.reuters.com/article/us-cybersecurity-energeticbear-idUSKBN0F722V20140702	RUS
90	Compromise of U.S. Investigations Services	2014-08-06	The contractor responsible for security clearance at the U.S. Department of Homeland Security had their networks hacked and employee information was compromised.	Related to the compromise at the Office of Personnel Management	\N	https://web.archive.org/web/20150223064255/http://usis.com/Media-Release-Detail.aspx?dpid=151 | http://bigstory.ap.org/article/427fbd5d88f5481eab35f5a8bbc534be/security-contractor-breach-not-detected-months | http://www.onapsis.com/blog/chinese-most-likely-using-one-top-three-most-common-sap-exploits-identified-onapsis-compromise	CHN
91	Turla	2014-08-07	This threat actor targets governments, militaries, and research organizations for espionage purposes.Â	Turla is also known as Snake, Venomous Bear, Uroburos, Group 88, Waterbug, and Turla Team. Estonian intelligence servicesÂ associate this group with the Russian federal security service (FSB). Turla is associated with Agent.btzÂ and believed to be behind the RUAG espionage incident, an attempted compromise of the Swiss defense ministry,Â the targeting of diplomatic missions in Eastern Europe, the targeting of South Korean actors prior to the meeting of U.S. President Donald J. Trump and North Korean leader Kim Jong-un, and the compromise of the GermanÂ and Finnish foreign ministries.Â	\N	https://securelist.com/analysis/publications/65545/the-epic-turla-operation/ | https://www.symantec.com/content/en/us/enterprise/media/security_response/whitepapers/waterbug-attack-group.pdf | https://www.washingtonpost.com/world/national-security/russian-hacker-group-exploits-satellites-to-steal-data-hide-tracks/2015/09/08/c59fa7cc-5657-11e5-b8c9-944725fcd3b9_story.html	RUS
92	Machete	2014-08-20	This threat actor targets military, government entities, and telecommunications providers, primarily in Latin America, for the purpose of espionage.	\N	\N	https://securelist.com/blog/research/66108/el-machete/ | https://www.cylance.com/en_us/blog/el-machete-malware-attacks-cut-through-latam.html	\N
93	APT 18	2014-09-02	This threat actor targets human rights groups, government entities, and companies in the pharmaceutical, medical, industrial, and information technology sectors.	Also known as Dynamite Panda, TG-0416, and TA428	\N	https://www.secureworks.com/blog/where-you-at-indicators-of-lateral-movement-using-at-exe-on-windows-7-systems | https://researchcenter.paloaltonetworks.com/2016/05/unit42-new-wekby-attacks-use-dns-requests-as-command-and-control-mechanism/	CHN
94	APT 12	2014-09-03	This threat actor targets organizations in Japan, Taiwan, and elsewhere in East Asiaâ€”including electronics manufacturers and telecommunications companiesâ€”for espionage purposes.	Also known as IXESHE, Numbered Panda, and Group 22	\N	https://www.fireeye.com/blog/threat-research/2014/09/darwins-favorite-apt-group-2.html | http://www.trendmicro.com/cloud-content/us/pdfs/security-intelligence/white-papers/wp_ixeshe.pdf | https://www.crowdstrike.com/blog/whois-numbered-panda/	CHN
95	Compromise of Community Health Systems	2014-09-08	Community Health Systems, a large hospital group in the United States, announced that its computer networks Â were compromised, leading to the exfiltration of Social Security numbers and other personal information of approximately 4.5 million people to China.	Believed to be the work of APT 18	\N	https://www.reuters.com/article/us-community-health-cybersecurity/community-health-says-data-stolen-in-cyber-attack-from-china-idUSKBN0GI16N20140818 | https://threatpost.com/apt-gang-branches-out-to-medical-espionage-in-community-health-breach/107828/	CHN
96	DragonOK	2014-09-10	This threat actor targets high-tech and manufacturing companies, primarily from Japan, for the purpose of acquiring trade secrets. In 2017, cybersecurity firms released evidence pointing to the threat actor expanding its targets to Russian and Tibetan interests.	Uses similar tools as MoafeeÂ and Rancor, possibly indicating a link between the threat actors	\N	https://web.archive.org/web/20140914215115/http://www.fireeye.com:80/blog/technical/targeted-attack/2014/09/the-path-to-mass-producing-cyber-attacks.html | https://researchcenter.paloaltonetworks.com/2017/01/unit42-dragonok-updates-toolset-targets-multiple-geographic-regions/	CHN
97	Moafee	2014-09-10	This threat actor targets militaries and governments interested in the South China Sea, including the U.S. defense industrial base.	Uses similar tools as DragonOK,Â possibly indicating a link between the two	\N	https://web.archive.org/web/20140914215115/http://www.fireeye.com:80/blog/technical/targeted-attack/2014/09/the-path-to-mass-producing-cyber-attacks.html | https://www.fireeye.com/content/dam/fireeye-www/global/en/current-threats/pdfs/wp-operation-quantum-entanglement.pdf	CHN
98	Compromise of U.S. Transportation Command Contractors	2014-09-17	A threat actor successfully compromises the networks of contractors for U.S. Transportation Command (TRANSCOM), a military command assigned with moving U.S. military personnel and assets around the world.Â	\N	Denouncement   https://www.armed-services.senate.gov/press-releases/sasc-investigation-finds-chinese-intrusions-into-key-defense-contractors	https://www.armed-services.senate.gov/press-releases/sasc-investigation-finds-chinese-intrusions-into-key-defense-contractors	CHN
99	Fake Occupy Central apps	2014-09-17	Threat actor targeted pro-democracy activists by enticing them to download and install malware-laden Android apps, allowing the threat actors to remotely track and record conversations on compromised phones.	\N	\N	http://www.scmp.com/news/hong-kong/article/1594667/fake-occupy-central-app-targets-activists-smartphones | http://www.nytimes.com/2014/10/02/business/protesters-are-targets-of-scrutiny-through-their-phones.html	CHN
100	Axiom	2014-09-24	This threat actor compromises a range of actors of espionage purposes, namely government agencies in Asia and the West, circuit manufacturers, networking equipment manufacturers, internet companies, software vendors, journalists, nongovernmental organizations, law firms, telecommunication firms, venture capitalists, and academic institutions.	Believed to be closely linked to, though distinct from, Winnti.	\N	http://www.novetta.com/wp-content/uploads/2014/11/Executive_Summary-Final_1.pdf | http://kasperskycontenthub.com/wp-content/uploads/sites/43/vlpdfs/winnti-more-than-just-a-game-130410.pdf | https://attack.mitre.org/groups/G0044/	CHN
318	Compromise of Amnesty International Hong Kong	2019-04-15	This threat actor compromised Amnesty International Hong Kong's system to steal the personal information of supporters.	APTs associated with Beijing	\N	https://www.amnesty.org/en/latest/news/2019/04/state-sponsored-cyber-attack-hong-kong/	CHN
101	Compromise of iCloud in China	2014-10-21	A threat actor compromised Apple's iCloud service in China and intercepted user names and passwords of targeted iCloud users.	\N	\N	https://en.greatfire.org/blog/2014/oct/china-collecting-apple-icloud-data-attack-coincides-launch-new-iphone | http://www.netresec.com/?page=Blog&month=2014-10&post=Chinese-MITM-Attack-on-iCloud | https://www.washingtonpost.com/news/the-switch/wp/2014/10/21/apples-icloud-service-suffers-cyber-attack-in-china-putting-passwords-in-peril/	CHN
102	Compromise of the U.S. State Department	2014-10-28	A threat actor compromised the unclassified network of the State Department for espionage purposes.	Believed to be the work of the Dukes	\N	http://www.reuters.com/article/us-cybersecurity-statedept-idUSKCN0J11BR20141117 | http://www.nextgov.com/cybersecurity/2014/11/state-department-hacked-same-time-white-house/99131/ | http://www.bbc.com/news/technology-29817644	RUS
103	Sandworm	2014-11-03	This threat actor targets industrial control systems, using a tool called Black Energy, associated with electricity and power generation for espionage, denial of service, and data destruction purposes. Some believe that the threat actor is linkedÂ to the 2015 compromise of the Ukrainian electrical gridÂ and a distributed denial of service priorÂ to the Russian invasion of Georgia.Â \n\nIn 2018, Germanyâ€™s domestic intelligence agency released a technical alert about this threat actor,Â and the United Kingdom attributed the actor to Russian military intelligence.\n\nIn May 2020, the NSA publicly accused the group of targeting email servers worldwide.	Also known as Voodoo Bear, and Electrum. Believed to be responsible for the 2008 DDoS attacks in Georgia and the 2015Â Ukraine power grid outage.Â Code used by this threat actor was also found in the alleged Russian compromise of networking equipment. There is possible overlap between Black Energy and the threat actor behind the compromise of the 2018 Winter Olympics.	\N	https://securelist.com/blog/research/67353/be2-custom-plugins-router-abuse-and-target-profiles/ | https://www.isightpartners.com/2016/01/ukraine-and-sandworm-team/ | https://www.wired.com/2014/10/russian-sandworm-hack-isight/	RUS
104	Compromise of the U.S. Postal Service	2014-11-09	A threat actor compromised the networks of the U.S. Postal Service and gained access to employee data.	\N	\N	http://about.usps.com/news/testimony/2014/pr14_day1119a.pdf | http://www.washingtonpost.com/blogs/federal-eye/wp/2014/11/10/china-suspected-of-breaching-u-s-postal-service-computer-networks/ | http://www.wsj.com/articles/u-s-postal-service-says-it-was-victim-of-data-breach-1415632126	CHN
105	Compromise of the U.S. National Oceanic and Atmospheric Administration	2014-11-12	Threat actors accessed weather network data	\N	\N	https://www.washingtonpost.com/local/chinese-hack-us-weather-systems-satellite-network/2014/11/12/bef1206a-68e9-11e4-b053-65cea7903f2e_story.html | https://www.washingtonpost.com/blogs/capital-weather-gang/wp/2014/10/22/weather-service-stops-receiving-satellite-data-issues-warning-about-forecast-reliability/	CHN
106	Regin	2014-11-24	A threat actor, using a tool dubbed Regin, compromised telecommunications networks and collected information about how those networks operate to facilitate espionage on other targets such as governments, financial institutions, and academics.	Believed to be the work of the Equation Group	\N	https://securelist.com/blog/research/67741/regin-nation-state-ownage-of-gsm-networks/ | http://www.spiegel.de/international/world/regin-malware-unmasked-as-nsa-tool-after-spiegel-publishes-source-code-a-1015255.html | http://www.symantec.com/content/en/us/enterprise/media/security_response/whitepapers/regin-analysis.pdf	\N
107	Operation Cleaver	2014-12-02	This threat actor targets governments and private sector entities for espionage and sabotage purposes. It is believed to be responsible for compromising U.S. Navy computers at the Navy Marine Corps Intranet in San Diego, the U.S. energy company Calpine Corporation, Saudi Aramco, Pemex, Qatar Airways, and Korean Air (http://www.reuters.com/article/2014/12/02/us-cybersecurity-iran-idUSKCNâ€¦)	Also known as Cutting Kitten and Group 41	\N	https://cdn2.hubspot.net/hubfs/270968/assets/Cleaver/Cylance_Operation_Cleaver_Report.pdf | https://www.crowdstrike.com/blog/whois-clever-kitten/ | https://www.secureworks.com/research/suspected-iran-based-hacker-group-creates-network-of-fake-linkedin-profiles	IRN
108	Compromise of Sony Pictures Entertainment	2014-12-03	Threat actors compromised the networks of Sony Pictures Entertainment, destroyed data, and publicly released employee emails. The United States attributed the incident to North Korea, which is believed to have staged the attack to prevent Sony from releasing the film The Interview, which depicts an assassination plot against North Korean leader Kim Jong-un.\n\nThe compromise of Sony Pictures was the first cyber incident to be formally condemned by a U.S. president. The incident also prompted the United States to sanction certain North Korean individuals and organizations, denying them access to U.S. financial institutions.\n\nIn September 2018, the U.S. Department of Justice announced criminal charges alleging that North Korean entities were responsible for this incident.	Believed to be the work of the Lazarus Group	Sanctions   https://www.whitehouse.gov/the-press-office/2015/01/02/executive-order-imposing-additional-sanctions-respect-north-korea	https://www.wired.com/2014/12/sony-hack-what-we-know/ | http://www.nytimes.com/2015/01/19/world/asia/nsa-tapped-into-north-korean-networks-before-sony-attack-officials-say.html?_r=0 | https://www.justice.gov/opa/press-release/file/1092091/download	PRK
109	Attempted compromise of Ukrainian email accounts	2014-12-09	A threat actor attempted to compromise email accounts in Ukraine for espionage purposes.	\N	Denouncement   http://www.sbu.gov.ua/sbu/control/en/publish/article?art_id=138949&amp;cat_id=35317	https://web.archive.org/web/20150502195833/http://www.sbu.gov.ua:80/sbu/control/en/publish/article?art_id=131264&cat_id=131098	RUS
110	Compromise of the Sands Casino	2014-12-12	Threat actors launched a denial of service attack and wiped data from the computer networks at the Sands Casino in Las Vegas.	\N	Denouncement   http://www.bloomberg.com/news/articles/2015-02-26/iran-behind-cyber-attack-on-adelson-s-sands-corp-clapper-says	https://web.archive.org/web/20170518141232/https://www.bloomberg.com/news/articles/2014-12-11/nuke-remark-stirred-hack-on-sands-casinos-that-foreshadowed-sony | http://www.bloomberg.com/news/articles/2014-12-11/iranian-hackers-hit-sheldon-adelsons-sands-casino-in-las-vegas	IRN
111	Attack on a German steel plant	2014-12-22	A threat actor compromised an unnamed steel mill by accessing the plant's business network and working its way into production networks and the systems controlling plant equipment. The compromise causes one of plant's furnaces to shut down.	\N	\N	https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/Securitysituation/IT-Security-Situation-in-Germany-2014.pdf?__blob=publicationFile&v=3 | https://ics.sans.org/media/ICS-CPPE-case-Study-2-German-Steelworks_Facility.pdf | http://www.wired.com/2015/01/german-steel-mill-hack-destruction/	\N
275	Targeting of organizations associated with trade activity with China	2018-08-16	A threat actor is targeting multiple organizations with trade ties to China, including those connected with Chinaâ€™s Belt and Road Initiative. The actor also targets organizations in advance of officialsâ€™ meetings with Chinese trade officials.	\N	\N	https://www.recordedfuture.com/chinese-cyberespionage-operations/	CHN
112	Compromise of Anthem	2015-02-06	A threat actor compromised a U.S. health insurance company, resulting in compromised personal data on eighty million customers.	Believed to be the work of Deep Panda	Criminal charges   https://www.justice.gov/opa/press-release/file/1161466/download	http://money.cnn.com/2015/02/04/technology/anthem-insurance-hack-data-security/ | http://www.nytimes.com/2015/02/05/business/hackers-breached-data-of-millions-insurer-says.html | http://www.usatoday.com/story/tech/2015/02/04/health-care-anthem-hacked/22900925/	CHN
113	Equation Group	2015-02-16	In 2015, Moscow-based Kaspersky Lab published a report on the Equation Group, a threat actor active since 2001 [PDF]. It was responsible for infecting approximately five hundred systems in at least forty-two countries. The malware used by Equation Group had the ability to reprogram hard drives and then self-destruct, which made the operations effectively invisible and indestructible. Targeted systems ranged from the private to the public sector, from energy departments to military operations to media outlets.\n\nThe tools and scope of the Equation Group suggest that it is one of the most sophisticated threat actors operating in cyberspace. Many believe that Equation Group is a state-sponsored entity, such as the U.S. National Security Agency or a joint effort between it and its Five Eyes allies.	Also known as Tilded Team, it is associated with Flame, Stuxnet, Regin, Gauss, and Duqu.	\N	https://securelist.com/blog/research/68750/equation-the-death-star-of-malware-galaxy/ | http://www.reuters.com/article/us-usa-cyberspying-idUSKBN0LK1QV20150216 | http://arstechnica.com/security/2015/02/how-omnipotent-hackers-tied-to-the-nsa-hid-for-14-years-and-were-found-at-last/	USA
114	Targeting of Ukrainian law enforcement and government officials	2015-03-13	A threat actor attempted to compromise Ukrainian officials in government and law enforcement for espionage purposes. Ukrainian intelligence claims this was done in support of Russian-backed military activities in eastern Ukraine.	\N	Denouncement   http://www.sbu.gov.ua/sbu/control/en/publish/article?art_id=138949&amp;cat_id=35317	https://web.archive.org/web/20150319104801/http://www.sbu.gov.ua/sbu/control/en/publish/article?art_id=138949&cat_id=35317	RUS
115	Disruption of GitHub	2015-03-27	A threat actor launched a denial of service attack against GitHub to prevent access to internet content banned in China, such as the New York Times. The incident was the first in which threat actors, believed to be associated with the government of China, used a tool dubbed the Great Cannon.	\N	\N	http://arstechnica.com/security/2015/04/ddos-attacks-that-crippled-github-linked-to-great-firewall-of-china/ | https://citizenlab.org/2015/04/chinas-great-cannon/ | http://www.techrepublic.com/article/chinese-government-linked-to-largest-ddos-attack-in-github-history/	CHN
116	Compromise of unclassified White House networks	2015-04-07	Threat actors compromised unclassified White House networks using access from compromised networks at the State Department.	Suspected to be the work of the Dukes	\N	http://www.usatoday.com/story/news/2015/04/07/cnn-reports-white-house-hacked/25432021/ | http://www.forbes.com/sites/thomasbrewster/2015/04/08/russians-hacked-white-house-cnn/#44f700cf2c68 | http://www.nytimes.com/2015/04/26/us/russian-hackers-read-obamas-unclassified-emails-officials-say.html?_r=0	RUS
117	Compromise of TV5 Monde	2015-04-09	In May 2015, threat actors compromised French television network TV5 Monde, disrupting broadcasts for three hours and gaining access to the networkâ€™s social media accounts. A group allegedly allied with the self-declared Islamic State and calling itself the Cyber Caliphate initially claimed responsibility for the incident. However, later investigations revealed links to Russian hacking group APT 28.\n\nTV5 Monde is an example of a â€œfalse flagâ€ operation, whereby a threat actor tries to mask its identity by leaving clues or attributes that would cause the victim to pin the blame on someone else. The threat actors behind TV5 Monde were successful enough in their flagging to lead French authorities to believe the incident was a terrorist attack. It is unknown why Russia would have conducted a false flag operation in France disguising itself as the Islamic State.Â \n\nIn October 2018, the UK government announced that this incident was the work of Russian military intelligence.	Suspected to be the work of APT 28	Denouncement   http://www.thelocal.fr/20150409/frances-tv5-monde-isis-cyberattack-charlie-hebdo	https://www.theguardian.com/world/2015/apr/09/french-tv-network-tv5monde-hijacked-by-pro-isis-hackers | http://www.lexpress.fr/actualite/medias/piratage-de-tv5-monde-la-piste-russe_1687673.html | https://www.crowdstrike.com/blog/bears-midst-intrusion-democratic-national-committee/	RUS
118	APT 30	2015-04-12	This threat actor uses spear-phishing techniques to target government and private sector agencies in the South China Sea region.	Also known as Naikon, PLA Unit 78020, Lotus Panda. Possibly responsible for the JadeRAT tool.Â	\N	https://www2.fireeye.com/rs/fireye/images/rpt-apt30.pdf | https://securelist.com/analysis/publications/69953/the-naikon-apt/ | http://cdn2.hubspot.net/hubfs/454298/Project_CAMERASHY_ThreatConnect_Copyright_2015.pdf?t=1443030820943&submissionGuid=81f1c199-859f-41e9-955b-2eec13777720	CHN
119	Hellsing	2015-04-15	This threat actor uses spear-phishing techniques to compromise diplomatic targets in Southeast Asia, India, and the United States. It also seems to have targeted the APT 30.	Possibly uses the same infrastructure asÂ Mirage	\N	https://securelist.com/analysis/publications/69567/the-chronicles-of-the-hellsing-apt-the-empire-strikes-back/ | http://arstechnica.com/security/2015/04/elite-cyber-crime-group-strikes-back-after-attack-by-rival-apt-gang/	CHN
120	Gamaredon	2015-04-28	A Russian-linked threat group known as Gamaredon uses custom-developed malware in attacks aimed at Ukraine. The group has been active since at least 2013. Also known as Invisimole.	Also known as the Gamaredon Group andÂ Primitive Bear.	\N	https://www.securityweek.com/gamaredon-group-uses-custom-malware-ukraine-attacks | https://unit42.paloaltonetworks.com/unit-42-title-gamaredon-group-toolset-evolution/ | https://www.lookingglasscyber.com/wp-content/uploads/2015/08/Operation_Armageddon_Final.pdf	RUS
121	APT 17	2015-05-14	This threat actor targets U.S. government entities, the defense industrial base, law firms, information technology companies, resource extraction companies, and nongovernmental organizations.Â Ethical hacking group Intrusion Truth doxed three members of this threat actor: two hackers plus the head of four Chinese companies who is also believed to be an officer of the Chinese Ministry of State Security (MSS). The hackers are believed to be operating as contractors for the Jinan bureau of the Chinese MSS, where they carry out on-demand hacking operations.	Also known as Deputy Dog and Axiom.Â Believed to be associated with Winnti Umbrella	\N	https://www2.fireeye.com/rs/fireye/images/APT17_Report.pdf	CHN
122	Compromise of networks in the Saudi government ministries	2015-05-21	A threat actor compromised the networks of several Saudi government ministries for the purposes of espionage and doxing.	Believed to be the work of Saffron Rose	\N	http://en.farsnews.com/newstext.aspx?nn=13940231000544 | https://www.buzzfeed.com/sheerafrenkel/who-is-the-yemen-cyber-army?utm_term=.jgnOjy5pK#.vmO93vWzl | http://motherboard.vice.com/read/theres-evidence-the-yemen-cyber-army-is-actually-iranian	IRN
123	Compromise of the networks at the German parliament (Bundestag)	2015-05-29	A threat actor compromised the networks of the German parliament for the purpose of espionage.Â In May 2020, Germanyâ€™s federal prosecutor issued an arrest warrant against Russian citizen Dmitry Badin, who is believed to be a member of Russiaâ€™s elite hacking unit, APT 28. Afterward, Germany asked European Union governments to impose the blocâ€™s first cyber sanctions on Badin.	Believed to be the work of APT 28	Denouncement   http://www.reuters.com/article/us-germany-russia-cyber-idUSKCN0Y41FC	http://www.dw.com/en/data-stolen-during-hack-attack-on-german-parliament-berlin-says/a-18486900 | http://www.reuters.com/article/us-germany-russia-cyber-idUSKCN0Y41FC | http://www.wsj.com/articles/german-parliament-struggles-to-purge-hackers-from-computer-network-1434127532	RUS
124	Ocean Lotus	2015-05-31	This threat actor,Â known to use watering-hole attacks to compromise victims, targets organizations of interest to the Vietnamese government for espionage purposes. Victims have included human rights organizations, research institutes and maritime construction firms in China, and media organizations. Also believedÂ to have been responsible for disclosing confidential FilipinoÂ government documents.Â	Also known as APT 32	\N	https://ti.360.com/upload/report/file/OceanLotus_Report-en-6.2.2.pdf | https://www.fireeye.com/blog/threat-research/2017/05/cyber-espionage-apt32.html | https://www.wired.com/2017/05/close-look-notorious-apt32-hacking-group-action/	VNM
125	Compromise of the Japanese pension system	2015-06-01	A threat actor compromised the networks of the Japan Pension Service and gained access to the pension records of over 1.25 million individuals.	Linked to Blue Termite	\N	http://www.reuters.com/article/us-japan-pensions-attacks-idUSKBN0OH1OP20150601 | http://www.japantimes.co.jp/news/2015/06/01/national/crime-legal/japan-pension-system-hacked-1-25-million-cases-personal-data-leaked/#.Vw5ajfkrKUk | http://www.securityweek.com/blue-termite-apt-targets-japanese-organizations	\N
126	Goblin Panda	2015-06-01	This threat actor targets government agencies and entities in the defense and energy sectors in Southeast Asia with an interest in issues related to tensions in the South China Sea.	Also known as Earth Zhulong and 1937CN.	\N	https://www.crowdstrike.com/blog/rhetoric-foreshadows-cyber-activity-in-the-south-china-sea/ | https://www.crowdstrike.com/blog/meet-crowdstrikes-adversary-of-the-month-for-august-goblin-panda/	CHN
127	Compromise of a Pentagon legacy system	2015-06-04	A threat actor compromised a legacy unclassified network at the Department of Defense.	Suspected to be the work of the Dukes	Denouncement   http://www.defense.gov/News/Transcripts/Transcript-View/Article/607043	http://www.defense.gov/News/Transcripts/Transcript-View/Article/607043 | http://www.cnn.com/2015/04/23/politics/russian-hackers-pentagon-network/ | https://fcw.com/Articles/2015/04/23/Carter-Russian-hack.aspx	RUS
128	Duqu 2.0	2015-06-10	A threat actor, using a tool dubbed Duqu 2.0, targeted individuals and companies linked to the P5+1 (the five permanent member states of the UN Security Council, plus Germany), which was conducting negotiations on Iran's nuclear program.	Associated with Duqu. Believed to have been the tool used to compromise Kaspersky Labs.	\N	https://securelist.com/blog/research/70504/the-mystery-of-duqu-2-0-a-sophisticated-cyberespionage-actor-returns/ | https://securelist.com/files/2015/06/The_Mystery_of_Duqu_2_0_a_sophisticated_cyberespionage_actor_returns.pdf | http://www.wsj.com/articles/spy-virus-linked-to-israel-targeted-hotels-used-for-iran-nuclear-talks-1433937601	ISR
129	APT 3	2015-06-23	This threat actor targets and compromises entities in the defense, construction, technology, and transportation sectors. Up until 2015, it was primarily focused on U.S. and UK entities, but it shifted to Hong Kongâ€“based targets afterward.Â The U.S. Department of Justice indicted three members of this threat actor group in November 2017 for compromising the networks of three U.S. companies.	Also known as UPS, Gothic Panda, Buckeye, and Boyusec	\N	https://www.fireeye.com/blog/threat-research/2015/06/operation-clandestine-wolf-adobe-flash-zero-day.html | http://www.secureworks.com/resources/blog/research/threat-group-0110-targets-manufacturing-and-financial-organizations-via-phishing/ | http://www.symantec.com/connect/blogs/buckeye-cyberespionage-group-shifts-gaze-us-hong-kong	CHN
130	Compromise at the Office of Personnel Management	2015-07-10	A threat actor compromised the networks of the U.S. Office of Personnel Management, exposing the data of at least 22.1 million people who have applied for a U.S. security clearance.	Suspected to be the work of Deep Panda	Unknown   http://www.nytimes.com/2015/08/01/world/asia/us-decides-to-retaliate-against-chinas-hacking.html?_r=0	http://www.nytimes.com/2014/07/10/world/asia/chinese-hackers-pursue-key-data-on-us-workers.html?_r=0 | http://www.tripwire.com/state-of-security/security-data-protection/cyber-security/the-opm-breach-timeline-of-a-hack/ | https://www.washingtonpost.com/news/federal-eye/wp/2015/07/09/hack-of-security-clearance-system-affected-21-5-million-people-federal-authorities-say/	CHN
131	Compromise of an unclassified network associated with the U.S. Joint Chiefs of Staff	2015-07-28	A threat actor compromised an unclassified network used by the U.S. Joint Chiefs of Staff for espionage purposes.	Believed to be the work of APT 28	\N	http://www.cnn.com/2015/07/28/politics/pentagon-takes-computer-system-offline/ | http://www.cnbc.com/2015/08/06/russia-hacks-pentagon-computers-nbc-citing-sources.html | http://www.wsj.com/articles/nsa-chief-says-cyberattack-at-pentagon-was-sophisticated-persistent-1441761541	RUS
132	Compromise of United Airlines	2015-07-29	A threat actor compromised the network of United Airlines for espionage purposes, gaining access to flight manifests.	Suspected to be the work of Deep Panda	\N	https://web.archive.org/web/20170112223302/https://www.bloomberg.com/news/articles/2015-07-29/china-tied-hackers-that-hit-u-s-said-to-breach-united-airlines | https://www.sans.org/reading-room/whitepapers/breaches/united-airlines-2015-data-breach-suggested-near-mid-long-term-mitigating-actions-th-36452	CHN
133	Emissary Panda	2015-08-05	This threat actor compromises web pages to lure targets for espionage purposes. It focuses on the aerospace, automotive, technology, and energy sectors, primarily in the United States and United Kingdom.	Also known as TG-3390, APT 27, TEMP.Hippo, andÂ LuckyMouse.Â Believed to have been responsible for the compromise of a Mongolian data center.	\N	https://www.secureworks.com/research/threat-group-3390-targets-organizations-for-cyberespionage | https://www.erai.com/CustomUploads/ca/wp/2015_12_wp_operation_iron_tiger.pdf | https://www.threatconnect.com/blog/threatconnect-discovers-chinese-apt-activity-in-europe/	CHN
171	Shamoon 2.0	2016-12-01	A threat actor used malware known as Shamoon 2.0 to exfiltrate and delete data from computers in the Saudi transportation sector.	Believed to have been partially the work of Chrysene	\N	https://www.bloomberg.com/news/articles/2016-12-01/destructive-hacks-strike-saudi-arabia-posing-challenge-to-trump | https://www.fireeye.com/blog/threat-research/2016/11/fireeye_respondsto.html | https://securelist.com/blog/research/77725/from-shamoon-to-stonedrill/	\N
380	Continued targeting of cryptocurrency businesses	2020-01-08	The North Korean hackers renewed attacks against unnamed cryptocurrency businesses to steal cryptocurrency for financial gain.	Lazarus Group	\N	https://securelist.com/operation-applejeus-sequel/95596/	PRK
134	Blue Termite	2015-08-20	This threat actor targets Japanese entities in the government, manufacturing, finance, space, education, food, and medical sectors for espionage purposes.	This threat actor is believed to have been responsible for the Japan Pension Service incident. It is also known as EmdiviÂ and Cloudy Omega.	\N	https://web.archive.org/web/20160303010953/http://www.kaspersky.com/about/news/virus/2015/Blue-Termite-A-Sophisticated-Cyber-Espionage-Campaign-is-After-High-Profile-Japanese-Targets | http://www.symantec.com/connect/blogs/operation-cloudyomega-ichitaro-zero-day-and-ongoing-cyberespionage-campaign-targeting-japan | http://blog.trendmicro.com/trendlabs-security-intelligence/attackers-target-organizations-in-japan-transform-local-sites-into-cc-servers-for-emdivi-backdoor/	\N
135	Compromise of the Seoul subway system	2015-10-05	A threat actor compromised networks associated with Seoul's subway system.	Believed to be the work of the same actors behind Dark SeoulÂ and possibly linked to Onion Dog	Denouncement   http://www.koreaherald.com/view.php?ud=20151005001125	http://www.koreaherald.com/view.php?ud=20151005001125	PRK
136	Compromise of the Permanent Court of Arbitration's website	2015-10-16	A threat actor compromised the website of the Permanent Course of Arbitration for espionage purposes, intending to compromise visitors to the website.	\N	\N	https://web.archive.org/web/20151031022526/https://threatconnect.com/china-hacks-the-peace-palace-all-your-eezs-are-belong-to-us/ | https://web.archive.org/web/20170519164504/https://www.bloomberg.com/news/articles/2015-10-15/chinese-cyber-spies-fish-for-enemies-in-south-china-sea-dispute	CHN
137	Targeting of Ugandan political opposition members, journalists, and activists	2015-10-16	The government of Uganda, under the Yoweri Museveni administration, used FinFisher, an advanced spyware developed by Gamma Group, to quell political unrest that resulted from allegations of corruption and police brutality after the 2011 general election.	The government of Uganda	\N	https://www.theverge.com/2015/10/16/9549151/uganda-finfisher-surveillance-spyware-privacy-international | https://privacyinternational.org/sites/default/files/2017-12/Uganda_Report_1.pdf	\N
138	Compromise of South Korean government computers (2015)	2015-10-20	A threat actor compromised government networks affiliated with members of the South Korean parliament. The threat actor also attempted to compromise the Foreign Ministry, Defense Ministry, and the Blue House.	\N	Denouncement   http://www.upi.com/Top_News/World-News/2015/10/20/Spy-agency-North-Korea-hackers-stole-sensitive-South-Korean-data/9041445353950/	http://www.upi.com/Top_News/World-News/2015/10/20/Spy-agency-North-Korea-hackers-stole-sensitive-South-Korean-data/9041445353950/ | http://www.scmagazine.com/north-korean-hackers-breach-south-koreas-executive-office-servers/article/448582/	PRK
139	Attempted compromise of the Dutch organization investigating the crash of flight MH17	2015-10-22	A threat actor attempted to compromise the networks of the Dutch Safety Board, the group charged with investigating the crash of Malaysia Airlines Flight 17, which crashed in Ukraine.	Possibly attributed to APT 28	\N	http://blog.trendmicro.com/trendlabs-security-intelligence/pawn-storm-targets-mh17-investigation-team/ | http://www.nu.nl/internet/4150895/hackers-vielen-onderzoeksraad-rond-publicatie-rapport-mh17.html	RUS
140	Rocket Kitten	2015-11-09	This threat actor targets defense contractors and academic institutions in Israel, European government agencies, and civil society actors. It seeks out material related to diplomacy, defense, security, journalism, and human rights for espionage purposes.	PossiblyÂ linked toÂ Saffron Rose	\N	http://blog.checkpoint.com/wp-content/uploads/2015/11/rocket-kitten-report.pdf | https://www.trendmicro.com/cloud-content/us/pdfs/security-intelligence/white-papers/wp-the-spy-kittens-are-back.pdf | https://citizenlab.org/2015/08/iran_two_factor_phishing/	IRN
141	Targeting of the government of Thailand	2015-11-24	A threat actor used a tool called Bookworm to compromise government agencies in Thailand, for the purpose of espionage.	Believed to be the work ofÂ Winnti Umbrella	\N	https://researchcenter.paloaltonetworks.com/2015/11/attack-campaign-on-the-government-of-thailand-delivers-bookworm-trojan/ | https://researchcenter.paloaltonetworks.com/2015/11/bookworm-trojan-a-model-of-modular-architecture/ | https://401trg.com/burning-umbrella/	CHN
142	Compromise of social media accounts of State Department officials	2015-11-24	A threat actor compromised social media accounts of junior State Department staff to launch spear-phishing campaigns for espionage purposes.	\N	\N	http://www.wsj.com/articles/u-s-detects-flurry-of-iranian-hacking-1446684754 | http://www.nytimes.com/2015/11/25/world/middleeast/iran-hackers-cyberespionage-state-department-social-media.html	IRN
143	Network compromise at the Australian Bureau of Meteorology	2015-12-01	A threat actor compromised the networks of Australia's Bureau of Meteorology for espionage purposes.	\N	\N	http://www.abc.net.au/news/2015-12-02/china-blamed-for-cyber-attack-on-bureau-of-meteorology/6993278 | http://www.reuters.com/article/us-australia-cyber-idUSKCN12C06J | https://www.acsc.gov.au/publications/ACSC_Threat_Report_2016.pdf	CHN
144	Chafer	2015-12-07	This threat actor targets organizations in the aerospace, technology, telecommunications, and engineering sectors for the purpose of espionage.	Believed to use similar tools and infrastructure as OilRig	\N	https://www.symantec.com/blogs/threat-intelligence/chafer-latest-attacks-reveal-heightened-ambitions | https://www.symantec.com/connect/blogs/iran-based-attackers-use-back-door-threats-spy-middle-eastern-targets	IRN
145	Compromise of a power grid in eastern Ukraine	2015-12-23	In December 2015, a threat actor compromised power distribution companies in western Ukraine, causing a power outage for more than 230,000 residents. Several control centers were targeted by suspected Russian hackers, who were able to siphon operator credentials and gain access to the power grid for the Ivano-Frankivsk region. The power outage lasted as long as six hours in some areas. During the outage, threat actors also flooded customer services phone lines with calls to prevent customers from reporting the incident.\n\nThe compromise of the Ukrainian power grid was an escalation from previous disruptive incidents and the first confirmed cyber operation to successfully take down energy infrastructure. The incident set an ominous precedent for the security of power grids around the world. The electricity distribution system in Ukraine was again targeted in 2016.	Possible link to Sandworm.	Denouncement   http://www.reuters.com/article/us-ukraine-cybersecurity-idUSKCN0VL18E	https://ics.sans.org/blog/2016/01/09/confirmation-of-a-coordinated-attack-on-the-ukrainian-power-grid | https://ics.sans.org/media/E-ISAC_SANS_Ukraine_DUC_5.pdf | https://www.wired.com/2016/03/inside-cunning-unprecedented-hack-ukraines-power-grid/	RUS
172	Warning of impending incident on Russian banking network	2016-12-02	Russian authorities warned that a foreign intelligence agency was seeking to compromise its banking sector.	\N	\N	http://www.fsb.ru/fsb/press/message/single.htm%21id%3D10438041%40fsbMessage.html | http://www.reuters.com/article/us-russia-cyberattack-banks-idUSKBN13R0NG	\N
276	Cobalt Dickens	2018-08-24	This threat actor targets universities around the world for espionage purposes.	Also known as the Silent Librarian. Believed to be associated with the Mabna Institute.	\N	https://www.secureworks.com/blog/back-to-school-cobalt-dickens-targets-universities	IRN
146	OilRig	2016-01-05	A threat actor believed to be Iran that targets private-sector and government entities for the purpose of espionage.Â In October 2019, revealed to have been compromised by Turla. Some operations previously attributed to the group may be Turla false flags.	Also known as Twisted Kitten and Crambus; possibly related to Magic Hound,Â APT 34, and Chrysene.Â Believed to use similar tools and infrastructure as Chafer.Â  The group has also been connected to SiameseKitten.	\N	https://researchcenter.paloaltonetworks.com/2016/05/the-oilrig-campaign-attacks-on-saudi-arabian-organizations-deliver-helminth-backdoor/ | https://www.gov.il/en/Departments/publications/reports/attack_il | https://www.forbes.com/sites/thomasbrewster/2017/02/15/oilrig-iran-hackers-cyberespionage-us-turkey-saudi-arabia/#381fa5df468a	IRN
147	Compromise of Burmese government websites	2016-01-12	A threat actor compromised Burmese websites in an attempt to compromise visitors to those websites for espionage purposes.	\N	\N	https://citizenlab.org/2015/10/targeted-attacks-ngo-burma/ | https://www.arbornetworks.com/blog/asert/wp-content/uploads/2016/01/ASERT-Threat-Intelligence-Brief-2015-08-Uncovering-the-Seven-Point-Dagger.pdf | http://researchcenter.paloaltonetworks.com/2015/06/evilgrab-delivered-by-watering-hole-attack-on-president-of-myanmars-website/	\N
148	Spyware linked to Indonesia found in proxy servers in Australia	2016-01-23	A threat actor used FinFisher, also known as FinSpy, to infect mobile phones and computers and place targets under surveillance. The threat actor, allegedly the Indonesian government, used a proxy server inside the Global Switch Sydney East data center in Ultimo, Australia, to obscure their identity.	Indonesia	\N	https://www.zdnet.com/article/finfisher-spyware-linked-to-indonesian-government-found-in-sydney-report/ | https://www.abc.net.au/news/2016-01-26/notorious-spyware-used-to-take-over-computers-found-in-sydney/7114734	IDN
149	Lazarus Group	2016-02-01	This threat actor targets and compromises entities primarily in South Korea and South Korean interests for espionage, disruption, and destruction. It has also been known to conduct cyber operations for financial gain, including targeting cryptocurrency exchanges. In 2018, the U.S. Department of Homeland Security issued a malware analysis report on a tool called Typeframe used by the Lazarus Group.\n\nIn September 2018, the U.S. Department of Justice criminally charged and sanctioned Park Jin-hyok and Chosun Expo Joint Venture, alleged members of this threat actor.	Believed to be responsible for Dark Seoul, Ten Days of Rain, the Sony Pictures Entertainment attack,Â the SWIFT-related bank heists,Â WannaCry, andÂ Operation GhostSecret. Believed to use the same tools as Covellite.Â Known to the U.S. government as Hidden Cobra.Â Also known as BlueNoroff and Temp.Hermit.	Sanctions   https://fcw.com/articles/2019/09/13/dprk-cyber-sanctions-johnson.aspx	https://www.operationblockbuster.com/wp-content/uploads/2016/02/Operation-Blockbuster-Report.pdf | https://securelist.com/blog/sas/77908/lazarus-under-the-hood/ | https://www.us-cert.gov/ncas/alerts/TA17-164A	PRK
150	Targeting of the Islamic State group	2016-02-28	The United States announced that it would conduct offensive cyber operations against the Islamic State with a view to disrupting its ability to recruit, communicate with, and exercise command and control over its fighters.	Believed to be associated with the United Kingdomâ€™s cyber operations against the Islamic State, revealed in 2018.	\N	http://www.npr.org/templates/transcript/transcript.php?storyId=468446138 | https://www.nytimes.com/2016/04/25/us/politics/us-directs-cyberweapons-at-isis-for-first-time.html | https://www.nytimes.com/2017/06/12/world/middleeast/isis-cyber.html	USA
151	Denial of service incident against media websites in Sweden	2016-03-19	A threat actor launched a denial of service attack on ten news websites in Sweden, triggering a local police investigation. U.S. diplomatic cables later revealed that the United States suspected that Russia was responsible for the incident.	\N	\N	https://web.archive.org/web/20161224075821/https://polisen.se/Aktuellt/Nyheter/2016/Jan-Mars/Mars/Inledd-forundersokning-med-anledning-av-it-attacker/ | https://www.newsweek.com/major-cyber-attacks-false-propaganda-swedish-media-438881 | https://www.buzzfeednews.com/article/kevincollier/2016-sweden-ddos-expressen-hack-russia-cables	RUS
152	Unnamed Actor	2016-04-13	This threat actor compromises civil society groups the Chinese Communist Party views as hostile to its interests, such as Tibetan, Uyghur, Hong Kong, and Taiwanese activist. The threat actor also targeted the Myanmar electoral commission.	\N	\N	https://www.arbornetworks.com/blog/asert/four-element-sword-engagement/ | https://citizenlab.org/2016/04/between-hong-kong-and-burma/	CHN
153	Prince of Persia	2016-05-02	This threat actor targets governments and businesses of multiple countries, including the United States, Israel, and Denmark.	\N	\N	http://researchcenter.paloaltonetworks.com/2016/05/prince-of-persia-infy-malware-active-in-decade-of-targeted-attacks/ | https://fe-ddis.dk/cfcs/CFCSDocuments/Phishing%20uden%20fangst.pdf | http://researchcenter.paloaltonetworks.com/2016/06/unit42-prince-of-persia-game-over/	IRN
154	Onion Dog	2016-05-20	This threat actor targets the South Korean government, transportation, and energy sectors.	Possibly linked to IcefogÂ and the Dark Seoul compromise	\N	https://ti.360.com/upload/report/file/Operation_OnionDog-20160520-.pdf | http://www.chinadaily.com.cn/china/2016-03/09/content_23794129.htm | http://news.softpedia.com/news/korean-energy-and-transportation-targets-attacked-by-oniondog-apt-501534.shtml	\N
155	RUAG espionage	2016-05-23	A threat actor compromised a Swiss defense contractor.	Believed to be the work of the Turla group	\N	https://www.govcert.admin.ch/blog/22/technical-report-about-the-ruag-espionage-case | https://www.theregister.co.uk/2016/05/24/anatomy_of_a_breach_swiss_cert_publishes_analysis_of_ruag_attack/	RUS
156	SWIFT-related bank heists	2016-05-26	A threat actor targets the worldwide financial transfer mechanism known as SWIFT to steal funds from banks in Bangladesh, Vietnam, Ecuador, and Poland. This is the first instance in where a state-sponsored actor was discovered to have compromised networks for financial gain.\n\nIn September 2018, the U.S. Department of Justice announced criminal charges alleging that North Korean entities were responsible for this incident.	Believed to be the work of Lazarus Group	Criminal charges   https://www.justice.gov/opa/press-release/file/1092091/download	https://www.symantec.com/connect/blogs/swift-attackers-malware-linked-more-financial-attacks | https://www.nytimes.com/2016/05/27/business/dealbook/north-korea-linked-to-digital-thefts-from-global-banks.html?_r=0 | https://www.symantec.com/connect/blogs/attackers-target-dozens-global-banks-new-malware	PRK
157	Stealth Falcon	2016-05-29	This threat actor targets civil society groups and Emirati journalists, activists, and dissidents.	\N	\N	https://citizenlab.ca/2016/05/stealth-falcon/	ARE
188	Compromise the North Korean nuclear program	2017-03-04	A threat actor, believed to be the United States, targeted computer networks and electronic components associated with the North Korean nuclear program to sabotage and slow its development.	\N	\N	https://www.nytimes.com/2017/03/04/world/asia/north-korea-missile-program-sabotage.html	USA
158	Compromise of the Democratic National Committee	2016-06-14	In June 2016, suspected Russian threat actors were discovered in the networks of the U.S. Democratic National Committee (DNC). Intruders gained access to its research on Republican presidential candidate Donald J. Trump and emails and correspondences among DNC officials. Over the course of the presidential campaign, the threat actors released DNC correspondence through intermediaries such as WikiLeaks, revealing information about infighting among top party officials and leading to the resignation of the DNC chair. The threat actors also went after John Podesta, chairman of Hillary Clintonâ€™s campaign, and released more embarrassing data throughout the summer.\n\nThe secretary of homeland security and the director of national intelligence released a joint statement asserting that the protracted cyber espionage campaign was the work of Russian actors. The Barack Obama administration subsequently sanctioned Russian intelligence officials and deported suspected officers working in the United States. The DNC compromise is believed to be part of a larger Russian espionage campaign waged for the purpose of manipulating the electoral systems in Western democracies and undermining faith in the democratic process in the United States, France, Germany, and elsewhere.\n\nIn July 2018, the U.S. Department of Justice indicted twelve officials of the Russian military intelligence agency, known as GRU, believed to have been responsible for this incident.\n\nÂ \n\nIn October 2018, the UK government announced that the compromise was the work of Russian military intelligence.	This incident is believed to be the work of APT 28. The Dukes were also found to be in the Democratic National Committee's networks.	Sanctions   https://obamawhitehouse.archives.gov/the-press-office/2016/12/29/fact-sheet-actions-response-russian-malicious-cyber-activity-and	https://www.washingtonpost.com/world/national-security/russian-government-hackers-penetrated-dnc-stole-opposition-research-on-trump/2016/06/14/cf006cb4-316e-11e6-8ff7-7b6c1998b7a0_story.html | http://www.esquire.com/news-politics/a49791/russian-dnc-emails-hacked/ | https://www.us-cert.gov/security-publications/GRIZZLY-STEPPE-Russian-Malicious-Cyber-Activity	RUS
159	Mofang	2016-06-15	This threat actor compromises government and critical infrastructure entities, primarily in Myanmar, for espionage purposes.	\N	\N	https://foxitsecurity.files.wordpress.com/2016/06/fox-it_mofang_threatreport_tlp-white.pdf | https://www.wired.com/2016/06/revealed-yet-another-chinese-group-hacking-countrys-economic-bottom-line/	CHN
160	Spear-phishing campaign against Google accounts in 2015	2016-06-26	A threat actor conducted a spear-phishing campaign against more than 1,800 Google accounts, including those of military and government personnel, journalists, and nongovernmental organizations, for the purpose of espionage.	Believed to be the work of APT 28	\N	https://www.secureworks.com/research/threat-group-4127-targets-google-accounts	RUS
161	Operation Mermaid	2016-07-07	This threat actor is based in the Middle East (possibly Iran) and targets English- and Persian-language organizations. It is alleged to be the same group behind a compromise of the Danish Ministry of Foreign Affairs.	\N	\N	https://ti.360.com/upload/report/file/mryxdgkb20160707en.pdf	\N
162	Project Sauron	2016-07-08	This threat actor compromises targets in the Military, telecommunications, and financial sectors in Belgium, China, Iran, Russia, Sweden, and elsewhere.	Also known as Strider	\N	https://securelist.com/analysis/publications/75533/faq-the-projectsauron-apt/ | https://www.symantec.com/connect/blogs/strider-cyberespionage-group-turns-eye-sauron-targets | https://arstechnica.com/security/2016/08/researchers-crack-open-unusually-advanced-malware-that-hid-for-5-years/	USA
163	Compromise of entities involved in the China-Philippines territorial dispute	2016-07-12	A threat actor targeted the Department of Justice of the Philippines, the Asia-Pacific Economic Cooperation (APEC), and a major international law firm representing one of the parties in the dispute over the Scarborough Shoal.	\N	\N	https://www.f-secure.com/documents/996508/1030745/nanhaishu_whitepaper.pdf	CHN
164	Operation Sphinx	2016-07-21	This threat actor targets government and military organizations in Egypt and Israel for espionage purposes.	\N	\N	https://ti.360.com/upload/report/file/rmsxden20160721.pdf	\N
165	Compromise of computer networks associated with diplomats, journalists, and others in South Korea	2016-08-01	Threat actors targeted the email accounts of South Korean diplomats, journalists, and security officials.	\N	Denouncement   http://english.yonhapnews.co.kr/news/2016/08/01/0200000000AEN20160801001152315.html	http://english.yonhapnews.co.kr/news/2016/08/01/0200000000AEN20160801001152315.html | http://www.theregister.co.uk/2016/08/03/norks_target_90_seoul_officials_journalists_pop_53_email_accounts/	PRK
166	Targeting of Kazakh dissidents	2016-08-02	Threat actors targeted lawyers and exiled Kazakh dissidents for the purpose of espionage.	\N	\N	http://www.reuters.com/article/us-kazakhstan-cyber-idUSKCN10D1N2 | https://www.eff.org/files/2016/08/03/i-got-a-letter-from-the-government.pdf	\N
167	Compromise of the World Anti-Doping Agency	2016-09-13	The World Anti-Doping Agency (WADA) confirmed in September 2016 that it had been compromised by suspected Russian threat actors in a data leak of confidential information about forty-one athletes who competed in the Rio Olympic Games. The data revealed drug-test results and medical data pertaining to â€œtherapeutic use exemptions,â€ situations in which WADA allows athletes to take banned substances if their usage is deemed legitimate.\n\nA group using the Fancy Bear moniker, the same term some security experts assign to a Russian state-sponsored threat actor, claimed responsibility for the compromise. Some commentators viewed the incident as Russian retaliation for a WADA report that detailed Moscow-sanctioned efforts to provide performance-enhancing drugs to Russian athletes during the 2014 Sochi Winter Olympics.\n\nThe United States, Australia, Canada, New Zealand, and the United Kingdom issued statements attributing the incident to Russian military intelligence. Separately, the United States issued an indictment against seven alleged Russian military intelligence officials involved in the incident.	Believed to be the work of APT 28	Denouncement   https://www.wada-ama.org/en/media/news/2016-09/wada-confirms-attack-by-russian-cyber-espionage-group	https://www.wada-ama.org/en/media/news/2016-09/wada-confirms-attack-by-russian-cyber-espionage-group | https://www.threatconnect.com/blog/fancy-bear-anti-doping-agency-phishing/ | https://www.theguardian.com/sport/2016/nov/25/fancy-bears-hack-again-with-attack-on-senior-anti-doping-officials	RUS
168	Yahoo breach (2014)	2016-09-22	A threat actor compromised over approximately five hundred million accounts, giving it access to the names, email addresses, telephone numbers, and dates of birth associated with the accounts. Yahoo discloses that the compromise took place in 2014.	Same state sponsor as the 2016 breach	\N	https://investor.yahoo.net/releasedetail.cfm?releaseid=990570 | https://www.theguardian.com/technology/2016/sep/22/yahoo-hack-data-state-sponsored	\N
169	Compromise of gaming companies	2016-10-18	A threat actor uses a tool called PassCV to target video game companies, stealing digital certificates to use in cyber operations against other targets.	Believed to be the work ofÂ Winnti Umbrella	\N	https://blog.cylance.com/digitally-signed-malware-targeting-gaming-companies | https://401trg.com/burning-umbrella/	CHN
170	Attempted compromise of U.S. think tanks	2016-11-09	A threat actor attempted to compromise the networks of U.S. think tanks associated with international affairs and national security. The attempts occurred shortly after the U.S. election in 2016.	Believed to be the work of the Dukes	\N	https://www.volexity.com/blog/2016/11/09/powerduke-post-election-spear-phishing-campaigns-targeting-think-tanks-and-ngos/	RUS
173	Compromise of South Korean government computers (2016)	2016-12-06	A threat actor compromised computers associated with the South Korean Ministry of National Defense.Â In October 2017, South Korean officials confirmed that North Korea had exfiltrated over two hundred gigabytes of data from the defense ministry networks, including military plans the United States and South Korea would implement in the event of a war with North Korea.	\N	Denouncement   http://english.yonhapnews.co.kr/news/2016/12/05/0200000000AEN20161205010451315.html	http://english.yonhapnews.co.kr/news/2016/12/05/0200000000AEN20161205010451315.html | https://www.wsj.com/articles/north-korea-suspected-of-hacking-u-s-south-korean-war-plans-1507636641	PRK
174	Compromise of Ukrainian banks	2016-12-13	A threat actor compromised Ukrainian banks.	Believed to be the work of Sandworm.	\N	http://www.welivesecurity.com/2016/12/13/rise-telebots-analyzing-disruptive-killdisk-attacks/ | http://www.theregister.co.uk/2016/12/15/ukraine_banks_apt	RUS
175	Yahoo breach (2016)	2016-12-14	A threat actor exploited a vulnerability in Yahoo's account log-in process, allowing it to access user accounts without a password. Approximately thirty-two million accounts were affected.	Same state sponsor as the 2014 breach	Criminal charges   https://www.justice.gov/opa/pr/us-charges-russian-fsb-officers-and-their-criminal-conspirators-hacking-yahoo-and-millions	https://investor.yahoo.net/releasedetail.cfm?ReleaseID=1004285 | https://www.justice.gov/opa/pr/us-charges-russian-fsb-officers-and-their-criminal-conspirators-hacking-yahoo-and-millions | https://www.theregister.co.uk/2017/02/16/yahoo_forged_cookie_hack_risk/	RUS
176	APT 16	2016-12-16	This threat actor targets and compromises Japanese and Taiwanese entities in the finance, tech, media, and government sectors.	\N	\N	https://www.fireeye.com/blog/threat-research/2015/12/the_eps_awakens.html | https://www.fireeye.com/blog/threat-research/2015/12/the-eps-awakens-part-two.html	CHN
177	A compromise causes a power outage in Kiev, Ukraine	2016-12-20	A threat actor compromised computer networks that control an electricity substation in the north of the Ukrainian capital, Kiev, causing a power outage. To accomplish its task, the threat actor used a tool known as CrashOverride.Â	Used an evolution of the tools used by Sandworm.	\N	http://www.reuters.com/article/us-ukraine-crisis-cyber-attacks-idUSKBN1491ZF | https://dragos.com/blog/crashoverride/CrashOverride-01.pdf | https://www.wired.com/story/russian-hackers-attack-ukraine	RUS
178	Compromise of a mobile app used by Ukrainian artillery units	2016-12-22	A threat actor compromised a mobile app that Ukrainian artillery units used to assist with targeting. The compromise of the app is believed to have allowed the threat actor to monitor the movements of Ukrainian units in order to facilitate military targeting by Russian-backed rebels in eastern Ukraine.	Believed to be the work of APT 28	Denial   http://www.mil.gov.ua/news/2017/01/06/informacziya-po-vtrati-u-zs-ukraini-80-gaubicz-d-30%E2%80%9D-ne-vidpovidae-dijsnosti/	https://www.crowdstrike.com/wp-content/brochures/FancyBearTracksUkrainianArtillery.pdf	RUS
179	Greenbug	2017-01-23	Greenbug is believed to be an Iranian threat actor with ties to the group behind the Shamoon malware. It has previously used off-the-shelf tools and living-off-the-land techniques to gain access to South Asian telecommunication companiesâ€™ servers. It has also used custom remote access trojans (RAT) to steal information and credentials from Middle Eastern targets.	\N	\N	https://www.cyberscoop.com/greenbug-symantec-iran-hacking-pakistan/ | https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/greenbug-espionage-telco-south-asia | https://www.cyberscoop.com/shamoon-greenbug-symantec-hacking-campaign/	IRN
180	Compromise of the Czech foreign minister's computer	2017-01-31	A threat actor compromised the computer networks of the Ministry of Foreign Affairs of the Czech Republic, including those used by the foreign minister and close aides.	APT 28	\N	https://www.nytimes.com/2017/01/31/world/europe/czech-government-suspects-foreign-power-in-hacking-of-its-email.html?_r=1 | http://neovlivni.cz/bleskova-zprava-kdosi-napadl-ucty-ministerstva-zahranici/ | https://www.reuters.com/article/us-czech-security-russia/czech-security-service-says-russia-behind-cyber-attacks-on-ministry-idUSKBN1O21BN	RUS
181	Attempted compromise of Norwegian government networks	2017-02-04	A threat actor targeted the computer networks of the Norwegian government: the Ministry of Foreign Affairs, the army, a nuclear radiation protection agency, and a parliamentary group.	Believed to be the work of the Dukes	Denouncement   http://www.tv2.no/nyheter/8903847/	http://www.ibtimes.co.uk/norway-blames-russia-linked-hackers-cyberattack-targeting-spy-agency-ministries-1604809 | http://www.tv2.no/nyheter/8902520/	RUS
182	Compromise of the Italian Ministry of Foreign Affairs	2017-02-10	A threat actor compromised the Italian Ministry of Foreign Affairsâ€™ computer networks.	\N	\N	https://www.theguardian.com/world/2017/feb/10/russia-suspected-over-hacking-attack-on-italian-foreign-ministry	RUS
183	Magic Hound	2017-02-15	This threat actor targets entities in the government, energy, and technology sectors that are located in or do business with Saudi Arabia.	Also known as Cobalt Gypsy and possibly associated with Rocket Kitten	\N	http://researchcenter.paloaltonetworks.com/2017/02/unit42-magic-hound-campaign-attacks-saudi-targets/ | https://www.secureworks.com/blog/iranian-pupyrat-bites-middle-eastern-organizations	IRN
184	Compromise of Israeli Defense Force personnel	2017-02-16	A threat actor used a tool called ViperRAT to target Israeli Defense Force personnel and compromise devices running the Android operating system, allowing a remote actor to access the devices' video and audio capabilities as well as text message and location data.	\N	\N	https://securelist.com/blog/incidents/77562/breaking-the-weakest-link-of-the-strongest-chain/ | https://blog.lookout.com/blog/2017/02/16/viperrat-mobile-apt/	\N
185	Distributed denial of service against the government of Montenegro	2017-02-17	A threat actor launched a distributed denial of service attack against government of Montenegro websites.	\N	\N	http://www.gov.me/en/News/169508/Web-portal-of-Government-of-Montenegro-and-several-other-web-sites-were-under-enhanced-cyberattacks.html | http://www.telegraph.co.uk/news/2017/02/28/montenegro-asks-british-help-cyber-attacks-wake-russian-backed/ | http://www.balkaninsight.com/en/article/montenegro-govt-on-alert-over-new-cyber-attacks-02-21-2017	RUS
186	Operation BugDrop	2017-02-17	This threat actor targets critical infrastructure entities in the oil and gas sector, primarily in Ukraine. The threat actors deploy the BugDrop malware to remotely access the microphones in their targets' computers to eavesdrop on conversations.	\N	\N	https://cyberx-labs.com/en/blog/operation-bugdrop-cyberx-discovers-large-scale-cyber-reconnaissance-operation/	RUS
187	Compromise of Singapore's Ministry of Defense	2017-02-28	A threat actor compromised an internet-facing computer network in the Ministry of Defense of Singapore, compromising the personal data of approximately 850 servicemen and employees.	\N	\N	https://www.mindef.gov.sg/imindef/press_room/details.html?name=28feb17_nr&date=2017-02-28 | http://www.straitstimes.com/singapore/personal-data-of-850-mindef-servicemen-and-staff-leaked-due-targeted-planned-cyber-attack | http://www.channelnewsasia.com/news/singapore/mindef-internet-system-breached-data-stolen-from-national/3555196.html	\N
189	Compromise of email accounts of a UK TV station	2017-03-30	A threat actor compromised Islam Channel, a small UK TV station, in July 2015. In October 2018, the United Kingdom publicly attributedÂ the compromise to Russian military intelligence.	Believed to be the work ofÂ APT 28	Denouncement   https://www.ncsc.gov.uk/news/reckless-campaign-cyber-attacks-russian-military-intelligence-service-exposed	https://www.secureworks.com/research/iron-twilight-supports-active-measures | https://www.ft.com/content/c35aaea2-c8b5-11e8-ba8f-ee390057b8c9	RUS
190	Targeting of Marco Rubio's presidential campaign	2017-03-30	A threat actor targeted the presidential campaign of U.S. Senator Marco Rubio.	\N	\N	https://www.nytimes.com/2017/03/30/us/politics/marco-rubio-russian-cyberattacks.html	RUS
191	Compromise of the International Association of Athletics Federations	2017-04-03	A threat actor compromises the networks of the International Association of Athletics Federations with the purpose of obtaining the medical records of athletes.Â In October 2018, the United States indicted seven alleged Russian military intelligence officials involved in the incident.	Believed to be the work of APT 28.Â	Denouncement   http://www.reuters.com/article/us-sport-doping-iaaf-idUSKBN1750ZM	http://www.reuters.com/article/us-sport-doping-iaaf-idUSKBN1750ZM | https://www.iaaf.org/news/press-release/iaaf-cyber-attack	RUS
192	APT 10	2017-04-04	Also known as TA410. This threat actor targets managed information technology service providers to access client information for espionage purposes. APT 10 has been active since at least 2009.	Also known as Cloud Hopper, Red Apollo, CNVX, Stone Panda, MenuPass, and POTASSIUM.Â Believed to be a part of the Tianjin bureau of the Chinese Ministry of State Security.	\N	https://www.pwc.co.uk/cyber-security/pdf/cloud-hopper-report-final-v4.pdf | http://baesystemsai.blogspot.com/2017/04/apt10-operation-cloud-hopper_3.html | https://www.fireeye.com/blog/threat-research/2017/04/apt10_menupass_grou.html	CHN
193	Longhorn	2017-04-10	This threat actor compromises governments, international organizations, academic institutions, and financial, telecommunications, energy, aerospace, information technology, and natural resource Â industries for espionage purposes. Some of the tools used by this threat actor were released by Wikileaks under the name "Vault 7."	Also known as the Lamberts	\N	https://www.symantec.com/connect/blogs/longhorn-tools-used-cyberespionage-group-linked-vault-7 | https://securelist.com/77990/unraveling-the-lamberts-toolkit/	USA
194	Compromise of a Danish Ministry of Defense e-mail service	2017-04-23	A threat actor compromised an email service maintained by the Danish Ministry of Defense, and is also believed to have compromised Ministry of Foreign Affairs networks.	Believed to be the work of APT 28	Denouncement   https://fe-ddis.dk/cfcs/nyheder/arkiv/2017/Pages/Udenlandskaktoerspionerermoddanskemyndigheder.aspx	https://translate.google.com/translate?hl=en&sl=da&tl=en&u=https%3A//fe-ddis.dk/cfcs/nyheder/arkiv/2017/Pages/Udenlandskaktoerspionerermoddanskemyndigheder.aspx | http://www.reuters.com/article/us-denmark-security-russia-idUSKBN17P0NR	RUS
195	Targeting of French presidential candidate Emmanuel Macron's campaign	2017-04-26	A threat actor targeted the campaign of French presidential candidate Emmanuel Macron. The U.S. National Security Agency has confirmed that it believes Russia was responsible.	Believed to be the work of APT 28	\N	https://motherboard.vice.com/en_us/article/evidence-linking-russian-hackers-fancy-bear-to-macron-phishing | https://www.threatconnect.com/blog/activity-targeting-french-election/?utm_campaign=DNC%20Guccifer%202.0%20Fancy%20Bears%20Research&utm_source=twitter&utm_medium=social | http://www.france24.com/en/20170426-france-macron-cyber-security-russia-presidential-campaign	RUS
196	Phishing campaign against Montenegro	2017-06-06	A threat actor targeted officials from Montenegro for the purpose of espionage. The phishing campaign came during the countryâ€™s accession to NATO.	Believed to be the work of APT 28	\N	https://www.cyberscoop.com/apt28-targeted-montenegros-government-joined-nato-researchers-say/ | https://www.theregister.co.uk/2017/06/06/russian_hackers_target_montenegro/ | http://pwc.blogs.com/cyber_security_updates/2017/06/-montenegro-targeted-ahead-of-nato-accession.html	RUS
197	WannaCry	2017-06-14	A threat actor used a tool called WannaCry to encrypt data in compromised networks, and intended to provide the victims with theÂ decryption key only after a ransom had been paid. The threat actors used an exploit, called EternalBlue--first discovered by the U.S. National Security Agency--to propagate WannaCry in organizations using the Windows operating system.Â On December 19, 2017, the United States, Australia, Canada, Japan, and the United KingdomÂ issued statements accusing North Korea of being responsible for WannaCry.\n\nIn September 2018, the U.S. Department of Justice announced criminal charges alleging that North Korean entities were responsible for this incident.	Believed to be the work of the Lazarus Group.	Denouncement   https://www.wsj.com/articles/its-official-north-korea-is-behind-wannacry-1513642537	https://www.washingtonpost.com/world/national-security/the-nsa-has-linked-the-wannacry-computer-worm-to-north-korea/2017/06/14/101395a2-508e-11e7-be25-3a519335381c_story.html | http://www.bbc.com/news/technology-40297493 | https://www.symantec.com/connect/blogs/wannacry-ransomware-attacks-show-strong-links-lazarus-group	PRK
198	Mexico accused of targeting journalists and civil society groups	2017-06-19	A threat actor targets journalists, lawyers, and other civil society groups in Mexico using commercial malware, developed by the NSO Group, for the purpose of espionage.	\N	\N	https://citizenlab.ca/2017/06/reckless-exploit-mexico-nso/ | https://www.nytimes.com/2017/06/19/world/americas/mexico-spyware-anticrime.html	\N
199	Targeting of certain individuals in Panama	2017-06-20	A threat actor targeted individuals who were political critics and business rivals of Ricardo Martinelli, president of Panama between 2009 and 2014, for espionage purposes. The threat actor uses the Pegasus tool, created by the NSO Group.	\N	\N	https://www.nytimes.com/2017/06/20/world/americas/former-president-of-panama-fights-extradition-in-miami-court.html | https://www.univision.com/univision-news/latin-america/exclusive-panamas-ex-president-wiretapped-americans-according-to-court-documents	\N
200	Attempted compromise of email accounts associated with the UK Parliament	2017-06-25	A threat actor attempted to gain access to email accounts associated with members and other staffers of the British Parliament. The incident, originally believed to be the work of Russian or North Korean actors, was later attributed to Iran.	\N	\N	https://www.theguardian.com/politics/2017/jun/24/cyber-attack-parliament-email-access | https://www.thetimes.co.uk/article/iran-attacks-9-000-email-accounts-in-parliament-w5mr836cg | https://www.theguardian.com/world/2017/oct/14/iran-to-blame-for-cyber-attack-on-mps-emails-british-intelligence	IRN
228	Targeting of individuals of interest to the government of Lebanon	2018-01-18	A threat actor used a tool, Dark Caracal, to target military personnel, activists, journalists, and lawyers for espionage purposes.	\N	\N	https://www.eff.org/press/releases/eff-and-lookout-uncover-new-malware-espionage-campaign-infecting-thousands-around | https://info.lookout.com/rs/051-ESQ-475/images/Lookout_Dark-Caracal_srr_20180118_us_v.1.0.pdf	LBN
201	Targeting of employees of companies that operate U.S. nuclear power plants	2017-06-30	A threat actor targeted employees of companies that operate nuclear power plants in the United States, which prompted the Department of Homeland Security and the FBI to issue an alert to the industry. An administrative network of the Wolf Creek Nuclear Operating Corporation was compromised.	\N	\N	https://www.reuters.com/article/us-usa-cyber-energy/u-s-warns-businesses-of-hacking-campaign-against-nuclear-energy-firms-idUSKBN19L2Z9 | https://www.washingtonpost.com/world/national-security/us-officials-say-russian-government-hackers-have-penetrated-energy-and-nuclear-company-business-networks/2017/07/08/bbfde9a2-638b-11e7-8adc-fea80e32bf47_story.html | https://www.us-cert.gov/ncas/alerts/TA17-293A	RUS
202	NotPetya	2017-07-01	Threat actors deploy a tool, called NotPetya, with the purpose of encrypting data on victims' machines and rendering it unusable. The malware was spread through tax software that companies and individuals require for filing taxes in Ukraine.Â Australia, Estonia,Â Denmark, Lithuania, Ukraine, the United Kingdom, and the United States issued statements attributing NotPetya to Russian state-sponsored actors. In June 2018, the United States sanctioned Russian organizations believed to have assisted the Russian state-sponsored actors with the operation.Â	Possibly linked to Sandworm.	Denouncement   https://ssu.gov.ua/en/news/1/category/2/view/3660#.HyeD9NJ6.dpbs	https://www.washingtonpost.com/world/national-security/russian-military-was-behind-notpetya-cyberattack-in-ukraine-cia-concludes/2018/01/12/048d8506-f7ca-11e7-b34a-b85626af34ef_story.html?outputType=tracking&pwa=off&referrer=%24%7BdocumentReferrer%7D&treâ€¦ | https://www.theregister.co.uk/2017/06/28/petya_notpetya_ransomware/ | https://www.welivesecurity.com/2017/06/30/telebots-back-supply-chain-attacks-against-ukraine/	RUS
203	Targeting of Chinese-language news websites	2017-07-05	A threat actor targeted the China Digital Times, a civil-society and news organization based outside China that publishes English- and Chinese-language content, using phishing techniques with the goal of compromising its network.	Believed to be the work of Winnti Umbrella	\N	https://citizenlab.ca/2017/07/insider-information-an-intrusion-campaign-targeting-chinese-language-news-sites/ | https://401trg.com/burning-umbrella/	CHN
204	Compromise of Qatari website, leading to diplomatic rift	2017-07-16	Qatar claimsÂ the website of the Qatar News Agency was compromised by an unknown actor, whoÂ posted false remarks attributed to the Emir of Qatar that expressed support for Iran, Israel, Hezbollah and Hamas. The Washington Post reportsÂ that U.S. intelligence officials have identified the unknown actor as the United Arab Emirates.	\N	Denouncement   https://www.reuters.com/article/us-gulf-qatar-emirates-statement/qatar-accuses-uae-of-hack-that-sparked-gulf-crisis-idUSKBN1A21H8	https://www.washingtonpost.com/world/national-security/uae-hacked-qatari-government-sites-sparking-regional-upheaval-according-to-us-intelligence-officials/2017/07/16/00c46e54-698f-11e7-8eb5-cbccc2e7bfbf_story.html?utm_term=.1fed4b000ad2 | http://www.aljazeera.com/news/2017/05/cyberattack-qatar-puts-fake-news-focus-170525190113354.html | https://motherboard.vice.com/en_us/article/8x9xmk/the-hack-that-caused-a-crisis-in-the-middle-east-was-easy	ARE
205	CopyKittens	2017-07-25	This threat actor targets government institutions, universities, defense contractors, and large IT companies for the purpose of espionage.	\N	\N	http://www.clearskysec.com/wp-content/uploads/2017/07/Operation_Wilted_Tulip.pdf | http://blog.trendmicro.com/copykittens-exposed-clearsky-trend-micro/ | https://s3-eu-west-1.amazonaws.com/minervaresearchpublic/CopyKittens/CopyKittens.pdf	IRN
206	WhiteBear	2017-08-30	This threat actor targets defense contractors and diplomatic institutions for the purpose of espionage.	Associated with Turla	\N	https://securelist.com/introducing-whitebear/81638/	RUS
207	Compromise of cryptocurrency exchanges in South Korea	2017-09-11	A threat actor targeted cryptocurrency exchanges in South Korea for the purpose of raising money.	Believed to be the work of a subset of the Lazarus Group known as Bluenoroff	\N	https://www.fireeye.com/blog/threat-research/2017/09/north-korea-interested-in-bitcoin.html | https://securelist.com/lazarus-under-the-hood/77908/	PRK
208	Targeting of a Swiss federal agency	2017-09-15	A threat actor targeted servers controlled by the Swiss Federal Department of Defense, Civil Protection, and Sports.	Believed to be the work of Turla	Denouncement   https://www.admin.ch/gov/en/start/documentation/media-releases.msg-id-68135.html	https://www.admin.ch/gov/en/start/documentation/media-releases.msg-id-68135.html | https://www.reuters.com/article/swiss-cyber-attacks/swiss-defence-ministry-foils-cyber-attack-idUSL5N1LW3VQ	RUS
209	APT 33	2017-09-20	This threat actor is an Iranian state-sponsored APT that targets private-sector entities in the aviation, energy, and petrochemical sectors for the purpose of espionage. It first became active in late 2015 or early 2016, and has been involved in a three-year campaign against multiple firms in the United States and Saudi Arabia. On December 19, 2018, McAfee attributed the 2016 and 2017 Shamoon wiper malware attacks on several companies in the Middle East and Europe to APT 33.	Also known as Magnallium and Elfin. Suspected to be linked to the Shamoon malware attacks in 2018.	\N	https://www.fireeye.com/blog/threat-research/2017/09/apt33-insights-into-iranian-cyber-espionage.html | https://dragos.com/blog/20180621Magnallium.html | https://www.symantec.com/blogs/threat-intelligence/elfin-apt33-espionage	IRN
210	Targeting of the government of Belarus	2017-09-28	A threat actor targeted the government of Belarus for espionage purposes, using a tool known as Travle or PYLOT, which is believed to be an update of malware used by NetTraveler.	Possibly linked to NetTraveler	\N	https://researchcenter.paloaltonetworks.com/2017/09/unit42-threat-actors-target-government-belarus-using-cmstar-trojan/ | https://securelist.com/travle-aka-pylot-backdoor-hits-russian-speaking-targets/83455/	\N
211	Targeting North Korea's Reconnaissance General Bureau	2017-09-30	U.S. government officials told the Washington Post that the United States had launched a denial of service campaign against North Korea's Reconnaissance General Bureau, the country's intelligence agency.	\N	\N	https://www.washingtonpost.com/world/national-security/trump-signed-presidential-directive-ordering-actions-to-pressure-north-korea/2017/09/30/97c6722a-a620-11e7-b14f-f41773cd5a14_story.html | https://arstechnica.com/information-technology/2017/10/as-us-launches-ddos-attacks-n-korea-gets-more-bandwidth-from-russia/	USA
212	Compromise of Far Eastern International Bank	2017-10-07	A threat actor compromised the networks of Far Eastern International Bank in Taiwan, allowing them to transfer US$60 million to accounts based in the United States, Cambodia, and Sri Lanka using the SWIFT network.	Believed to be the work of the Lazarus Group	\N	http://focustaiwan.tw/search/201710070007.aspx?q=Far%20Eastern%20International%20Bank | https://www.reuters.com/article/us-cyber-heist-north-korea-taiwan/north-korea-likely-behind-taiwan-swift-cyber-heist-bae-idUSKBN1CL2VO | https://baesystemsai.blogspot.ca/2017/10/taiwan-heist-lazarus-tools.html	PRK
273	Raspite	2018-08-02	This threat actor targets entities that operate industrial control systems in the electric utility sector.	\N	\N	https://www.dragos.com/blog/20180802Raspite.html	\N
213	Compromise of Kaspersky Labs	2017-10-10	A threat actor, believed to be the Israeli government, compromised Kaspersky Labs, a Russia-based cybersecurity company. The compromise of Kaspersky allegedly led Israeli intelligence to tip off U.S. officials that a former contractor had classified data from the National Security Agency on his home computer.	Believed to be the work of the same threat actors who used theÂ Duqu 2.0 tool.Â	\N	https://www.nytimes.com/2017/10/10/technology/kaspersky-lab-israel-russia-hacking.html?_r=0 | https://www.washingtonpost.com/world/national-security/israel-hacked-kaspersky-then-tipped-the-nsa-that-its-tools-had-been-breached/2017/10/10/d48ce774-aa95-11e7-850e-2bdd1236be5d_story.html	ISR
214	Targeting of U.S. electric companies	2017-10-10	A threat actor targeted U.S. electric companies with spear-phishing emails in an attempt to gain access to internal networks.	\N	\N	https://www.fireeye.com/blog/threat-research/2017/10/north-korean-actors-spear-phish-us-electric-companies.html	PRK
215	Bronze Butler	2017-10-12	This threat actor targets organizations in the critical infrastructure, heavy industry, manufacturing, and international relations sectors for espionage purposes.	Also known as Tick and RedBaldKnight	\N	https://www.secureworks.com/research/bronze-butler-targets-japanese-businesses | https://www.symantec.com/connect/ja/blogs/tick | https://blog.trendmicro.com/trendlabs-security-intelligence/redbaldknight-bronze-butler-daserf-backdoor-now-using-steganography/	CHN
216	APT 40	2017-10-16	This threat actor targets defense contractors, law firms, engineering firms, shipping companies, and government agencies with responsibilities or business in the maritime industry.	Also known as TEMP.Periscope, Leviathan, and Mudcarp.Â Believed to be behind the compromise of Cambodiaâ€™s election organizationsÂ and the Target of universities' maritime military secrets.	\N	https://www.proofpoint.com/us/threat-insight/post/leviathan-espionage-actor-spearphishes-maritime-and-defense-targets | https://www.f-secure.com/documents/996508/1030745/nanhaishu_whitepaper.pdf | https://www.fireeye.com/blog/threat-research/2018/03/suspected-chinese-espionage-group-targeting-maritime-and-engineering-industries.html	CHN
217	JadeRAT	2017-10-20	This threat actor, using a tool called JadeRAT, targets the mobile phones of ethnic minorities in China, notably Uighurs, for the purpose of espionage.\n\nÂ	Possibly linked to APT 30	\N	https://blog.lookout.com/mobile-threat-jaderat | https://www.cyberscoop.com/lookout-china-scarlet-mimic-jaderat/	CHN
218	Bad Rabbit	2017-10-24	Using a tool called Bad Rabbit, a threat actor launched a ransomware operation that encrypted data on networks in Bulgaria, Japan, Russia, Turkey, and Ukraine. The operation is believed to have disrupted the Kiev metro system's payment network and delayed flights at Odessa's airport. In October 2018, the United Kingdom attributed this incident to Russian military intelligence.	Believed to be the work ofÂ APT 28	\N	https://securelist.com/bad-rabbit-ransomware/82851/ | https://www.symantec.com/connect/blogs/badrabbit-new-strain-ransomware-hits-russia-and-ukraine | https://www.reuters.com/article/us-ukraine-cyber/new-wave-of-cyber-attacks-hits-russia-other-nations-idUSKBN1CT21F	RUS
219	Targeting of the citizen journalism website Bellingcat	2017-11-02	A threat actor attempted to compromise Bellingcat, a citizen journalism website that conducts investigations, including about Russian involvement in the Syrian and Ukrainian conflicts.	Believed to be the work of APT 28	\N	https://www.threatconnect.com/blog/fancy-bear-leverages-blogspot/	RUS
220	Sowbug	2017-11-07	This threat actor targets government organizations with a foreign policy role primarily in Latin America for espionage purposes. The threat actor uses the tools Felismus and Starloader.	\N	\N	https://www.symantec.com/connect/blogs/sowbug-cyber-espionage-group-targets-south-american-and-southeast-asian-governments | https://www.cyberscoop.com/previously-unknown-cyber-espionage-group-successfully-hacked-south-america-since-2015/	\N
221	MuddyWater	2017-11-14	This threat actor targets governments, primarily in the Middle East and South Asia, for espionage purposes.	Also known as TEMP.Zagros, Seedworm and Static Kitten.Â	\N	https://researchcenter.paloaltonetworks.com/2017/11/unit42-muddying-the-water-targeted-attacks-in-the-middle-east/ | https://www.reuters.com/article/us-saudi-cyber/saudi-agency-says-country-targeted-in-cyber-spying-campaign-idUSKBN1DK27M | https://reaqta.com/2017/11/muddywater-apt-targeting-middle-east/	IRN
222	Indictment of APT 3 threat actors	2017-11-27	The U.S. Department of Justice indicted three members of Boyusec, a China-based internet security firm, on charges including conspiring to commit computer fraud and abuse and conspiring to commit trade-secret theft. The victims included Moodyâ€™s Analytics, Siemens, and Trimble. Though not mentioned in the indictment, Boyusec is believed to work on behalf of Chinaâ€™s Ministry of State Security.	\N	Denouncement   https://www.justice.gov/opa/pr/us-charges-three-chinese-hackers-who-work-internet-security-firm-hacking-three-corporations	https://www.justice.gov/opa/pr/us-charges-three-chinese-hackers-who-work-internet-security-firm-hacking-three-corporations | https://arstechnica.com/tech-policy/2017/11/security-firm-was-front-for-advanced-chinese-hacking-operation-feds-say/	CHN
223	Targeting of Ethiopian dissidents	2017-12-06	A threat actor targeted Ethiopian dissidents for the purpose of espionage, using commercially available spyware sold by Cyberbit, an Israel-based company. Cyberbit is also believed to have tried to sell its spyware to law enforcement and national security organizations in the Philippines, Thailand, Uzbekistan, and Zambia.	\N	\N	https://citizenlab.ca/2017/12/champing-cyberbit-ethiopian-dissidents-targeted-commercial-spyware/ | https://arstechnica.com/tech-policy/2017/12/exposed-ethiopias-nefarious-comically-bungled-spyware-campaign/	\N
224	APT 34	2017-12-07	This threat actor targets organizations in the financial, energy, government, chemical, and telecommunications sectors worldwide for the purpose of espionage.	Possibly linked to OilRig	\N	https://www.fireeye.com/blog/threat-research/2017/12/targeted-attack-in-middle-east-by-apt34.html | https://www.wired.com/story/apt-34-iranian-hackers-critical-infrastructure-companies/	IRN
225	APT 35	2018-01-01	This threat actor, whose activities date back to 2014, conducts long-term operations to collect strategic intelligence. They target U.S. and Middle Eastern defense, diplomatic, and government personnel, as well as private industries, including media, energy, business services, and telecommunications.	Also known as Phosphoros and Newscaster Team	\N	https://www.fireeye.com/content/dam/collateral/en/mtrends-2018.pdf	IRN
226	Targeting of consulates and embassies in Eastern Europe	2018-01-09	A threat actor targeted consulates and embassies in Eastern Europe for the purpose of espionage.	Believed to be the work of Turla	\N	https://www.welivesecurity.com/wp-content/uploads/2018/01/ESET_Turla_Mosquito.pdf	RUS
227	Targeting of international sports federations	2018-01-12	A threat actor targeted international sports organizations in Western Europe in the run-up to the International Olympic Committeeâ€™s banning Russian athletes from participating in the 2018 Winter Olympics in South Korea.	Believed to be the work of APT 28	\N	https://blog.trendmicro.com/trendlabs-security-intelligence/update-pawn-storm-new-targets-politically-motivated-campaigns/	RUS
229	Compromise of the Dukes	2018-01-25	A threat actor successfully compromised the networks of the Dukes, gaining visibility into the Dukesâ€™ targeting methods and operations. This compromise allegedly helped the U.S. intelligence community to attribute the 2016 compromise of the Democratic National Committee and other entities to Russian state-sponsored actors.	\N	\N	https://www.volkskrant.nl/tech/dutch-agencies-provide-crucial-intel-about-russia-s-interference-in-us-elections~a4561913/ | https://www.washingtonpost.com/news/worldviews/wp/2018/01/26/dutch-media-reveal-country-to-be-secret-u-s-ally-in-war-against-russian-hackers/?utm_term=.e3b1bd96c5a3	NLD
230	Iron Tiger	2018-02-01	This threat actor targets governments as well as technology, education, and telecommunications companies primarily in Asia and the United States, for the purpose of espionage.	\N	\N	https://labs.bitdefender.com/2018/02/operation-pzchao-a-possible-return-of-the-iron-tiger-apt/	\N
231	Compromise of computer networks associated with the 2018 Pyeongchang Winter Olympics	2018-02-12	A threat actor, using a tool called Olympic Destroyer, successfully disrupted computer networks associated with the 2018 Winter Olympics in Pyeongchang, South Korea, before the opening ceremony. Among other things, the incident crashed the Wi-Fi network in the Olympic stadium and the press center.	\N	\N	http://blog.talosintelligence.com/2018/02/olympic-destroyer.html | https://www.washingtonpost.com/world/national-security/russian-spies-hacked-the-olympics-and-tried-to-make-it-look-like-north-korea-did-it-us-officials-say/2018/02/24/44b5468e-18f2-11e8-92c9-376b4fe57ff7_story.html | https://securelist.com/olympicdestroyer-is-here-to-trick-the-industry/84295/	RUS
232	Targeting of global financial organizations and bitcoin users	2018-02-12	A threat actor targeted financial organizations and bitcoin users, for the purpose of identifying individuals with bitcoin wallets.	Believed to be the work of the Lazarus Group	\N	https://securingtomorrow.mcafee.com/mcafee-labs/lazarus-resurfaces-targets-global-banks-bitcoin-users/	PRK
233	APT 37	2018-02-20	This threat actor uses social engineering techniques to target companies in the chemicals, electronics, manufacturing, aerospace, automotive, and health-care sectors, as well as the South Korean government.	Also known as Reaper, Group 123, and ScarCruft	\N	https://www.fireeye.com/blog/threat-research/2018/02/apt37-overlooked-north-korean-actor.html | https://blog.talosintelligence.com/2018/01/korea-in-crosshairs.html | https://researchcenter.paloaltonetworks.com/2018/04/unit42-reaper-groups-updated-mobile-arsenal/	PRK
234	Compromise of an air-gapped German government network	2018-02-28	A threat actor compromised the Informationsverbund Berlin-Bonn, a computer network air gapped from the global internet, used by the German chancellery, parliament, Foreign Office, and other government departments based in Bonn, Germany.	\N	Denouncement   https://www.reuters.com/article/us-germany-security/moscow-likely-behind-hack-on-german-govt-spy-chief-says-idUSKBN1HI19D	http://www.dw.com/en/germany-admits-hackers-infiltrated-federal-ministries-russian-group-suspected/a-42775517 | https://twitter.com/RidT/status/969585432567611393 | http://www.spiegel.de/international/germany/cyber-espionage-likely-from-russia-targets-german-government-a-1196520.html	RUS
235	Targeting of foreign ministries	2018-02-28	A threat actor targeted a foreign ministry in Europe and in North America using spear-phishing techniques for the purpose of espionage.	Believed to be the work of APT 28	\N	https://researchcenter.paloaltonetworks.com/2018/02/unit42-sofacy-attacks-multiple-government-entities/	RUS
236	HenBox	2018-03-13	This threat actor targets Uighursâ€”a minority ethnic group located primarily in northwestern Chinaâ€”and devices from Chinese mobile phone manufacturer Xiaomi, for espionage purposes.	\N	\N	https://researchcenter.paloaltonetworks.com/2018/03/unit42-henbox-chickens-come-home-roost/	CHN
237	Targeting of U.S. energy and other critical infrastructure sectors	2018-03-15	A threat actor that the U.S. government believes to be sponsored by the Russian government, targets entities in the U.S. energy, nuclear power, water, aviation, and critical manufacturing sectors. According to the Department of Homeland Security, this activity has been ongoing since at least 2014.	Believed to be linked to the Crouching Yeti threat actor	Sanctions   https://home.treasury.gov/news/press-releases/sm0410	https://www.us-cert.gov/ncas/alerts/TA18-074A | https://www.wsj.com/articles/russian-hackers-reach-u-s-utility-control-rooms-homeland-security-officials-say-1532388110	RUS
238	Targeting of a European defense agency	2018-03-15	A threat actor targeted a European defense agency with a spear-phishing email, which only deploys a payload if the victim opens an email attachment and scrolls to page 3.	Believed to be the work of APT 28	\N	https://researchcenter.paloaltonetworks.com/2018/03/unit42-sofacy-uses-dealerschoice-target-european-government-agency/	RUS
239	Compromise of the German Foreign Office	2018-03-16	A threat actor has compromised the German Foreign Office, for the purpose of espionage.	Believed to be the work of Turla	\N	https://www.sueddeutsche.de/digital/exklusiv-so-schleusten-die-hacker-daten-aus-dem-auswaertigen-amt-1.3894534 | https://www.welivesecurity.com/2018/08/22/turla-unique-outlook-backdoor/	RUS
240	Indictment of officials from the Mabna Institute	2018-03-28	The U.S. Department of Justice indicted nine officials from the Mabna Insititute, an Iranian company alleged to have conducted state-sponsored cyber operations on behalf of the Iranian Revolutionary Guards. They are alleged to have compromised the networks of over 144 U.S. universities, 176 universities in over twenty-one other countries, as well as private sector, government, and multilateral entities.	\N	Criminal charges   https://www.justice.gov/opa/pr/nine-iranians-charged-conducting-massive-cyber-theft-campaign-behalf-islamic-revolutionary	https://www.justice.gov/opa/pr/nine-iranians-charged-conducting-massive-cyber-theft-campaign-behalf-islamic-revolutionary | https://home.treasury.gov/news/press-releases/sm0332	IRN
241	UK targeting of the Islamic State group	2018-04-12	The United Kingdomâ€™s Government Communications Headquarters director announced that, along with the UK Ministry of Defense, it had conducted a â€œmajor offensive cyber campaignâ€ directed at the Islamic State, with the purpose of disrupting the groupâ€™s ability to recruit and coordinate. The UK campaign mirrors a previous one announced by the U.S. government in 2016.	Believed to be associated with the U.S. targeting of the Islamic State Group.	\N	https://www.gchq.gov.uk/sites/default/files/Director%20GCHQ%20speech%20CyberUK%202018.pdf | https://www.bbc.com/news/technology-43738953	GBR
242	Operation Parliament	2018-04-12	This threat actor uses spear-phishing techniques to target parliaments, government ministries, academics, and media organizations, primarily in the Middle East, for the purpose of espionage.	\N	\N	https://securelist.com/operation-parliament-who-is-doing-what/85237/	\N
274	Gorgon Group	2018-08-02	Also known as Aggah. This threat actor targets government entities in the United States and Europe. It also conducts criminal operations.	\N	\N	https://researchcenter.paloaltonetworks.com/2018/08/unit42-gorgon-group-slithering-nation-state-cybercrime/	\N
243	Alleged Russian compromise of networking equipment	2018-04-16	The U.S. Department of Homeland Security and the UK National Cyber Security Centre issued a joint alert warning of a Russian state-sponsored campaign to compromise networking equipment, such as routers and switches, to support their cyber operations. A few weeks later, the FBI took control of a botnet with over five hundred thousand compromised devices and issued a public request that individuals with certain router models restart them.	Believed to be associated with Sandworm. Also known as VPNFilter.	Sanctions   https://home.treasury.gov/news/press-releases/sm0410	https://www.us-cert.gov/ncas/alerts/TA18-106A | https://blog.talosintelligence.com/2018/05/VPNFilter.html | https://arstechnica.com/information-technology/2018/06/vpnfilter-malware-infecting-50000-devices-is-worse-than-we-thought/	RUS
244	Targeting of Japanese companies	2018-04-22	This threat actor targets Japanese media and defense companies for espionage purposes.	Believed to be the work of APT 10	\N	https://www.bloomberg.com/news/articles/2018-04-22/china-cyberspies-targeted-japanese-firms-for-north-korea-secrets | https://www.fireeye.com/blog/threat-research/2018/09/apt10-targeting-japanese-corporations-using-updated-ttps.html	CHN
245	Operation GhostSecret	2018-04-24	A threat actor targets critical infrastructure and organizations in the entertainment, finance, health-care, education, and telecommunications sectors.	Believed to be the work of the Lazarus Group	\N	https://securingtomorrow.mcafee.com/mcafee-labs/analyzing-operation-ghostsecret-attack-seeks-to-steal-data-worldwide/	PRK
246	Winnti Umbrella	2018-05-03	This threat actor targets software companies and political organizations in the United States, China, Japan, and South Korea. It primarily acts to support cyber operations conducted by other threat actors affiliated with Chinese intelligence services.	Believed to be associated with the Axiom, APT 17, and Mirage threat actors. Believed to share the same tools and infrastructure as the threat actors that carried out Operation Aurora, the 2015 targeting of video game companies, the 2015 targeting of the Thai government, and the 2017 targeting of Chinese-language news websites	\N	https://401trg.com/burning-umbrella/ | https://arstechnica.com/information-technology/2018/05/researchers-link-a-decade-of-potent-hacks-to-chinese-intelligence-group/	CHN
247	Stealth Mango and Tangelo	2018-05-15	This threat actor, which consists of Stealth Mango (Android) and Tangelo (iOS), targets government officials, diplomats, military personnel, and activists in primarily Afghanistan, India, Iraq, Pakistan, and the United Arab Emirates for espionage.	\N	\N	https://blog.lookout.com/stealth-mango | https://info.lookout.com/rs/051-ESQ-475/images/lookout-stealth-mango-srr-us.pdf | https://www.cyberscoop.com/pakistani-military-spyware-stealth-mango-tangelo-lookout/	PAK
248	Targeting of North Korean defectors and journalists	2018-05-15	A threat actor targets North Korean defectors and journalists with an interest in North Korea by compromising their Android devices, for espionage.	Believed to be associated with the Lazarus Group	\N	https://securingtomorrow.mcafee.com/mcafee-labs/north-korean-defectors-journalists-targeted-using-social-networks-kakaotalk/ | https://www.cyberscoop.com/new-hacking-campaign-targets-north-korean-defectors-in-south-korea/ | https://securingtomorrow.mcafee.com/mcafee-labs/malware-on-google-play-targets-north-korean-defectors/	PRK
249	Chrysene	2018-05-17	This threat actor targets organizations involved in oil, gas, and electricity production, primarily in the Gulf region, for espionage purposes. According to one cybersecurity company, the threat actor â€œcompromises a target machine and passes it off to another threat actor for further exploitation.â€	Believed to be linked to the compromise of Saudi Aramco, malware Shamoon 2.0, and the OilRig threat actor	\N	https://dragos.com/blog/20180517Chrysene.html	\N
250	Mythic Leopard	2018-05-18	This threat actor uses social engineering and spear phishing to target military and defense organizations in India, for the purpose of espionage.	Also known as Transparent Tribe and C-Major	\N	https://www.crowdstrike.com/blog/adversary-of-the-month-for-may/	PAK
251	Covellite	2018-05-31	This threat actor compromises the networks of companies involved in electric power, specifically looking for intellectual property and information about the companiesâ€™ operations.	Believed to use similar tools as the Lazarus Group	\N	https://dragos.com/blog/20180531Covellite.html	\N
252	Targeting of South Korean actors prior to meeting of Donald J. Trump and Kim Jong-un	2018-06-05	Two separate threat actors targeted South Korean government organizations prior to the meeting between U.S. President Donald J. Trump and North Korean leader Kim Jong-un, for the purpose of espionage.	Believed to be the work of TempTickÂ and Turla	\N	https://www.wsj.com/articles/south-korea-fends-off-chinese-russian-cyberattacks-u-s-researcher-says-1528194642 | https://www.cyberscoop.com/chinese-russian-hacking-groups-spy-south-korea-amid-u-s-north-korea-peace-talks/ | https://www.independent.co.uk/life-style/gadgets-and-tech/news/trump-us-north-korea-summit-kim-jong-un-hackers-china-russia-a8384586.html	\N
253	TempTick	2018-06-05	Japan announced a formal link between the threat actor Tick and Chinese intelligence, saying that it was responsible for a series of attacks in Japan. Tick has been active since at least 2008 and has primarily targeted Japan and South Korea. This threat actor targets organizations in the finance, defense, aerospace, technology, health-care, and automotive sectors and media organizations in East Asia for the purpose of espionage.Â	Believed to be responsible for the targeting of South Korean actors prior to the meeting of Donald J. Trump and Kim Jong-un. Affiliated with Chinaâ€™s Ministry of State Security. Also known asÂ Tick.	\N	https://www.wsj.com/articles/south-korea-fends-off-chinese-russian-cyberattacks-u-s-researcher-says-1528194642 | https://www.independent.co.uk/life-style/gadgets-and-tech/news/trump-us-north-korea-summit-kim-jong-un-hackers-china-russia-a8384586.html | https://researchcenter.paloaltonetworks.com/2018/06/unit42-tick-group-weaponized-secure-usb-drives-target-air-gapped-critical-systems/	CHN
254	Targeting of German critical infrastructure sectors	2018-06-07	A threat actor targeted critical infrastructure entities in the energy, water, and telecommunications sectors, prompting the German government to issue a public alert. In remarks following the alert's release, the head of Germanyâ€™s domestic intelligence agency accused Russia of controlling the targeting campaign.	Believed to be the work of Crouching Yeti	Denouncement   https://www.reuters.com/article/us-germany-cyber-russia/german-intelligence-sees-russia-behind-hack-of-energy-firms-media-report-idUSKBN1JG2X2	https://www.verfassungsschutz.de/embed/broschuere-2018-06-bfv-cyber-brief-2018-01-neu.pdf | https://www.reuters.com/article/us-germany-cyber-russia/german-intelligence-sees-russia-behind-hack-of-energy-firms-media-report-idUSKBN1JG2X2	RUS
255	Compromise of a diplomatic entity in Qatar	2018-06-07	A threat actor uses a zero-day vulnerability in Adobe Flash software to compromise a diplomatic target in Qatar.	\N	\N	https://www.cyberscoop.com/adobe-flash-zero-day-qatar/ | http://blogs.360.cn/blog/cve-2018-5002-en/ | https://www.icebrg.io/blog/adobe-flash-zero-day-targeted-attack	\N
256	Compromise of a U.S. Navy contractor	2018-06-08	A threat actor compromises the networks of a contractor for the U.S. Navy, exfiltrating 614 gigabytes of sensitive information, including data related to a new U.S. anti-ship missile and submarine communications systems.	\N	\N	https://www.washingtonpost.com/world/national-security/china-hacked-a-navy-contractor-and-secured-a-trove-of-highly-sensitive-data-on-submarine-warfare/2018/06/08/6cc396fa-68e6-11e8-bea7-c8eb28bc52b1_story.html?utm_term=.112cfe0a147a | https://www.nytimes.com/2018/06/08/us/politics/china-hack-navy-contractor-.html | http://www.newportri.com/news/20180608/nuwc-contractor-hacked-by-china-sensitive-information-on-submarines-stolen	CHN
257	Compromise of Mongolian government data center	2018-06-13	A threat actor has compromised a government data center in Mongolia. Kaspersky Lab assesses that the threat actor used its access to compromise websites that they will use in subsequent watering-hole attacks.	\N	\N	https://www.cyberscoop.com/apt27-mongolia-kaspersky/ | https://securelist.com/luckymouse-hits-national-data-center/86083/	CHN
258	Dymalloy	2018-06-14	This threat actor targets industrial control systems in Turkey, Europe, and North America.	Believed to be linked to Crouching Yeti	\N	https://dragos.com/blog/20180614Dymalloy.html	\N
259	Mustang Panda	2018-06-15	This threat actor targets nongovernmental organizations using Mongolian-themed lures for espionage purposes.	Also known as Bronze President andÂ HoneyMyte.Â Also known as RedDelta.	\N	https://www.crowdstrike.com/blog/meet-crowdstrikes-adversary-of-the-month-for-june-mustang-panda/ | https://www.bleepingcomputer.com/news/security/chinese-cyberspies-wide-scale-apt-campaign-hits-asian-govt-entities/?web_view=true	CHN
260	Targeting of financial and chemical organizations in Europe	2018-06-19	A threat actor uses a tool, called Olympics Destroyer, to target financial organizations in Russia and biological and chemical laboratories in Ukraine and other countries in Europe.	Believed to be the work of the same actors behind the compromise of the 2018 Winter Olympics	\N	https://securelist.com/olympic-destroyer-is-still-alive/86169/	RUS
261	Thrip	2018-06-19	This threat actor targets organizations in the satellite communications, telecommunications, geospatial-imaging, and defense sectors in the United States and Southeast Asia for espionage purposes.	Also known as Billbug and Lotus Blossom.	\N	https://www.symantec.com/blogs/threat-intelligence/thrip-hits-satellite-telecoms-defense-targets | https://www.reuters.com/article/us-china-usa-cyber/china-based-campaign-breached-satellite-defense-companies-symantec-idUSKBN1JF2X0	CHN
262	RedAlpha	2018-06-26	This threat actor targets Tibetan organizations based in India, for the purpose of espionage.	Believed to use similar infrastructure as the NetTraveler, Icefog, and APT 17 threat actors	\N	https://www.recordedfuture.com/redalpha-cyber-campaigns/	CHN
263	Rancor	2018-06-26	This threat actor uses spear-phishing techniques to target political organizations in Southeast Asia, for the purpose of espionage.	Believed to use similar tools as DragonOK	\N	https://researchcenter.paloaltonetworks.com/2018/06/unit42-rancor-targeted-attacks-south-east-asia-using-plaintee-ddkong-malware-families/ | https://www.securityweek.com/rancor-cyber-espionage-group-uncovered	CHN
264	Compromise of Australian National University	2018-07-06	A threat actor has compromised the network of Australian National University for espionage purposes.	\N	\N	https://www.smh.com.au/politics/federal/chinese-hackers-breach-anu-putting-national-security-at-risk-20180706-p4zq0q.html | http://www.abc.net.au/news/2018-07-06/chinese-hackers-infilitrate-anu-it-systems/9951210 | https://www.cyberscoop.com/chinese-linked-hackers-breached-top-australian-defense-university-report/	CHN
265	Compromise of Cambodian election organizations	2018-07-10	A threat actor compromises opposition parties, as well as organizations charged with overseeing the 2018 Cambodian elections, for espionage purposes.	Believed to be the work of Leviathan	\N	https://www.fireeye.com/blog/threat-research/2018/07/chinese-espionage-group-targets-cambodia-ahead-of-elections.html | https://www.rfa.org/english/news/cambodia/hacked-07192018173610.html | https://www.apnews.com/0b52e20517a74b678cf5eae5d0e177ab	CHN
266	Targeting of a chemical plant in Ukraine	2018-07-11	A threat actor used a tool called VPNFilter to target a chemical plant in eastern Ukraine that provides chlorine to water- and sewage-treatment plants in that country. Ukraineâ€™s intelligence service claims to have thwarted the incident.	Believed to be the work of the same threat actors behind the alleged Russian compromise of networking equipment	\N	https://en.interfax.com.ua/news/general/517337.html | https://www.theregister.co.uk/2018/07/13/ukraine_vpnfilter_attack/ | https://dragos.com/blog/20180716UkraineChemicalPlantEvent.html	RUS
267	Targeting of chemical research and media organizations in Germany	2018-07-12	A threat actor targets German media companies and organizations involved in chemical weapons research, for the purpose of espionage.	Believed to be the work of Sandworm.	\N	https://www.verfassungsschutz.de/embed/broschuere-2018-07-bfv-cyber-brief-2018-02.pdf	RUS
268	Targeting of congressional campaigns for the 2018 U.S. midterm elections	2018-07-19	A threat actor targets the campaigns of candidates running for Congress in the 2018 U.S. midterm elections.	Believed to be the work of APT 28	\N	https://www.youtube.com/watch?v=NlCJokZcwJA | https://www.cyberscoop.com/microsoft-reveals-first-known-russian-hacking-attempt-aimed-2018-midterms/	RUS
269	Compromise of SingHealth, a large health-care provider in Singapore	2018-07-20	A threat actor compromises the networks of SingHealth, the largest health-care provider in Singapore. Personal data of over 1.5 million patients was compromised, including the pharmaceutical prescriptions of 160,000 people.	Believed to be the work of Whitefly.Â	\N	https://www.reuters.com/article/us-singapore-cyberattack/singapore-disconnects-healthcare-computers-from-the-internet-after-cyber-attack-idUSKBN1KE15X | https://www.straitstimes.com/politics/parliament-singhealth-attack-due-to-apt-group-typically-linked-to-foreign-governments-says	\N
270	Compromise of U.S. electric utility control rooms	2018-07-23	A threat actor compromised air-gapped, or isolated, networks owned by U.S. electric utility companies by penetrating the networks of trusted vendors.	Believed to be the work of Russian state-sponsored group Dragonfly, also known as Energetic Bear	Confirmation   https://www.wsj.com/articles/russian-hackers-reach-u-s-utility-control-rooms-homeland-security-officials-say-1532388110	\N	RUS
271	Targeting of the office of U.S. Senator Claire McCaskill	2018-07-26	The office of U.S. Senator Claire McCaskill (D-MO) announced that it was targeted by Russian state-sponsored cyber actors, following a report of the incident in the Daily Beast.	Believed to be the work of APT 28	\N	https://www.thedailybeast.com/russian-hackers-new-target-a-vulnerable-democratic-senator | https://www.mccaskill.senate.gov/media-center/news-releases/mccaskill-statement-on-report-of-attempted-russian-hacking	RUS
272	Targeting of Yahya Assiri	2018-08-01	A threat actor targeted Yahya Assiri, a critic of the Kingdom of Saudi Arabia and a researcher at Amnesty International, for espionage purposes. The threat actor used the Pegasus tool, created by the NSO Group.	\N	\N	https://www.amnesty.org/en/latest/research/2018/08/amnesty-international-among-targets-of-nso-powered-campaign/	SAU
277	Targeting of AMC Theatres	2018-09-06	A threat actor targeted U.S. movie theater chain AMC Theatres in 2014 using spear-phishing techniques. The U.S. Department of Justice alleges that the incident was related to the chain's screenings of The Interview, a movie depicting the assassination of North Korean leader Kim Jong-un.	Believed to be the work of Lazarus Group	Criminal charges   https://www.justice.gov/opa/pr/north-korean-regime-backed-programmer-charged-conspiracy-conduct-multiple-cyber-attacks-and	https://www.justice.gov/opa/pr/north-korean-regime-backed-programmer-charged-conspiracy-conduct-multiple-cyber-attacks-and	PRK
278	Targeting of Mammoth Screen	2018-09-06	A threat actor targeted Mammoth Screen, a UK production company that produced Opposite Number, a television drama set in North Korea.	Believed to be the work of Lazarus Group	\N	https://www.justice.gov/opa/pr/north-korean-regime-backed-programmer-charged-conspiracy-conduct-multiple-cyber-attacks-and	PRK
279	Targeting of U.S. defense contractors	2018-09-06	A threat actor targeted the networks of Lockheed Martin, a U.S. defense contractor. It is one of the developers of the Terminal High Altitude Area Defense (THAAD) system installed in South Korea.	Believed to be the work of Lazarus Group	Criminal charges   https://www.justice.gov/opa/pr/north-korean-regime-backed-programmer-charged-conspiracy-conduct-multiple-cyber-attacks-and	https://www.justice.gov/opa/pr/north-korean-regime-backed-programmer-charged-conspiracy-conduct-multiple-cyber-attacks-and	PRK
280	Targeting of the personal email accounts of U.S. Senators and staff	2018-09-19	A threat actor targeted the personal email accounts of U.S. senators and staffers, according to Senator Ron Wyden (D-OR) and an unnamed technology company.	\N	\N	https://apnews.com/7f101802563c425c825e0843ca3fa49b | https://www.documentcloud.org/documents/4906721-Wyden-cybersecurity-letter-9-19-18.html	\N
281	Poison Ivy	2018-09-21	This threat actor targets government and private-sector entities in the defense, maritime, and science and technology sectors in China for espionage purposes. It is particularly interested in information related to crossâ€“Taiwan Strait and U.S.-Sino relations.	\N	\N	http://blogs.360.cn/post/APT_C_01_en.html	\N
282	Targeting of Omar Abdulaziz	2018-10-01	A threat actor targeted the iPhone of Omar Abdulaziz, a critic of the Kingdom of Saudi Arabia living in Canada, for espionage purposes. The threat actor uses the Pegasus tool, created by the NSO Group.	\N	\N	https://citizenlab.ca/2018/10/the-kingdom-came-to-canada-how-saudi-linked-digital-espionage-reached-canadian-soil/	SAU
283	Global bank attacks	2018-10-03	A North Korean group is believed to have stolen hundreds of millions of dollars by infiltrating the computer systems of banks around the world since 2014.	Suspected to be the work of the Lazarus Group.	\N	https://www.forbes.com/sites/leemathews/2019/03/11/north-korean-hackers-have-raked-in-670-million-via-cyberattacks/#4b11848c7018 | https://www.nbcnews.com/tech/security/north-korean-malware-dubbed-hidden-cobra-swindled-millions-atms-n916216 | https://content.fireeye.com/apt/rpt-apt38	PRK
284	Compromise of the Canadian Centre for Ethics in Sport	2018-10-04	A threat actor compromised the Canadian Centre for Ethics in Sport. Seven of the individuals alleged to be behind this incident, believed to be Russian military intelligence (known as GRU), were indictedÂ by the U.S. Justice Department. Canada issued a statement attributing the incident to Russian military intelligence.	Believed to be the work ofÂ APT 28	Denouncement   https://www.canada.ca/en/global-affairs/news/2018/10/canada-identifies-malicious-cyber-activity-by-russia.html	https://www.canada.ca/en/global-affairs/news/2018/10/canada-identifies-malicious-cyber-activity-by-russia.html | https://www.justice.gov/opa/pr/us-charges-russian-gru-officers-international-hacking-and-related-influence-and	RUS
285	Compromise of the Court of Arbitration for Sport	2018-10-04	A threat actor compromised the Court of Arbitration for Sport. Seven of the individuals alleged to be behind this incident, believed to be Russian military intelligence (known as GRU), were indicted by the U.S. Justice Department.	Believed to be the work ofÂ APT 28	\N	https://www.justice.gov/opa/pr/us-charges-russian-gru-officers-international-hacking-and-related-influence-and	RUS
286	Compromise of FIFA	2018-10-04	A threat actor compromised the Federation Internationale de Football Association (FIFA). Seven of the individuals alleged to be behind this incident, believed to be Russian military intelligence (known as GRU), were indicted by the U.S. Justice Department.	Believed to be the work ofÂ APT 28	\N	https://www.justice.gov/opa/pr/us-charges-russian-gru-officers-international-hacking-and-related-influence-and	RUS
287	Targeting of the Organization for the Prohibition of Chemical Weapons	2018-10-04	A threat actor, believed to be Russian military intelligence, targeted the office of the Organization for the Prohibition of Chemical Weapons in The Hague with a view of compromising its Wi-Fi network for espionage purposes. Dutch authorities were able to foil the operation, and in a joint press conference with UK officials publicly identified four suspected Russian intelligence officers involved. The United States, Australia, Canada, and New Zealand issued statements denouncing Russia's cyber operations.	Believed to be the work of APT 28	Denouncement   https://english.defensie.nl/latest/news/2018/10/04/netherlands-defence-intelligence-and-security-service-disrupts-russian-cyber-operation-targeting-opcw	https://english.defensie.nl/latest/news/2018/10/04/netherlands-defence-intelligence-and-security-service-disrupts-russian-cyber-operation-targeting-opcw | https://www.justice.gov/opa/pr/us-charges-russian-gru-officers-international-hacking-and-related-influence-and	RUS
288	Compromise of the U.S. Anti-Doping Agency	2018-10-04	A threat actor compromised the U.S. Anti-Doping Agency. Seven of the individuals alleged to be behind this incident, believed to be Russian military intelligence (known as GRU), were indicted by the U.S. Justice Department.	Believed to be the work ofÂ APT 28	Criminal charges   https://www.justice.gov/opa/pr/us-charges-russian-gru-officers-international-hacking-and-related-influence-and	https://www.justice.gov/opa/pr/us-charges-russian-gru-officers-international-hacking-and-related-influence-and	RUS
289	Targeting of Westinghouse Electric Corporation	2018-10-04	A threat actor targeted Westinghouse Electric Company, a nuclear power developer, for espionage purposes. One of the individuals alleged to be behind this incident, believed to be Russian military intelligence (known as GRU), was indicted by the U.S. Justice Department.	Believed to be the work ofÂ APT 28	Criminal charges   https://www.justice.gov/opa/pr/us-charges-russian-gru-officers-international-hacking-and-related-influence-and	https://www.justice.gov/opa/pr/us-charges-russian-gru-officers-international-hacking-and-related-influence-and	RUS
290	Compromise of American aerospace companies	2018-10-30	This threat actor reportedly intruded into American aerospace companies' computer systems to steal intellectual property and business information, including information related to turbofan engines used in commercial aircraft.	China's Jiangsu Ministry of State Security	Criminal charges   https://www.justice.gov/opa/pr/chinese-intelligence-officers-and-their-recruited-hackers-and-insiders-conspired-steal	https://www.justice.gov/opa/pr/chinese-intelligence-officers-and-their-recruited-hackers-and-insiders-conspired-steal	CHN
291	Targeting of Austal	2018-11-02	Austal, a major Australian defense contractor and shipbuilder, was targeted in a data breach. Hackers gained access to ship designs and personnel contact information.	Unknown	\N	https://www.reuters.com/article/us-australia-iran-cybercrime/australias-cyber-security-chief-says-austal-defense-hack-investigation-may-take-years-idUSKCN1NI03X | https://www.abc.net.au/news/2018-11-02/austal-ship-cyber-attack-and-extortion-attempt-national-security/10458982 | https://www.asx.com.au/asxpdf/20181101/pdf/43zydw0t7l5lz8.pdf	\N
292	Jiangsu Province Ministry of State Security (JSSD)	2018-11-05	This threat actor, headquartered in Nanjing, China, is a provincial foreign intelligence arm of China's Ministry of State Security. Its activities include domestic counterintelligence, nonmilitary foreign intelligence, and political and domestic security. From at least January 2010, this threat actor has targeted U.S. and European commercial airliners for the purpose of stealing trade secrets. Several intelligence officers have been charged and indicted by the U.S. Department of Justice.	Linked to Turbine Panda and China's Ministry of State Security	\N	https://www.justice.gov/opa/pr/chinese-intelligence-officers-and-their-recruited-hackers-and-insiders-conspired-steal | https://www.csoonline.com/article/3445230/china-supported-c919-airliner-development-through-cyberespionage.html	CHN
293	Compromise of Ukrainian government	2018-11-20	A Russian actor tied to Russiaâ€™s Federal Security Service (FSB) targeted Ukrainian government agencies with a backdoor attacker called Pterodo before and during Russiaâ€™s seizure of Ukrainian vessels.	Believed to be the work of Gamaredon.	\N	https://www.defenseone.com/technology/2018/12/russia-launched-cyber-attacks-against-ukraine-ship-seizures-firm-says/153375/ | https://www.scmagazine.com/home/security-news/gamaredon-like-fancy-bear-and-cozy-bear-steps-up-cyberattacks-against-ukraine-others/	RUS
294	Targeting of Mexican journalistsâ€™ mobile devices	2018-11-27	The Mexican government is suspected of using spyware to infiltrate journalistsâ€™ messages.	Believed to be the work of the Mexican government.	\N	https://www.nytimes.com/2018/11/27/world/americas/mexico-spyware-journalist.html | https://www.nytimes.com/2017/06/20/world/americas/mexico-spyware-surveillance-journalists-activists-investigation.html?module=inline | https://www.timesofisrael.com/israeli-spyware-said-used-by-mexican-government-to-target-dissident-journalists/	\N
295	Targeting of emails of German lawmakers, military officials, and embassy staff	2018-11-29	German security officials detected a cyberattack, believed to be by the Russian group Snake, on the email accounts of German celebrities, lawmakers, military officials, and staff of several German embassies.	Believed to be the work of Russian hacker group Snake.	\N	https://www.reuters.com/article/germany-cyber-russia/germany-detects-new-cyber-attack-by-russian-hacker-group-spiegel-idUSL8N1Y47J5 | https://www.bloomberg.com/news/articles/2018-11-29/germany-suspects-russia-linked-hackers-in-attacks-on-politicians | https://www.forbes.com/sites/daveywinder/2019/01/05/russia-or-the-far-right-who-hacked-german-politics/#6c534f8112c1	RUS
296	Compromise of Marriott International	2018-11-30	Marriott reported a massive data breach that affected up to five hundred million customers in its Starwood hotels reservation system. U.S. private investigators believe China is behind the hack.	Suspected to be the work of Chinese operatives working for the Ministry of State Security.	\N	https://www.nytimes.com/2018/12/11/us/politics/trump-china-trade.html | https://www.wsj.com/articles/marriott-says-hackers-swiped-millions-of-passport-numbers-11546605000 | https://www.cnn.com/2018/11/30/tech/marriott-hotels-hacked/index.html	CHN
297	Attempt to compromise Ukraine's judicial system	2018-12-04	Ukraineâ€™s security agency thwarted an attack attempting to target the countryâ€™s court system.	Believed to be the work of a Russian hacking group.	\N	https://www.apnews.com/6eb40bb43cc74c6eb5b9e386ee62aa20 | https://www.rferl.org/a/ukraine-cyberattack-thwarted/29638290.html	RUS
298	Targeting of the Parliament of Australia	2018-12-07	An attack targeted computer systems in both houses of the Parliament of Australia. The systems of the ruling Liberal-National Coalition Party and Labor, the main opposition party, were compromised, but there is no evidence of electoral interference.	Unknown	\N	https://www.wsj.com/articles/iran-blamed-for-cyberattack-on-australias-parliament-11550736796 | http://fortune.com/2019/02/18/australia-parliament-hack/ | https://www.nytimes.com/2019/02/07/world/australia/cyberattack-parliament-hack.html	\N
299	APT 39	2018-12-12	This threat actor, operating since November 2014, focuses on the Middle East. It mainly targets the telecommunications industry, and also targets the travel industry and supporting IT firms, and the high-tech industry.	Believed to be connected to the Iranian government.	\N	https://www.fireeye.com/blog/threat-research/2019/01/apt39-iranian-cyber-espionage-group-focused-on-personal-information.html | https://securityaffairs.co/wordpress/80450/apt/iran-apt39-cyberespionage.html	IRN
300	Targeting of U.S. Navy contractors	2018-12-14	In a series of incidents, Chinese hackers breached U.S. Navy contractorsâ€™ systems to steal information including ship maintenance data and missile plans.	Believed to be the work of APT 10.	\N	https://www.wsj.com/articles/u-s-navy-is-struggling-to-fend-off-chinese-hackers-officials-say-11544783401 | https://www.zdnet.com/article/us-charges-two-chinese-nationals-for-hacking-cloud-providers-nasa-the-us-navy/ | https://www.justice.gov/opa/pr/two-chinese-hackers-associated-ministry-state-security-charged-global-computer-intrusion	CHN
301	Compromise of the EU's diplomatic communication network	2018-12-18	Hackers have infiltrated the EUâ€™s diplomatic communication network for years, using phishing attacks to steal sensitive documents related to trade negotiations and meetings with foreign leaders.	Suspected to be the work of Chinese military hackers.	\N	https://www.nytimes.com/2018/12/18/us/politics/european-diplomats-cables-hacked.html | https://www.cnn.com/2018/12/19/politics/european-union-hack-intl/index.html	CHN
302	Compromise of Managed Service Providers and technology companies	2018-12-20	The threat actor compromised eight technology service providers, including Hewlett Packard Enterprise and IBM (their cloud services in particular were targeted), to steal commercial secrets from over forty-five client technology companies. The victims include Swedish telecom giant Ericsson, U.S. Navy shipbuilder Huntington Ingalls Industries, and travel reservation system Sabre.	China's Tianjin State Security Bureau	Criminal charges   https://www.justice.gov/opa/pr/two-chinese-hackers-associated-ministry-state-security-charged-global-computer-intrusion	https://www.justice.gov/opa/pr/two-chinese-hackers-associated-ministry-state-security-charged-global-computer-intrusion	CHN
316	Compromise of British infrastructure	2019-04-02	A threat actor compromised the British Post Office and local government networks, stealing personal dataâ€”including email addresses and mobile phone numbersâ€”of thousands of employees.	Iranian Revolutionary Guard	Confirmation   https://www.mirror.co.uk/news/uk-news/major-cyber-attack-uk-infrastructure-14226055	https://www.mirror.co.uk/news/uk-news/major-cyber-attack-uk-infrastructure-14226055	IRN
303	Attack on Italian oil firm Saipem	2018-12-20	An attack on the Italian oil firm Saipem targeted servers based in India, Kuwait, Saudi Arabia, Scotland, and the United Arab Emirates. Hackers used a variant of the Shamoon virus.	Possibly linked to an Iran-based group that uses the Shamoon virus to target oil and gas entities with a connection to Saudi Arabia.	\N	https://www.reuters.com/article/us-italy-cyber-saipem/saipem-servers-suffer-cyber-attack-in-middle-east-idUSKBN1O92B1 | https://www.bloomberg.com/news/articles/2018-12-10/middle-east-servers-targeted-in-cyberattack-against-saipem | http://www.saipem.com/sites/SAIPEM_en_IT/con-side-dx/Press%20releases/2018/Cyber%20attack%20update.page	IRN
304	Compromise of South Korean resettlement agency	2018-12-28	The personal information of nearly one thousand North Koreans who defected to South Korea was leaked after unknown hackers gained access to the database of South Koreaâ€™s resettlement agency.	Suspected to be the work of North Korean authorities.	\N	https://www.nytimes.com/2018/12/28/world/asia/north-korea-defectors-hack.html | https://www.bbc.com/news/world-asia-46698646 | https://www.reuters.com/article/us-northkorea-southkorea/mystery-hacker-steals-data-on-1000-north-korean-defectors-in-south-idUSKCN1OR0CS	PRK
305	Global hijacking of domain name system (DNS)	2019-01-09	An unknown actor with a connection to Iran hijacked DNS records to target the traffic of governments and telecommunications organizations around the world.	Suspected to be the work of Iranian actors.	\N	https://www.wired.com/story/iran-dns-hijacking/ | https://www.fireeye.com/blog/threat-research/2019/01/global-dns-hijacking-campaign-dns-record-manipulation-at-scale.html | https://blog.talosintelligence.com/2018/11/dnspionage-campaign-targets-middle-east.html	IRN
306	Attempted attack on the Democratic National Convention (DNC) during 2018 elections	2019-01-18	The DNC alleged it was targeted in an unsuccessful cyberattack eight days after the 2018 elections in an attempted spear-phishing campaign.	Suspected to be the work of the Dukes.Â	\N	https://www.wsj.com/articles/dnc-says-russia-tried-to-hack-into-its-computer-network-days-after-2018-midterms-11547831410 | https://www.axios.com/democrats-dnc-hacking-russia-0814744d-c885-411c-a73e-234699229879.html | https://www.nytimes.com/2019/01/18/technology/dnc-russian-hacking.html	RUS
307	Cyber espionage by the United Arab Emirates (UAE)	2019-01-30	Former U.S. government intelligence operatives working for the UAE used the spying tool Karma to hack the iPhones of activists, diplomats, and rival foreign leaders.\n\nÂ	Believed to be the work of the UAE government.	\N	https://www.reuters.com/article/us-usa-spying-karma-exclusive/exclusive-uae-used-cyber-super-weapon-to-spy-on-iphones-of-foes-idUSKCN1PO1AN | https://www.nbcnews.com/tech/security/how-uae-used-u-s-mercenaries-cyber-super-weapon-spy-n964436	ARE
308	Targeting of U.S. and European think tanks	2019-01-31	HackersÂ set up fake login pages or sentÂ spoof e-mails to people who work with the think tanks in an attempt to trick them into handing over information, such as passwords.	Believed to be the work of Fancy Bear.	\N	https://www.cnn.com/2019/01/30/politics/fancy-bear-microsoft-csis-think-tank/index.html | https://www.newsweek.com/russian-military-intelligence-hackers-dnc-washington-1313036	RUS
309	Targeting of Visma	2019-02-06	Hackers used malware from the dark web to target a Norwegian internet service provider. The goal of the attack was to gain access to customersâ€™ intellectual property, strategic plans, and emails.	Believed to be the work of APT 10.	\N	https://www.recordedfuture.com/apt10-cyberespionage-campaign/ | https://www.reuters.com/article/us-china-cyber-norway-visma/china-hacked-norways-visma-to-steal-client-secrets-investigators-idUSKCN1PV141 | https://www.nytimes.com/2019/02/18/technology/hackers-chinese-iran-usa.html	CHN
310	Targeting of U.S. university and think tank with BabyShark malware	2019-02-22	A threat actor used the malware BabyShark, which uses infrastructure associated with North Korean campaigns. The malware was delivered in November 2018 via spear-phishing emails written to appear as though they were sent from a nuclear security expert who works as a consultant for the U.S. government. The subject of the emails referenced North Korea's nuclear program.	\N	\N	https://unit42.paloaltonetworks.com/new-babyshark-malware-targets-u-s-national-security-think-tanks/	PRK
311	Targeting of Internet Research Agency	2019-02-26	U.S. Cyber Command conducted operations to disable online activities of the Internet Research Agency (IRA), a Russia-based company closely affiliated to the Russian government that conducts information operations. The operation was meant to prevent the IRA from interfering in the 2018 U.S. midterm elections.	U.S. Cyber Command	\N	\N	\N
312	U.S. Cyber Command offensive attack of Russian troll farm	2019-02-27	In November 2018, the U.S. Cyber Command launched an offensive campaign to combat a Russian troll operation known for using disinformation tactics.	U.S. Cyber Command	\N	https://www.washingtonpost.com/world/national-security/us-cyber-command-operation-disrupted-internet-access-of-russian-troll-factory-on-day-of-2018-midterms/2019/02/26/1827fc9e-36d6-11e9-af5b-b51b7ff322e9_story.html?utm_term=.9be95dc8f486 | https://www.nytimes.com/2018/10/23/us/politics/russian-hacking-usa-cyber-command.html	USA
313	Targeting of universities' maritime military secrets	2019-03-05	Chinese hackers targeted twenty-seven universities in the United States, Canada, and Southeast Asia as part of a scheme to steal research about maritime technology under development for military use.	Believed to be the work of Leviathan.	\N	https://www.wsj.com/articles/chinese-hackers-target-universities-in-pursuit-of-maritime-military-secrets-11551781800 | http://fortune.com/2019/03/05/chinese-hackers-targeted-27-universities-to-steal-maritime-research-report-finds/	CHN
314	Whitefly	2019-03-06	This threat actor has been active since mid-2017, targeting mainly health-care, media, telecommunications, and engineering organizations in Singapore, in addition to multinational companies with a presence in the country. The group has also targeted defense, telecommunications, and energy companies in Russia, the United Kingdom, and Southeast Asia. The group relies on a combination of custom malware, open-source hacking tools, and legitimate applications to achieve its goals.	Believed to be behind the Singapore health-care breach in July 2018.	\N	https://www.securityweek.com/massive-singapore-healthcare-breach-linked-whitefly-cyberspy-group | https://www.symantec.com/blogs/threat-intelligence/whitefly-espionage-singapore | https://www.reuters.com/article/singapore-cyberattack-symantec/state-sponsored-espionage-group-whitefly-behind-major-singapore-cyberattack-report-idUSL1N20T03V	\N
315	2019 Indonesian elections	2019-03-12	Senior Indonesian election officials accused Chinese and Russian hackers of manipulating and modifying Indonesia's voter data base to disrupt the presidential elections.	Believed to be the work of Russian and Chinese hackers.	\N	https://www.bloomberg.com/news/articles/2019-03-12/indonesia-says-poll-under-attack-from-chinese-russian-hackers | https://www.reuters.com/article/us-indonesia-election/indonesia-says-cyber-attacks-wont-disrupt-elections-idUSKBN1QU135	\N
317	Compromise of Bayer Pharmaceuticals	2019-04-04	A threat actor put malicious software on Bayer's computer system but did not steal any information, as reported by the company.	Wicked Panda	\N	https://www.cyberscoop.com/bayer-breached-china-wicked-panda/	CHN
319	Chinese intelligence repurposed NSA tools to attack private companies	2019-05-06	The threat actor repurposed hacking tools used against them by the U.S. National Security Agency (NSA) to attack private companies in Asia and Europe. These attacks went undetected for two years.	APT 3	\N	https://www.symantec.com/blogs/threat-intelligence/buckeye-windows-zero-day-exploit	CHN
320	Targeting of secure messaging app used by Hong Kong protesters	2019-06-13	Hong Kong authorities used a network of Chinese computers to track protesters' organizing activity on Telegram, a secure messaging app.	Hong Kong police	\N	https://www.bloomberg.com/news/articles/2019-08-31/hong-kong-cyber-attack-briefly-disrupts-key-protester-forum | https://www.nytimes.com/2019/06/13/world/asia/hong-kong-telegram-protests.html	\N
321	Attack on Iranian computer systems	2019-06-22	U.S. Cyber Command hacked Iranian rocket and missile launch systems in retaliation for the downing of a U.S. drone and attacks on oil tankers in the Strait of Hormuz. Iranian officials said the attack was not successful.	U.S. Cyber Command	Denouncement   https://www.reuters.com/article/us-mideast-iran-usa-cyber-idUSKCN1TP0B1?utm_campaign=trueAnthem%3A%20Trending%20Content&amp;utm_content=5d10beeeb35fc8000145c351&amp;utm_medium=trueAnthem&amp;utm_source=twitter	https://www.nytimes.com/2019/06/22/us/politics/us-iran-cyber-attacks.html	USA
322	Attacks on private U.S. companies	2019-06-22	This threat actor increased malicious activity targeting U.S. companies following a U.S. attack on Iranian computer systems.	Iran	Confirmation   https://www.dhs.gov/cisa/news/2019/06/22/cisa-statement-iranian-cybersecurity-threats	https://www.bloomberg.com/news/articles/2019-06-22/iran-increases-cyberattacks-on-the-u-s-amid-tensions-dhs-says	IRN
323	Operation Soft Cell	2019-06-25	This threat actor hacked global telecommunications companies for personal data of government officials, activists, and dissidents of interest to Beijing.	APT 10	\N	https://www.cybereason.com/blog/operation-soft-cell-a-worldwide-campaign-against-telecommunications-providers	CHN
324	Compromise of Yandex	2019-06-27	This threat actor deployed Regin, a rare type of malware, in an attempt to spy on user accounts for Yandex, a Russian search engine and email provider.	Five Eyes	Confirmation   https://www.reuters.com/article/us-usa-cyber-yandex-exclusive/exclusive-western-intelligence-hacked-russias-google-yandex-to-spy-on-accounts-sources-idUSKCN1TS2SX	https://www.reuters.com/article/us-usa-cyber-yandex-exclusive/exclusive-western-intelligence-hacked-russias-google-yandex-to-spy-on-accounts-sources-idUSKCN1TS2SX	\N
325	Targeting of German energy technology, chemicals, and consumer goods companies, among others	2019-07-24	A threat actor used aÂ Trojan horse to gainÂ remote backdoor access to German energy technology company Siemens, chemical firm BASF, and consumer goods company Henkel. Non-German companies Roche, Lion Air, and Marriott were also targeted.	Believed to be the work of Winnti.	\N	https://www.reuters.com/article/us-germany-cyber/basf-siemens-henkel-roche-target-of-cyber-attacks-idUSKCN1UJ147 | https://www.ibtimes.com/cyber-war-news-german-companies-siemens-basf-hit-alleged-chinese-cyberattacks-2808573	CHN
326	Targeting of investigative journalists at Bellingcat	2019-07-26	A threat actor conducted a phishing attack on investigative journalists at Bellingcat who have been probing Russian intelligence activities.	Believed to be the work of Fancy Bear.	\N	https://www.ft.com/content/876fb2d8-af92-11e9-8030-530adfa879c2 | https://threatconnect.com/blog/building-out-protonmail-spoofed-infrastructure/	RUS
327	Targeting of U.S. utility companies	2019-08-01	Between July 19 and July 25, 2019, a threat actor sent several spear-phishing emails to three U.S. companies in the utility sector. The emails were sent from a domain impersonating that of the National Council of Examiners for Engineering and Surveying, an authority in the industry. The emails contained Microsoft Word attachments that used macros to install and run a new remote-access Trojan (RAT) called LookBack.	Unnamed state-sponsored APT	\N	https://www.proofpoint.com/us/threat-insight/post/lookback-malware-targets-united-states-utilities-sector-phishing-attacks | https://threatpost.com/nation-state-apts-target-u-s-utilities-with-dangerous-malware/146910/	\N
328	Targeting of Internet of Things (IoT) devices used by Microsoft customers	2019-08-05	The threat actor exploited office devicesâ€™ weak, outdated security to access the networks of several Microsoft customers and infiltrate accounts with more privileges.	Believed to be the work of Strontium, also known as APT 28 and Fancy Bear.	\N	https://www.forbes.com/sites/zakdoffman/2019/08/05/microsoft-warns-russian-hackers-can-breach-companies-through-millions-of-simple-iot-devices/#51543552617f | https://www.cyberscoop.com/russian-apt-iot-device-security/	RUS
329	Compromise of Bahraini government agencies and critical infrastructure	2019-08-07	A threat actor broke into the systems of Bahrain's National Security Agency, Ministry of Interior, and office of the first deputy prime minister. On July 25, 2019, Bahraini authorities detected intrusions into its electric and water authority that shut down several systems. The attacks were similar to two hacks in 2012, in which the Shamoon virus was used to knock Qatar's natural gas firm RasGas offline and wipe data from the hard drives at Saudi Aramco, Saudi Arabia's national oil company.	\N	\N	https://www.wsj.com/articles/high-level-cyber-intrusions-hit-bahrain-amid-tensions-with-iran-11565202488 | https://www.forbes.com/sites/zakdoffman/2019/08/08/iranian-hackers-suspected-of-cyberattacks-on-bahrain-sending-message-beyond-the-gulf-report/#55cc36a8324b	IRN
330	APT 41	2019-08-07	This threat actor has, since 2014, conducted operations backed by the Chinese government, including targeting the health-care and high-tech sectors and conducting espionage against political dissidents. It has simultaneously conducted its own for-profit illicit activity in the video games industry, amassing millions of dollars in digital currency to be sold to gamers on the black market. The threat actor operates outside of state control but is linked to other Chinese APT malware actors and tools on a part-time or contractual basis, or is a full-time, state-sponsored APT actor that simultaneously conducts nonstate campaigns for supplemental income. This threat actor is a notable example of the blurring lines between state-sponsored and commercial cyber criminals.	Also known as Earth Longzhi.	\N	https://content.fireeye.com/apt-41/rpt-apt41/ | https://www.ft.com/content/965ceffc-b8ea-11e9-8a88-aa6628ac896c	CHN
331	Targeting of the Australian Parliament, including the Liberal, National, and Labor Parties	2019-08-15	A threat actor targeted the computer network of the Parliament of Australia. The hackers breached the Parliament's network and the networks of the three largest political parties.	Chinaâ€™s Ministry of State Security	\N	https://www.reuters.com/article/us-australia-china-cyber-exclusive/exclusive-australia-concluded-china-was-behind-hack-on-parliament-political-parties-sources-idUSKBN1W00VF | https://www.theguardian.com/australia-news/2019/feb/08/asio-australian-security-services-hack-data-breach-investigate-attempted-cyber-attack-parliament	CHN
332	Targeting of embassies and foreign ministries in Eastern Europe and Central Asia	2019-08-20	A threat actor targeted embassies and foreign ministries in Eastern Europe and Central Asia with a phishing campaign that deployed a form of Zebrocy malware on computers, creating backdoors.Â	Believed to be the work of Sednit, also known as APT 28, Fancy Bear, and Strontium.	\N	https://www.cyberscoop.com/russia-zebrocy-eset/ | https://www.welivesecurity.com/2019/09/24/no-summer-vacations-zebrocy/	RUS
333	Autumn Apertureâ€”use of malicious websites to target foreign ministries and other entities	2019-08-22	A threat actor targeted a number of foreign ministries, a Chinese technology company, Stanford University, think tanks in the United States and the United Kingdom, and other entities that have focused on North Korea's nuclear efforts or the related international sanctions. The threat actor created a network of malicious websites imitating the login portals of targets. This incident is believed to be an extension of the 2018 BabyShark campaign.	Believed to be the work of Kimusky, also known as Thallium and Smoke Screen.	\N	https://www.cyberscoop.com/north-korean-hacking-espionage-phishing/ | https://www.anomali.com/blog/suspected-north-korean-cyber-espionage-campaign-targets-multiple-foreign-ministries-and-think-tanks	PRK
334	Targeting of Czech Foreign Ministry	2019-08-31	A threat actor launched a persistent campaign against the Foreign Ministry of the Czech Republic that lasted several months. This campaign follows previous attacks on the Czech Foreign Ministry in 2018 and 2017.	Russian military intelligence agency, known as GRU	\N	https://www.reuters.com/article/us-czech-security-cyber/foreign-power-was-behind-cyber-attack-on-czech-ministry-senate-idUSKCN1V31DS?il=0 | https://apnews.com/74c8dd79f7ba4ee2b695ae0b17ee6d58	RUS
335	Compromise of websites related to Uighur communities	2019-09-03	Multiple threat actors compromised and exploited eleven websites that published news and cultural information related to the Uighur populations in China, particularly the East Turkestan region. The threat actors imitated the domains of Google, the Turkistan Times, and the Uyghur Academy, and used Google applications to gain access to Gmail accounts. Among other sensitive details collected were the hacked devicesâ€™ unique identification numbers, phone numbers, locations, central processing unit (CPU) data, and usernames.	Believed to be the work of at least two unnamed APT groups, including Evil Eye	\N	https://www.cyberscoop.com/china-uyghur-hacking-china-android-iphone/ | https://www.volexity.com/blog/2019/09/02/digital-crackdown-large-scale-surveillance-and-exploitation-of-uyghurs/	CHN
336	Targeting of enterprise VPN servers from Fortinet and Pulse Secure	2019-09-05	Multiple threat actors targeted secure sockets layer (SSL) virtual private network (VPN) servers provided by cybersecurity companies Fortinet and Pulse Secure. It is uncertain whether the attacks were successful.	Believed to be the work of APT 5, also known as Manganese, and several other threat groups.	\N	\N	CHN
337	Targeting of telecommunications operators in countries through which Uighurs are known to travel	2019-09-05	Multiple threat actors compromised telecoms networks across Central and Southeast Asia. The attacks were part of a wider cyber-espionage campaign targeting diplomats and state officials, and they signal China's ability and intent to track the movements of Uighurs along a number of transit routes that they use to escape state persecution.	Believed to be the work of Chinese state-sponsored hackers.	\N	https://www.reuters.com/article/us-china-cyber-uighurs/china-hacked-asian-telcos-to-spy-on-uighur-travelers-sources-idUSKCN1VQ1A5 | https://telecom.economictimes.indiatimes.com/news/china-hacked-indian-other-asian-telcos-to-spy-on-uighurs/71019842	CHN
338	Targeting of over sixty universities in multiple countries, including the United States and United Kingdom	2019-09-11	A threat actor launched a phishing operation with spoofed login pages to steal the credentials of users at over sixty universities in the United States, United Kingdom, and elsewhere.	Believed to be the work of Cobalt Dickens.	\N	https://www.secureworks.com/blog/cobalt-dickens-goes-back-to-school-again | https://www.cyberscoop.com/cobalt-dickens-iran-universities-hacking-secureworks/	IRN
339	Autumn Apertureâ€”malware embedded in antiquated file types	2019-09-11	A threat actor targeted U.S.-based entities by emailing them malware-laced Microsoft Word documents written by industry experts. The trojanized documents discussed nuclear deterrence, North Korea's nuclear submarine program, and economic sanctions on the North Korean regime. This incident is believed to be an extension of the August Autumn Aperture campaign.	Believed to be the work of Kimusky, also known as Thallium and Smoke Screen.	\N	https://blog.prevailion.com/2019/09/autumn-aperture-report.html | https://www.cyberscoop.com/north-korea-hackers-kimsuky-microsoft-word-prevailion/	PRK
340	Targeting of senior members of Tibetan groups	2019-09-24	A threat actor aimed to infect mobile phones belonging to senior members of Tibetan groups, including people who worked directly for the Dalai Lama and lawmakers in Tibet's parliament. The threat actor posed as a human rights worker or journalist and contacted victims through WhatsApp. The campaign involved Android browser vulnerabilities and Android and iOS spyware. The tools appeared in similar attacks, discovered in September, carried out against China's Uighur population.	Believed to be the work of Poison Carp.	\N	https://www.cyberscoop.com/tibet-citizen-lab-spyware-espionage/ | https://www.reuters.com/article/us-china-cyber-tibetans/chinese-hackers-who-pursued-uighurs-also-targeted-tibetans-researchers-idUSKBN1W90XN | https://citizenlab.ca/2019/09/poison-carp-tibetan-groups-targeted-with-1-click-mobile-exploits/	CHN
341	Poison Carp	2019-09-24	This threat actor has targeted senior members of Tibetan groups by sending malicious links in WhatsApp messages, while posing as nongovernmental organization workers, journalists, or other fake personas.	Also known as Evil Eye	\N	https://www.volexity.com/blog/2019/09/02/digital-crackdown-large-scale-surveillance-and-exploitation-of-uyghurs/ | https://citizenlab.ca/2016/01/citizen-lab-palo-alto-networks-scarlet-mimic	CHN
342	Compromise of Airbus suppliers	2019-09-26	A threat actor targeted virtual private networks (VPNs) used by suppliers of European aerospace company Airbus with a series of attacks. The attacks resulted in unauthorized access to data, including the theft of documents related to Airbus's military transport plane A400M, designed with one of the most powerful propeller engines in the world.	Believed to be the work of APT 10 or the Jiangsu Province Ministry of State Security.	\N	https://www.france24.com/en/20190926-airbus-hit-by-series-of-cyber-attacks-on-suppliers | https://www.reuters.com/article/us-airbus-cyberattack-report/hackers-tried-to-steal-airbus-secrets-via-contractors-afp-idUSKBN1WB0U9	CHN
343	Targeting of Japanese organizations	2019-10-02	Two Chinese government threat actors used a number of zero-day vulnerabilities in common Japanese software to target Japanese organizations over the course of several years.	APT 17 and Bronze Butler	\N	https://threatpost.com/virus-bulletin-japanese-attacks-apt-strategygy/148859/	CHN
344	Targeting of Egyptian dissidents	2019-10-03	The Egyptian government installed mobile apps on targetsâ€™ phones to extract files, track their locations, and identify contacts.	Government of Egypt	\N	https://www.nytimes.com/2019/10/03/world/middleeast/egypt-cyber-attack-phones.html | https://research.checkpoint.com/2019/the-eye-on-the-nile/	\N
345	PKplug	2019-10-03	A Chinese-linked threat actor group active in Southeast Asia	China	\N	https://unit42.paloaltonetworks.com/pkplug_chinese_cyber_espionage_group_attacking_asia/	CHN
346	Attacks in East and Southeast Asia	2019-10-03	Chinese government threat actor PKplug targeted organizations in East and Southeast Asia.	PKplug	\N	https://unit42.paloaltonetworks.com/pkplug_chinese_cyber_espionage_group_attacking_asia/	CHN
347	Attack on U.S. presidential campaign government officials, journalists, and prominent expatriate Iranians	2019-10-04	Iranian threat actor Phosphorus attacked 241 email accounts associated with a U.S. presidential campaign government officials, and journalists, and prominent expatriate Iranians.	Phosphorus	\N	https://blogs.microsoft.com/on-the-issues/2019/10/04/recent-cyberattacks-require-us-all-to-be-vigilant/	IRN
348	Targeting of a U.S. presidential campaign	2019-10-04	A threat actor targeted the email accounts of an unnamed U.S. presidential campaign, current and former U.S. officials and journalists, and others. During a thirty-day period in August and September, Microsoft observed more than 2,700 attempts to identify the emails of specific customers and 241 hacks.Â  Four accounts were compromised, though not those connected to the presidential campaign or the officials. A threat actor linked to the Iranian government unsuccessfully attempted to break into President Donald J. Trump's reelection campaign, according to sources familiar with the incident.Â	Believed to be the work of Phosphoros, also known as APT 35	\N	https://www.bloomberg.com/news/articles/2019-10-04/microsoft-says-iran-tried-to-hack-a-u-s-presidential-campaign | https://www.reuters.com/article/us-cyber-security-iran-trump-exclusive/exclusive-trump-campaign-targeted-by-iran-linked-hackers-sources-idUSKBN1WJ2B4	IRN
349	Targeting of Moroccan activists	2019-10-10	Amnesty International released a report showing how Moroccoâ€™s government used the NSO Groupâ€™s Pegasus malware to target two human rights activists in Morocco.	Government of Morocco	\N	https://www.amnesty.org/en/latest/research/2019/10/morocco-human-rights-defenders-targeted-with-nso-groups-spyware/	\N
350	Targeting of Russian speakers	2019-10-10	ESET researchers discovered a new malware called Attor that has been used to target only a few dozen victims since 2013. The victims include diplomatic and government institutions and the malware is designed to steal encryption information from certain applications.	Unknown	\N	https://www.welivesecurity.com/2019/10/10/eset-discovers-attor-spy-platform/	\N
351	KINGDOM	2019-10-12	This threat actor, believed to be linked to Saudi Arabia, targetsÂ Saudi dissidents and foreign journalists with NSO Group's Pegasus malware.Â	\N	\N	https://citizenlab.ca/2018/10/the-kingdom-came-to-canada-how-saudi-linked-digital-espionage-reached-canadian-soil/	SAU
352	Targeting of European and North American aerospace companies	2019-10-14	A threat actor conducted a multiyear espionage effort aimed at the theft of intellectual property from European and North American aerospace companies to further the development of China's C919 aircraft.	Believed to be the work of Turbine Panda	\N	https://www.crowdstrike.com/blog/huge-fan-of-your-work-part-1/ | https://www.csoonline.com/article/3445230/china-supported-c919-airliner-development-through-cyberespionage.html	CHN
353	U.S. retaliation against Iran	2019-10-16	The United States carried out a cyberattack against Iran designed to limit Tehranâ€™s ability to spread propaganda in retaliation for the September 14attacks on Saudi oil facilities.	Government of the United States	\N	https://www.reuters.com/article/us-usa-iran-military-cyber-exclusive/exclusive-u-s-carried-out-secret-cyber-strike-on-iran-in-wake-of-saudi-oil-attack-officials-say-idUSKBN1WV0EK	USA
354	Targeting of European ministries	2019-10-17	Believed to have gone dark, Russian threat actor the Dukes targeted the ministries of foreign affairs of three European countries and a European Union (EU) country embassy in the United States with malware.	the Dukes	\N	https://www.welivesecurity.com/wp-content/uploads/2019/10/ESET_Operation_Ghost_Dukes.pdf | https://www.thedailybeast.com/the-dukes-russian-intels-cyber-unit-that-went-dark-after-dnc-hack-is-still-spying?ref=scroll	RUS
355	Targeting of Avast	2019-10-21	China-aligned hackers breached Czech-based Avastâ€™s network, aiming to compromise the CCleaner tool, which had previously been compromised in 2017.	Government of China	\N	https://www.reuters.com/article/us-avast-cyber/avast-target-of-cyber-security-attack-company-and-czech-counterintelligence-say-idUSKBN1X01KS | https://www.zdnet.com/article/avast-says-hackers-breached-internal-network-through-compromised-vpn-profile/	CHN
356	Hijacking of Iranian hacking infrastructure	2019-10-21	The Russian threat actor Turla took over an Iranian espionage operation belonging to Iranian-linked APT 34 (aka Oilrig) and used it to attack a number of targets while masquerading as Iran.	Turla	\N	https://www.ft.com/content/b947b46a-f342-11e9-a79c-bc9acae3b654 | https://www.reuters.com/article/us-russia-cyber/hacking-the-hackers-russian-group-hijacked-iranian-spying-operation-officials-say-idUSKBN1X00AK | https://www.bbc.com/news/technology-50103378	RUS
357	Large-scale attacks against Georgia	2019-10-28	Russian group Sandworm carried out large-scale cyberattacks against targets in Georgia.	Sandworm	\N	https://www.nytimes.com/2020/02/20/world/europe/georgia-cyberattack-russia.html | https://www.gov.uk/government/news/uk-condemns-russias-gru-over-georgia-cyber-attacks | https://www.gov.pl/web/diplomacy/statement-of-the-polish-mfa-on-cyberattacks-against-georgia	RUS
358	Targeting of Uzbek dissidents	2019-10-31	Unit 02616 of Uzbekistanâ€™s National Security Service used FinFisher, a German spyware, to attack dissidents.	Government of Uzbkeistan	\N	https://arstechnica.com/information-technology/2019/10/kaspersky-finds-uzbekistan-hacking-opbecause-they-used-kaspersky-av/ | https://www.reuters.com/article/us-uzbekistan-cyber/uzbek-spies-attacked-dissidents-with-off-the-shelf-hacking-tools-idUSKBN1WI0YL	\N
359	DarkUniverse	2019-11-05	DarkUniverse was a threat group affiliated with Russia that was active for at least eight years, from 2009 until 2017.	\N	\N	https://securelist.com/darkuniverse-the-mysterious-apt-framework-27/94897/	RUS
360	Targeting of Indian space agency	2019-11-07	North Korean hackers attacked the Indian Space Research Organization as part of a broader assault on Indiaâ€™s government agencies.	The Lazarus Group	\N	https://www.ft.com/content/ac6a8782-ffad-11e9-b7bc-f3fa4e77dd47 | https://economictimes.indiatimes.com/tech/internet/isro-warned-of-a-possible-cyberattack-when-dtrack-came-calling/articleshow/71964232.cms | https://www.brecorder.com/2019/11/07/542425/india-plays-down-isro-breach-by-suspected-north-korean-hackers/	PRK
361	Compromise of Indian nuclear power plant	2019-11-12	Devices on a noncritical administrative network in a nuclear power plant in Tamil Nadu, India, were compromised by DTrack, a remote access Trojan (RAT) associated with the Lazarus Group.	Lazarus Group	\N	https://dragos.com/blog/industry-news/assessment-of-reported-malware-infection-at-nuclear-facility/ | https://usa.kaspersky.com/about/press-releases/2019_dtrack-previously-unknown-spy-tool-hits-financial-institutions-and-research-centers | https://www.washingtonpost.com/politics/2019/11/04/an-indian-nuclear-power-plant-suffered-cyberattack-heres-what-you-need-know/	PRK
362	Targeting of U.S. manufacturing group	2019-11-13	Chinese government hackers attacked the National Association of Manufacturers to steal information that might be useful in U.S.-China trade negotiations.	Government of China	\N	https://www.reuters.com/article/us-usa-trade-china-cyber-exclusive/exclusive-u-s-manufacturing-group-hacked-by-china-as-trade-talks-intensified-sources-idUSKBN1XN1AY?il=0	CHN
363	Targeting of U.S. government and private entities and other victims	2019-11-13	The Iran-aligned espionage group APT 33 used botnets to launch a campaign against a small number of victims in the public and private sectors in the United States, Asia, and the Middle East.	APT 33	\N	https://blog.trendmicro.com/trendlabs-security-intelligence/more-than-a-dozen-obfuscated-apt33-botnets-used-for-extreme-narrow-targeting/	IRN
364	Targeting of South Korean macOS users	2019-11-20	The North Korean threat actor Lazarus Group targeted South Korean macOS users with a new malware variant.	Lazarus Group	\N	https://blog.trendmicro.com/trendlabs-security-intelligence/mac-backdoor-linked-to-lazarus-targets-korean-users/	PRK
365	Targeting of industrial control systems	2019-11-23	Iran-aligned threat actor APT 33 targeted industrial control system manufacturers, suppliers, and maintainers.	APT 33	\N	https://arstechnica.com/information-technology/2019/11/a-notorious-iranian-hacking-crew-is-targeting-industrial-control-systems/ | https://www.cyberscoop.com/apt33-microsoft-iran-ics/	IRN
366	Compromise of Kazakh individuals	2019-11-23	The Russian-speaking threat actor Golden Falcon used a combination of purchased and developed tools to compromise numerous individuals in Kazakhstan and a few in China.	Golden Falcon	\N	https://www.zdnet.com/article/extensive-hacking-operation-discovered-in-kazakhstan/ | http://blogs.360.cn/post/APT-C-34_Golden_Falcon.html	\N
367	Golden Falcon	2019-11-23	Threat actor that has targeted Kazakh government officials and private individuals, along with some Chinese individuals.	Also known as DustSquad, Russian-speaking but may be Kazakh.	\N	https://www.zdnet.com/article/extensive-hacking-operation-discovered-in-kazakhstan/ | http://blogs.360.cn/post/APT-C-34_Golden_Falcon.html	\N
368	Targeting of Ukrainian government entities	2019-11-25	Gamaredon, a Russian-speaking APT, targeted Ukrainian government entities from September to November 2019.	Gamaredon	\N	https://www.anomali.com/files/white-papers/Anomali_Threat_Research-Gamaredon_TTPs_Target_Ukraine-WP.pdf | https://threatpost.com/gamaredon-apt-toolset-ukraine/152568/	RUS
369	Attack of  Japanese companies with links to China	2019-11-29	China-linked espionage group Bronze Butler targeted companies with head offices in Japan and subsidiaries in China to try to steal highly classified information.	Bronze Butler	\N	https://blog.trendmicro.com/trendlabs-security-intelligence/operation-endtrade-finding-multi-stage-backdoors-that-tick/	CHN
370	Attack on forum of Hong Kong protesters	2019-12-04	Chinaâ€™s government used its â€œGreat Cannonâ€ distributed denial of service (DDOS) system for the first time in two years to attack a forum where Hong Kong residents organized protests.	Chinese government	\N	https://www.zdnet.com/article/china-resurrects-great-cannon-for-ddos-attacks-on-hong-kong-forum/ | https://cybersecurity.att.com/blogs/labs-research/the-great-cannon-has-been-deployed-again	CHN
371	Targeting of Middle Eastern oil companies	2019-12-04	Using a new wiper malware called ZeroCleare, Iranian-linked threat actor APT 34 (aka Oilrig) targeted oil companies in the Middle East.	APT 34	\N	https://www.ibm.com/downloads/cas/OAJ4VZNJ	IRN
372	Targeting of BMW and Hyundai	2019-12-06	Ocean Lotus (aka APT 32), a threat actor aligned with the Vietnamese government, attacked BMW and Hyundai in an attempt to steal automotive trade secrets.	Ocean Lotus	\N	https://www.zdnet.com/article/bmw-and-hyundai-hacked-by-vietnamese-hackers-report-claims/ | https://www.scmagazine.com/home/security-news/apts-cyberespionage/reputed-vietnamese-apt-group-hacks-bmw-hyundai-report/	VNM
373	Targeting of the Cambodian government	2019-12-07	The China-linked threat actor group Rancor targeted unnamed Cambodian government entities.	Rancor	\N	https://www.cyberscoop.com/rancor-group-cambodia-palo-alto-networks/ | https://unit42.paloaltonetworks.com/rancor-cyber-espionage-group-uses-new-custom-malware-to-attack-southeast-asia/	CHN
374	Targeting of telecom companies across Africa, Europe, and Southeast Asia	2019-12-12	Gallium, an allegedly China-aligned threat actor, attacked telecom companies across the globe for several months.	Gallium	\N	https://www.microsoft.com/security/blog/2019/12/12/gallium-targeting-global-telecom/	CHN
375	Gallium	2019-12-12	Gallium is a possibly China-linked threat actor that has carried out attacks against telecom companies across the globe.	\N	\N	https://www.bleepingcomputer.com/news/security/microsoft-warns-of-gallium-threat-group-attacking-global-telcos/ | https://www.microsoft.com/security/blog/2019/12/12/gallium-targeting-global-telecom/	CHN
376	Bypassing of two-factor authentication	2019-12-19	A China-aligned attacker bypassed virtual private network (VPN) accounts protected by two-factor authentication to attack governments and managed service providers in a multitude of industries.	APT 20	\N	https://resources.fox-it.com/rs/170-CAK-271/images/201912_Report_Operation_Wocao.pdf | https://www.zdnet.com/article/chinese-hacker-group-caught-bypassing-2fa/	CHN
377	Surveillance of individuals in the United Arab Emirates (UAE) and globally	2019-12-22	ToTok, a popular Emirati messaging app, was revealed to be a mass surveillance tool used by the Emirati government.	Government of the UAE	\N	https://www.nytimes.com/2019/12/22/us/politics/totok-app-uae.html | https://www.theverge.com/2020/1/6/21051977/to-tok-app-google-play-store-uae-spying-privacy	ARE
378	Targeting of nongovernmental organizations and political and law enforcement agencies in East and South Asia	2019-12-29	The China-affiliated threat actor Bronze President attacked nongovernmental organizations, political agencies, and law enforcement in Mongolia and India, among other countries.	Bronze President	\N	https://www.secureworks.com/research/bronze-president-targets-ngos	CHN
379	Compromise of Bapco	2020-01-08	The Iranian state-backed hackers installed malware on the network of Bapco, Bahrainâ€™s national oil producer. The malware, called Dustman, used a wiper functionality, but experts suspect this could have been meant to erase itself after being discovered.	APT 34	\N	https://www.zdnet.com/article/new-iranian-data-wiper-malware-hits-bapco-bahrains-national-oil-company/ | https://www.cyberscoop.com/saudi-arabia-iran-cyberattack-soleimani/	IRN
381	Targeting of U.S. grid	2020-01-09	The Iranian hackers APT 33 targeted the U.S. electric grid with password-spraying attacks, likely in an attempt to gain access. They targeted only the IT side of networks so far and have not proven their ability to access physical systems.	APT 33	\N	https://www.wired.com/story/iran-apt33-us-electric-grid/ | https://dragos.com/resource/north-american-electric-cyber-threat-perspective/	IRN
382	Targeting of Burisma	2020-01-13	The alleged Russian actors hacked Burisma, a Ukrainian gas company whose board Joe Bidenâ€™s son sat on. President Trump had previously pressed Ukraine to open an investigation into Biden and Burisma, which led to his impeachment.	APT 28	\N	https://www.bbc.com/news/world-us-canada-51103556 | https://www.nytimes.com/2020/01/13/us/politics/russian-hackers-burisma-ukraine.html	RUS
383	Stolen data on nearly two thousand Mitsubishi employees	2020-01-20	The China-linked Bronze Butler threat actor is suspected to have used a zero-day in Trend Micro antivirus to attack Mitsubishi Electric and steal data on thousands of employees.Â In May 2020, it was disclosed that the breach resulted in the theft of specifications for a hypersonic missile that Japan had been developing to protect disputed territory in the East China Sea.	Bronze Butler	\N	https://www.zdnet.com/article/trend-micro-antivirus-zero-day-used-in-mitsubishi-electric-hack/ | https://www.bleepingcomputer.com/news/security/mitsubishi-electric-warns-of-data-leak-after-security-breach/ | https://www.cyberscoop.com/mitsubishi-japan-missile-data-breach/	CHN
384	Spyware sent to Jeff Bezos on WhatsApp	2020-01-21	An account belonging to Prince Mohammed bin Salman sent Jeff Bezos spyware masquerading as a video over WhatsApp, which allowed Saudi Arabia to surveil Bezosâ€™ phone from May 2018 until February 2019. The attack could have been related to Bezosâ€™ ownership of the Washington Post, whose columnist Jamal Khashoggi was allegedly killed on bin Salmanâ€™s orders.	Government of Saudi Arabia	\N	https://www.nytimes.com/2020/01/22/world/middleeast/bezos-phone-hacked.html | https://www.npr.org/2020/01/24/799358557/behind-the-suspected-saudi-arabian-hacking-of-jeff-bezos-phone | https://www.ohchr.org/EN/NewsEvents/Pages/DisplayNews.aspx?NewsID=25488&LangID=E	\N
385	Spear-phishing campaign against unnamed U.S. government agency	2020-01-23	The suspected North Korean threat actor Konni Group attempted to trick employees of an unnamed U.S. government agency to install malware on their computers via a spear-phishing campaign.	Konni Group	\N	https://unit42.paloaltonetworks.com/the-fractured-statue-campaign-u-s-government-targeted-in-spear-phishing-attacks/#Attribution	PRK
386	Konni Group	2020-01-23	AttemptedÂ to trick employees of unnamed U.S. government agency to install malware on their computers via a spearphishing campaign.	\N	\N	https://blog.talosintelligence.com/2017/05/konni-malware-under-radar-for-years.html | https://unit42.paloaltonetworks.com/the-fractured-statue-campaign-u-s-government-targeted-in-spear-phishing-attacks/#Attribution	PRK
387	Wide-ranging attacks on government organizations and companies across the Middle East and Europe	2020-01-27	The Turkish hackers attacked at least thirty organizations across the Middle East and Europe, including Cypriot and Greek government email services and the Iraqi governmentâ€™s national security advisor. Their methods include intercepting internet traffic to victim websites.	Government of Turkey	\N	https://www.reuters.com/article/us-cyber-attack-hijack-exclusive/exclusive-hackers-acting-in-turkeys-interests-believed-to-be-behind-recent-cyberattacks-sources-idUSKBN1ZQ10X	TUR
388	Targeting of  New York Times journalist Ben Hubbard	2020-01-28	The Saudi hackers KINGDOM launched a phishing attack to attempt to trick Â journalist Ben Hubbard into installing NSO Groupâ€™s Pegasus malware onto his phone. Hubbard does not recall clicking on the infected link sent to him via text message and it is unknown if his phone was infected.	KINGDOM	\N	https://citizenlab.ca/2020/01/stopping-the-press-new-york-times-journalist-targeted-by-saudi-linked-pegasus-spyware-operator/	SAU
389	Impersonation of journalists to compromise public figures	2020-01-30	The Iranian state-backed threat actor Charming Kitten impersonated prominent journalists and sent targets fake interview requests in order to steal their credentials and send them malware.	Charming Kitten	\N	https://blog.certfa.com/posts/fake-interview-the-new-activity-of-charming-kitten/ | https://www.reuters.com/article/us-iran-hackers-exclusive/exclusive-iran-linked-hackers-pose-as-journalists-in-email-scam-idUSKBN1ZZ1MS	IRN
390	Targeting of U.S. government employees	2020-01-30	The Iranian state-backed hackers sent out sophisticated spear-phishing lures imitating Westat, a research services company, in hopes of compromising U.S. government employees and networks. They could have also intended to compromise actual Westat employees.	APT 34	\N	https://intezer.com/blog/apt/new-iranian-campaign-tailored-to-us-companies-uses-updated-toolset/ | https://www.zdnet.com/article/iranian-hackers-target-us-government-workers-in-new-campaign/	IRN
391	Infection of computer systems belonging to universities in Hong Kong	2020-01-31	The Winnti Umbrella, a Chinese government-backed threat actor, installed malware on computer systems at two universities in Hong Kong during protests. Three other universities in Hong Kong could have been simultaneously targeted.	Winnti Umbrella	\N	https://www.welivesecurity.com/2020/01/31/winnti-group-targeting-universities-hong-kong/ | https://www.bleepingcomputer.com/news/security/winnti-group-infected-hong-kong-universities-with-malware/	CHN
392	Intensified attacks against Ukrainian national security targets	2020-02-05	The Russia-aligned threat actor Gamaredon intensified its efforts to compromise Ukrainian defense and intelligence targets. The attacks include both cyberespionage and attempted sabotage of physical assets.	Gamaredon	\N	https://threatpost.com/gamaredon-apt-toolset-ukraine/152568/ | https://labs.sentinelone.com/pro-russian-cyberspy-gamaredon-intensifies-ukrainian-security-targeting/	RUS
393	Disclosure by Japanese firms of breaches between 2015 and 2018	2020-02-06	The Japanese defense contractors Pasco and Kobe Steel disclosed security breaches that happened between 2015 and 2016 and in May 2018. Kobe steel supplies submarine parts to the Japan Self-Defense Forces and Pasco provides satellite data. Nikkei suspects that Bronze Butler could have been involved.	Unknown, suspected Bronze Butler.	\N	https://www.bleepingcomputer.com/news/security/japanese-defense-contractors-kobe-steel-pasco-disclose-breaches/ | https://this.kiji.is/595817375508235361	CHN
394	Targeting of Malaysian government officials	2020-02-07	APT 40, a threat actor believed to be associated with the Chinese government, allegedly targeted Malaysian government officials with highly targeted spear-phishing attacks in order to install malware and steal confidential documents from government networks.	APT 40	Confirmation   https://www.zdnet.com/article/malaysia-warns-of-chinese-hacking-campaign-targeting-government-projects/	https://www.mycert.org.my/portal/advisory?id=MA-770.022020 | https://www.zdnet.com/article/malaysia-warns-of-chinese-hacking-campaign-targeting-government-projects/	CHN
395	Attack on Austrian foreign ministry	2020-02-13	The suspected Russian hackers conducted a weeks-long attack on Austriaâ€™s foreign ministry.	Turla	Confirmation   https://www.theregister.co.uk/2020/02/14/austria_foreign_ministry_hack_turla_group_allegs/	https://www.theregister.co.uk/2020/02/14/austria_foreign_ministry_hack_turla_group_allegs/ | https://www.bmeia.gv.at/en/the-ministry/press/announcements/2020/02/cyber-attack-on-the-foreign-ministry-is-over/	RUS
396	Catfishing of Israeli soldiers	2020-02-16	The Hamas-associated threat actor APT-C-23 targeted Israeli soldiers by pretending to be women looking for romantic partners. Duped soldiers were then enticed to download apps that contained spyware onto their phones.	APT-C-23	Hack Back   https://www.bleepingcomputer.com/news/security/hacker-group-catfishes-israeli-soldiers-into-installing-mobile-rat/	https://www.bleepingcomputer.com/news/security/hacker-group-catfishes-israeli-soldiers-into-installing-mobile-rat/ | https://research.checkpoint.com/2020/hamas-android-malware-on-idf-soldiers-this-is-how-it-happened/	\N
397	Targeting of companies in the United States, Israel, Saudi Arabia, and elsewhere	2020-02-16	The Iranian threat actors targeted dozens of companies in the United States, Israel, Saudi Arabia, and elsewhere. They exploited VPNs for initial access and breached additional companies via supply chain attacks.	APT 34, possibly APT 33/APT 39.	\N	https://www.clearskysec.com/wp-content/uploads/2020/02/ClearSky-Fox-Kitten-Campaign.pdf	IRN
398	Fox Kitten	2020-02-16	Responsible for targeting unpatched network equipment belonging to U.S. government agencies and private companies.	Also known as Parasite	\N	https://www.clearskysec.com/fox-kitten/ | https://www.zdnet.com/article/fbi-says-an-iranian-hacking-group-is-attacking-f5-networking-devices/	IRN
399	Tonto Team	2020-03-05	Chinese government-aligned APT that used Bisonal malware for over ten years in various campaigns against entities in Japan, Russia, and South Korea.	\N	\N	https://blog.talosintelligence.com/2020/03/bisonal-10-years-of-play.html | https://malpedia.caad.fkie.fraunhofer.de/actor/tonto_team | https://www.fireeye.com/content/dam/fireeye-www/summit/cds-2019/presentations/cds19-executive-s08-achievement-unlocked.pdf	CHN
400	Targeting of Japan, Russia, and South Korean entities	2020-03-05	The Chinese governmentâ€“aligned APT Tonto Team used Bisonal malware for over ten years in various campaigns against entities in Japan, Russia, and South Korea.	Tonto Team	\N	https://blog.talosintelligence.com/2020/03/bisonal-10-years-of-play.html | https://malpedia.caad.fkie.fraunhofer.de/actor/tonto_team | https://www.fireeye.com/content/dam/fireeye-www/summit/cds-2019/presentations/cds19-executive-s08-achievement-unlocked.pdf	CHN
401	Targeting of the Mongolian government using coronavirus-related lures	2020-03-12	The suspected Chinese threat actor Vicious Panda conducted a coronavirus-related phishing campaign against targets in the Mongolian government.	Vicious Panda	\N	https://research.checkpoint.com/2020/vicious-panda-the-covid-campaign/ | https://www.zdnet.com/article/state-sponsored-hackers-are-now-using-coronavirus-lures-to-infect-their-targets/	CHN
402	Watering-hole attacks targeting Armenian government websites	2020-03-12	The Russian threat actor Turla compromised four Armenian websites, two belonging to the government and two closely related, to use in a strategic web compromise/watering-hole attack.	Turla	\N	https://www.welivesecurity.com/2020/03/12/tracking-turla-new-backdoor-armenian-watering-holes/	RUS
403	Vicious Panda	2020-03-12	Conducted coronavirus-related phishing campaign against targets in the Mongolian government.	\N	\N	https://research.checkpoint.com/2020/vicious-panda-the-covid-campaign/	CHN
404	Targeting of Ukraine with coronavirus phishing emails	2020-03-13	The Russian hackers Hades (aka APT 28) targeted Ukraine with coronavirus-themed phishing emails. At the same time, viral disinformation about the virus spread in Ukraine, causing riots.	APT 28	\N	https://www.zdnet.com/article/state-sponsored-hackers-are-now-using-coronavirus-lures-to-infect-their-targets/ | https://twitter.com/RedDrip7/status/1230683740508000256	RUS
405	APT 36	2020-03-16	Pakistani government-aligned threat actor that has used fake coronavirus health information to phish targets.	Also known as Mythic Leopard, Transparent Tribe, TMP.Lapis, ProjectM, C-Major, and SideCopy.	\N	https://malpedia.caad.fkie.fraunhofer.de/actor/operation_c-major | https://blog.malwarebytes.com/threat-analysis/2020/03/apt36-jumps-on-the-coronavirus-bandwagon-delivers-crimson-rat/	PAK
406	Phishing with fake coronavirus health advisory	2020-03-16	The Pakistani governmentâ€“aligned threat actor APT 36 used a fake coronavirus health advisory to phish its targets and deliver a RAT.	APT 36	\N	https://twitter.com/RedDrip7/status/1237983760802394112 | https://blog.malwarebytes.com/threat-analysis/2020/03/apt36-jumps-on-the-coronavirus-bandwagon-delivers-crimson-rat/	PAK
407	Global phishing campaign against industrial, government, and civil society targets	2020-03-20	The Russian threat actor APT 28 used phishing campaigns to steal credentials from organizations across the world, in government, private sector, and civil society. They also searched the internet for vulnerable webmail servers.	APT 28	\N	https://www.zdnet.com/article/apt28-has-been-scanning-and-exploiting-vulnerable-email-servers-for-more-than-a-year/ | https://documents.trendmicro.com/assets/white_papers/wp-pawn-storm-in-2019.pdf	RUS
408	Targeting of the World Health Organization	2020-03-23	DarkHotel, an advanced actor possibly associated with the South Korean government, attempted to phish World Health Organization employees.	DarkHotel	\N	https://www.reuters.com/article/us-health-coronavirus-who-hack-exclusive/exclusive-elite-hackers-target-who-as-coronavirus-cyberattacks-spike-idUSKBN21A3BN	\N
409	Targeting of Hong Kong citizens with mobile malware	2020-03-24	The Chinese threat actor Lotus Blossom used watering holes on fake news sites to deploy iOS exploits against Hong Kong citizens.	Lotus Blossom	\N	https://securelist.com/ios-exploit-chain-deploys-lightspy-malware/96407/ | https://blog.trendmicro.com/trendlabs-security-intelligence/operation-poisoned-news-hong-kong-users-targeted-with-mobile-malware-via-local-news-links/	CHN
410	Targeting of over seventy-five organizations	2020-03-25	The Chinese threat actor APT 41 attempted to exploit three vulnerabilities at over seventy-five organizations across sectors and countries. This was one of the most widespread attacks by a Chinese threat actor in years.	APT 41	\N	https://www.fireeye.com/blog/threat-research/2020/03/apt41-initiates-global-intrusion-campaign-using-multiple-exploits.html | https://www.cyberscoop.com/apt-41-citrix-cisco-zoho-china-cyber-espionage-fireeye/	CHN
411	Targeting of North Koreans and North Koreaâ€“focused professionals	2020-03-26	DarkHotel, a South Koreaâ€“linked threat actor, used five zero-days in a single campaign targeting North Koreans, demonstrating an unusual level of sophistication.	DarkHotel	\N	https://www.wired.com/story/north-korea-hacking-zero-days-google/ | https://blog.google/technology/safety-security/threat-analysis-group/identifying-vulnerabilities-and-protecting-you-phishing/	KOR
412	Tracking of Saudi Arabian citizens in the United States	2020-03-29	The Saudi Arabian government used flaws in the global Signaling System 7 (SS7) to track Saudis in the United States by sending requests through Saudi phone companies.	Government of Saudi Arabia	\N	https://www.theguardian.com/world/2020/mar/29/revealed-saudis-suspected-of-phone-spying-campaign-in-us | https://techcrunch.com/2020/03/29/saudi-spies-ss7-phone-tracking/	SAU
413	Targeting of Tibetans via watering-hole attacks	2020-03-31	The Chinese hackers Storm Cloud performed highly targeted watering-hole attacks on visitors to a few Tibetan websites and tried to make them install fake versions of Adobe Flash.	Storm Cloud	\N	https://www.volexity.com/blog/2020/03/31/storm-cloud-unleashed-tibetan-community-focus-of-highly-targeted-fake-flash-campaign/ | https://securelist.com/holy-water-ongoing-targeted-water-holing-attack-in-asia/96311/	CHN
414	Storm Cloud	2020-03-31	Performed highly targeted watering-hole attacks on visitors to Tibetan websites.	NOTE: Some Moonlight Maze tooling has also been referred to as â€œStorm Cloud.â€ There is no known connection.	\N	https://www.volexity.com/blog/2020/03/31/storm-cloud-unleashed-tibetan-community-focus-of-highly-targeted-fake-flash-campaign/ | https://securelist.com/holy-water-ongoing-targeted-water-holing-attack-in-asia/96311/	CHN
415	Targeting of World Health Organization (WHO) Staff Emails	2020-04-02	Hackers sent phishing emails masquerading as Google web services to WHO employees, attempting to gain access to internal information.	Iranian government	\N	https://www.reuters.com/article/us-health-coronavirus-cyber-iran-exclusi/exclusive-hackers-linked-to-iran-target-who-staff-emails-during-coronavirus-sources-idUSKBN21K1RC	IRN
416	Operations against actors targeting Australians during COVID-19 pandemic	2020-04-06	The Australian government launched cyberattacks disabling infrastructure used by foreign-based cybercriminals targeting Australians during the coronavirus pandemic.	Australian Signals Directorate	\N	https://www.cisomag.com/how-the-australian-government-is-fighting-the-war-against-covid-19-scammers/ | https://www.minister.defence.gov.au/minister/lreynolds/media-releases/offensive-against-covid-19-cyber-criminals | https://www.zdnet.com/article/australia-on-the-cyber-offence-to-bring-down-covid-19-scammers/	AUS
417	Australian Signals Directorate	2020-04-06	Responsible for attacking infrastructure that cyber criminals abroad were using to target Australians during the COVID-19 pandemic.	\N	\N	https://www.minister.defence.gov.au/minister/lreynolds/media-releases/offensive-against-covid-19-cyber-criminals | https://www.zdnet.com/article/australia-on-the-cyber-offence-to-bring-down-covid-19-scammers/	AUS
418	Targeting of Arabic speakers with COVID-19â€“related apps	2020-04-15	The Syrian Electronic Army distributed numerous COVID-19â€“themed Android mobile apps to Arabic-speaking users.	Syrian Electronic Army	\N	https://www.cyberscoop.com/coronavirus-syria-surveillance-apps-lookout/ | https://blog.lookout.com/nation-state-mobile-malware-targets-syrians-with-covid-19-lures	\N
419	Targeting of Wuhan government and Chinaâ€™s Ministry of Emergency Management	2020-04-22	Vietnamese hackers sent spear-phishing messages to the Wuhan government and Chinaâ€™s Ministry of Emergency Management.	Ocean Lotus	\N	https://www.fireeye.com/blog/threat-research/2020/04/apt32-targeting-chinese-government-in-covid-19-related-espionage.html | https://www.cyberscoop.com/vietnam-coronavirus-china-apt32-fireeye/	VNM
420	Targeting of Polandâ€™s War Studies University	2020-04-23	Hackers breached Polandâ€™s War Studies Universityâ€™s website and posted a fake letter from the universityâ€™s commander, urging Polish soldiers â€œto fight against the American occupation.â€	Russia	Denouncement   https://www.gov.pl/web/sluzby-specjalne/atak-dezinformacyjny-na-polske	https://www.cyberscoop.com/poland-cyberattack-russia-us-military/ | https://www.gov.pl/web/sluzby-specjalne/atak-dezinformacyjny-na-polske	RUS
421	Distribution of malware through Google Play store	2020-04-28	The Vietnam-linked threat group uploaded malware-infected apps to the Google Play store to trick users into downloading them onto their phones.	Ocean Lotus	\N	https://www.cyberscoop.com/vietnamese-hackers-google-play-kaspersky-apt32/ | https://securelist.com/apt-phantomlance/96772/	VNM
422	Pirate Panda	2020-04-30	Pirate Panda is believed to be responsible for phishing attacks targeting Vietnamese government officials located near the disputed Paracel Islands in the South China Sea.	\N	\N	https://www.cyberscoop.com/south-china-sea-maritime-hacking-vietnam/ | https://www.anomali.com/blog/anomali-suspects-that-china-backed-apt-pirate-panda-may-be-seeking-access-to-vietnam-government-data-center	CHN
423	Phishing of Vietnamese government officials	2020-04-30	The Chinese-linked threat actor Pirate Panda sent phishing emails to Vietnamese government officials located in Da Nang, Vietnam.	Pirate Panda	\N	https://www.anomali.com/blog/anomali-suspects-that-china-backed-apt-pirate-panda-may-be-seeking-access-to-vietnam-government-data-center | https://www.cyberscoop.com/south-china-sea-maritime-hacking-vietnam/	CHN
424	Targeting of CPC Corporation	2020-05-05	China-linked Winnti Umbrella launched a ransomware attack against Taiwanâ€™s state oil company, CPC Corporation, causing its website to go offline for one day.	Winnti Umbrella	Confirmation   https://www.cyberscoop.com/cpc-ransomware-winnti-taiwan-china/	https://www.cyberscoop.com/cpc-corp-ransomware-attack-taiwan-trend-micro/ | https://www.cyberscoop.com/cpc-ransomware-winnti-taiwan-china/	CHN
425	Attack on Israeli water utilities	2020-05-07	Iranian hackers sought to cripple computers that control water flow and wastewater treatment for two rural districts in Israel. Israeli officials reported that the attack was quickly detected and defeated, preventing harm to water supplies.	Iranian government	Hack Back   https://www.timesofisrael.com/cyberattack-on-port-suggests-israeli-tit-for-tat-strategy-shows-iran-vulnerable/	https://www.washingtonpost.com/national-security/intelligence-officials-say-attempted-cyberattack-on-israeli-water-utilities-linked-to-iran/2020/05/08/f9ab0d78-9157-11ea-9e23-6914ee410a5f_story.html | https://www.jpost.com/israel-news/security-cabinet-israel-didnt-expect-iranian-cyberattack-on-water-system-627497 | https://www.jpost.com/israel-news/iran-responsible-for-cyberattack-on-israeli-water-facilities-report-627236	IRN
426	Targeting of government bodies in Australia and Southeast Asia	2020-05-07	Using a new exploit named Aria-body, APT 30 attempted to compromise networks belonging to governments and state-owned companies in Australia and Southeast Asia.	APT 30	\N	https://research.checkpoint.com/2020/naikon-apt-cyber-espionage-reloaded/ | https://www.nytimes.com/2020/05/07/world/asia/china-hacking-military-aria.html	CHN
427	Targeting of global financial institutions	2020-05-12	Hidden Cobra used a variety of malware tools to hack into and steal money from banks, cryptocurrency exchanges, and ATMs.	Hidden Cobra	Denouncement   https://us-cert.cisa.gov/ncas/analysis-reports/ar20-133a	https://www.cyberscoop.com/north-korea-hacking-hidden-cobra-dhs-fbi/ | https://us-cert.cisa.gov/northkorea	PRK
428	Targeting of COVID-19 research organizations	2020-05-13	Cyber actors affiliated with the Chinese government attempted to identify and illicitly obtain intellectual property and public health data related to vaccines, treatments, and testing from networks and personnel associated with COVID-19â€“related research.	Chinese government	\N	https://www.cisa.gov/sites/default/files/publications/Joint_FBI-CISA_PSA_PRC_Targeting_of_COVID-19_Research_Organizations_S508C.pdf.pdf | https://www.bbc.com/news/world-us-canada-52656656	CHN
429	Targeting of companies in Central Asia	2020-05-14	A group using tools similar to Chinese governmentâ€“affiliated group Vicious Panda targeted high-profile companies in Central Asia and planting backdoors to gain access to corporate networks. The group is also believed to be behind cyberattacks in Belarus, Mongolia, and Russia.	Vicious Panda	\N	https://decoded.avast.io/luigicamastra/apt-group-planted-backdoors-targeting-high-profile-networks-in-central-asia/	CHN
430	Disruption of operations at Shahid Rajaee Port	2020-05-19	Israel retaliated against Iran for targeting of Israeli water treatment and sewage facilities by launching a cyberattack against Iranâ€™s Shahid Rajaee Port, disrupting its operations.	Israel	Confirmation   https://www.jpost.com/breaking-news/cyber-attack-targets-iranian-port-near-strait-of-hormuz-627616	https://www.timesofisrael.com/cyberattack-on-port-suggests-israeli-tit-for-tat-strategy-shows-iran-vulnerable/ | https://www.aljazeera.com/news/2020/05/israel-cyberattack-caused-total-disarray-iran-port-report-200519163117789.html | https://www.washingtonpost.com/national-security/officials-israel-linked-to-a-disruptive-cyberattack-on-iranian-port-facility/2020/05/18/9d1da866-9942-11ea-89fd-28fb313d1886_story.html	ISR
431	Targeting of South Asia telecommunication providers	2020-05-19	The Greenbug group used off-the-shelf tools and living-off-the-land techniques to gain access to South Asian telecommunication providersâ€™ database servers.	Greenbug	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/greenbug-espionage-telco-south-asia | https://www.cyberscoop.com/greenbug-symantec-iran-hacking-pakistan/	IRN
432	Targeting of Asian videogame companies	2020-05-21	Hackers leveraged a backdoor to compromise Taiwanese and South Korean video game companiesâ€™ systems.	Winnti Umbrella	\N	https://www.infosecurity-magazine.com/news/winnti-video-game-developers/ | https://www.welivesecurity.com/2020/05/21/no-game-over-winnti-group/	CHN
433	Targeting of air transportation and government agencies in Kuwait and Saudi Arabia	2020-05-25	Dating back to 2018, hackers conducted espionage campaigns against air transportation and government agencies in Kuwait and Saudi Arabia.	ChaferÂ	\N	https://www.bitdefender.com/files/News/CaseStudies/study/332/Bitdefender-Whitepaper-Chafer-creat4491-en-EN-interactive.pdf	IRN
434	Targeting of ministries of foreign affairs and a national parliament in Central Asia and Eastern Europe	2020-05-26	Hackers used a remote access trojan (RAT), ComRAT v4, to exfiltrate sensitive documents from Central Asian and Eastern European government computers.	Turla	\N	https://www.welivesecurity.com/2020/05/26/agentbtz-comratv4-ten-year-journey/ | https://www.welivesecurity.com/wp-content/uploads/2020/05/ESET_Turla_ComRAT.pdf	RUS
435	Targeting of German critical infrastructure owners	2020-05-26	Hackers used supply chain vulnerabilities to access German critical infrastructure companiesâ€™ information technology (IT) systems.	Crouching Yeti	Confirmation   https://www.cyberscoop.com/german-intelligence-memo-berserk-bear-critical-infrastructure/	https://www.cyberscoop.com/german-intelligence-memo-berserk-bear-critical-infrastructure/	RUS
436	Targeting of email servers using Exim mail transfer agent	2020-05-28	Hackers from Sandworm exploited a zero-day vulnerability in Exim mail transfer agent software, which runs on email servers around the world, granting them the ability to remotely execute commands on the compromised servers.	Sandworm	Denouncement   https://www.nsa.gov/News-Features/News-Stories/Article-View/Article/2196511/exim-mail-transfer-agent-actively-exploited-by-russian-gru-cyber-actors/	https://www.nsa.gov/News-Features/News-Stories/Article-View/Article/2196511/exim-mail-transfer-agent-actively-exploited-by-russian-gru-cyber-actors/ | https://www.wired.com/story/nsa-sandworm-exim-mail-server-warning/	RUS
437	Targeting of Ukrainian government organizations	2020-06-11	Hackers sent spear-phishing emails to the accounts of officials in various Ukrainian government organizations. The emails contained attachments that downloaded malware when opened.	Gamaredon	\N	https://www.welivesecurity.com/2020/06/11/gamaredon-group-grows-its-game/	RUS
438	Targeting of Central European aerospace and defense companies	2020-06-17	Hackers impersonated recruiters from Collins Aerospace and General Dynamics to lure in employees with enticing job offers, subsequently tricking them into opening malicious files sent via LinkedInâ€™s private messaging app.	Believed to be Lazarus Group	\N	https://www.eset.com/us/about/newsroom/press-releases/operation-interception-starting-with-a-linkedin-message-threat-actors-went-after-both-secret-inf/	PRK
439	Targeting of Australian government agencies and private companies	2020-06-19	Hackers believed by Australian officials to be operating on behalf of China targeted Australian government agencies and companies through a known exploit in Microsoft Sharepoint.	Government of China	Denouncement   https://www.9news.com.au/national/cyber-attack-australia-scott-morrison-government-private-sector-breach-of-security/e621ae47-f810-4fa7-9c11-3caa3b09f4dc	https://www.cyberscoop.com/australia-cyber-attack-china-trade-scott-morrison/ | https://www.cyber.gov.au/acsc/view-all-content/advisories/advisory-2020-008-copy-paste-compromises-tactics-techniques-and-procedures-used-target-multiple-australian-networks | https://www.9news.com.au/national/cyber-attack-australia-scott-morrison-government-private-sector-breach-of-security/e621ae47-f810-4fa7-9c11-3caa3b09f4dc	CHN
440	Targeting of Israeli water management facilities	2020-07-17	Hackers targeted two water pumps in Galilee and Mateh Yehuda. No real-world effects were reported as a result of the hacking operation.Â Israel's government stated that no data had been stolen.	Believed to be the work of the Iranian government.	Confirmation   https://www.ynet.co.il/article/rJrCqmAkw	https://www.ynet.co.il/article/rJrCqmAkw | https://www.zdnet.com/article/two-more-cyber-attacks-hit-israels-water-system	IRN
441	Targeting of Western entities involved in COVID-19 vaccine development	2020-07-21	Hackers conducted a combination of financially motivated and espionage-driven hacking operations against hundreds of companies, organizations, and research firms based in the United States and other countries, stealing terabytes of information.	Guangdong State Security Department (GSSD) of Chinaâ€™s Ministry of State Security (MSS)	Criminal charges   https://www.politico.com/f/?id=00000173-76e6-d36e-abff-7ffe63dc0000	https://www.politico.com/news/2020/07/21/doj-chinese-hackers-coronavirus-research-375855 | https://www.politico.com/f/?id=00000173-76e6-d36e-abff-7ffe63dc0000 | https://www.justice.gov/opa/pr/two-chinese-hackers-working-ministry-state-security-charged-global-computer-intrusion	CHN
442	Targeting of Vatican City computer networks	2020-07-28	Hackers conducted an espionage campaign against Vatican City beginning in May 2020. In one instance, embedded malware was sent using the email of the Vatican Secretary of State. Hackers were likely trying to gain information on the Vaticanâ€™s negotiating position prior to high-level talks between the Catholic Church and Beijing in September 2020 regarding a provisional agreement concerning the appointment of Catholic bishops in China.Â	Mustang Panda	Unknown   https://www.ynet.co.il/article/rJrCqmAkw	https://www.nytimes.com/2020/07/28/us/politics/china-vatican-hack.html | https://www.recordedfuture.com/reddelta-targets-catholic-organizations/ | https://go.recordedfuture.com/hubfs/reports/cta-2020-0728.pdf	CHN
443	Targeting of websites in Latvia, Lithuania, and Poland	2020-07-29	Hackers targeted websites and email accounts in Latvia, Lithuania, and PolandÂ to publish fabricated documents pushing antiâ€“North Atlantic Treaty Organization (NATO) narratives consistent with Kremlin talking points.	Ghostwriter	\N	https://www.fireeye.com/blog/threat-research/2020/07/ghostwriter-influence-campaign.html | https://www.fireeye.com/content/dam/fireeye-www/blog/pdfs/Ghostwriter-Influence-Campaign.pdf	RUS
444	Ghostwriter	2020-07-29	Believed to be responsible for conducting a hacking and information operations campaign in Eastern Europe. Hackers compromised websites and email accounts and used them to publish fabricated documents pushing antiâ€“North Atlantic Treaty Organization (NATO) narratives. They then donned fake personas of local officials to promote the fabricated documents on social media.	\N	\N	https://www.fireeye.com/blog/threat-research/2020/07/ghostwriter-influence-campaign.html | https://www.fireeye.com/content/dam/fireeye-www/blog/pdfs/Ghostwriter-Influence-Campaign.pdf	RUS
445	Targeting of United Kingdom trade ministerâ€™s email account	2020-08-03	Hackers accessed the account of former United Kingdom (UK) Trade Minister Liam Fox, between July 12 and October 21 2019, stealing six tranches of documents detailing British trade negotiations with the United States. Hackers then released the documents as part of a Russian disinformation campaign targeting the 2019 UK general election.	Believed to be the work of the Russian government.Â	\N	https://www.reuters.com/article/us-britain-russia-hack-exclusive/exclusive-papers-leaked-before-uk-election-in-suspected-russian-operation-were-hacked-from-ex-trade-minister-sources-idUSKCN24Z1V4	RUS
446	Targeting of entities focusing on Taiwan	2020-08-08	Hackers targeted various entities involved in Taiwan-related issues with spear-phishing emails containing Taidoor, a remote-access trojan (RAT) designed to maintain a presence on victim networks for use in later network exploitation.	Believed to be the work of the Chinese government.Â	\N	https://us-cert.cisa.gov/ncas/current-activity/2020/08/03/chinese-malicious-cyber-activity | https://www.cyberscoop.com/taidoor-malware-report-china-cisa-dod-fbi/	CHN
447	Targeting of U.S. companies and government agencies	2020-08-10	Iranian hackers attacked high-end networking equipment with recently reported vulnerabilities that had not yet been patched, providing a â€œbeachheadâ€ for peer hacking groups.	Fox Kitten	\N	https://www.cybersafe.news/fbi-warns-about-iranian-hacking-group-attacking-f5-networking-devices/ | https://www.zdnet.com/article/fbi-says-an-iranian-hacking-group-is-attacking-f5-networking-devices/	IRN
448	U.S. Cyber Command	2020-08-11	Responsible for orchestrating and executing various operations to protect the United States and its interests, including steps to disrupt the Internet Research AgencyÂ and the Trickbot botnet.	\N	\N	https://www.wired.com/story/cyber-command-ira-strike-sends-signal/ | https://www.washingtonpost.com/opinions/2020/07/10/trump-confirms-an-interview-us-cyberattack-russia/ | https://www.cybercom.mil/About/History/	\N
449	Targeting of defense companies in Israel and the Middle East	2020-08-14	Responsible for using social engineering and lofty job postings to coax employees into downloading malware that ultimately stole classified data.	Lazarus Group	\N	https://www.clearskysec.com/wp-content/uploads/2020/08/Dream-Job-Campaign.pdf	PRK
450	BlackTech	2020-08-19	Responsible for targeting governments in Asia, particularly in Taiwan but also in Hong Kong and Japan. They used Taidoor malware to steal information from Taiwanese government agencies and official email accounts.	\N	\N	https://www.reuters.com/article/us-taiwan-cyber-china/taiwan-says-china-behind-cyberattacks-on-government-agencies-emails-idUSKCN25F0JK | https://malpedia.caad.fkie.fraunhofer.de/actor/blacktech	CHN
451	Targeting of Taiwanese government agencies and officialsâ€™ email accounts	2020-08-19	Hackers exploited vulnerabilities in at least four Taiwanese tech companies that provided information technology services to the government using the Taidoor malware, allowing them far-reaching access to official systems and accounts since at least 2018.	BlackTech	Confirmation   https://www.reuters.com/article/us-taiwan-cyber-china/taiwan-says-china-behind-cyberattacks-on-government-agencies-emails-idUSKCN25F0JK	https://www.reuters.com/article/us-taiwan-cyber-china/taiwan-says-china-behind-cyberattacks-on-government-agencies-emails-idUSKCN25F0JK | https://www.scmp.com/news/china/diplomacy/article/3098012/mainland-chinese-hackers-attacked-government-agencies-steal	CHN
452	Targeting of automated teller machines worldwide	2020-08-26	Hackers affiliated with the Lazarus Group targeted automated teller machines (ATMs) by manipulating transaction-processing software to initiate fraudulent cash-outs.	Lazarus Group	\N	https://us-cert.cisa.gov/ncas/alerts/aa20-239a | https://www.cyberscoop.com/north-korea-atm-cashout-hacking-fbi-dhs-treasury-dod/ | https://www.darkreading.com/threat-intelligence/new-threat-activity-by-lazarus-group-spells-trouble-for-orgs/d/d-id/1338812	PRK
453	Targeting of UN officials	2020-08-28	North Korean hackers launched a spear-phishing campaign that disguised malware as UN security alerts and interview requests. At least twenty-eight UN officials, eleven of whom represented six members of the UN Security Council, were targeted.	Kimsuky	\N	https://undocs.org/S/2020/840	PRK
454	Pioneer Kitten	2020-08-31	Responsible for gathering sensitive and private information relevant to Iran. In addition to stalking Iranian expats and dissidents, Pioneer Kitten has targeted North American and Israeli technology, government, defense, and healthcare organizations. Pioneer Kitten is unlikely to be an official part of the Iranian government, and is more likely contracted to act on its behalf.	Also known as Parasite, UNC757, and Fox Kitten.	\N	https://www.crowdstrike.com/blog/who-is-pioneer-kitten/	IRN
455	Targeting of opposition politicians and religious leaders in Togo	2020-09-03	Hackers used spyware, developed by Israeli technology firm NSO Group, that exploited a vulnerability in the messaging app WhatsApp to inject spyware onto the phones of opposition politicians and prominent religious leaders in Togo. The hack coincided with pro-reform protests in the country.	Believed to be the work of Togolese security forces.Â	\N	https://www.vice.com/en/article/7kpdpe/nso-spyware-was-used-to-hack-clergy-in-togo | https://citizenlab.ca/2020/08/nothing-sacred-nso-sypware-in-togo/	\N
456	Targeting of former Vice President Joe Bidenâ€™s campaign staff and U.S. international affairs community	2020-09-10	Responsible for targeting non-campaign email accounts belonging to former Vice President Bidenâ€™s election campaign staff. Also responsible for using web bugs to determine whether accounts belonging to academics and important figures in the international affairs community are active.	Zirconium	\N	https://blogs.microsoft.com/on-the-issues/2020/09/10/cyberattacks-us-elections-trump-biden/	CHN
457	Zirconium	2020-09-10	Responsible for targeting email accounts belonging to former Vice President Joe Bidenâ€™s campaign staff and for attempting to discern whether accounts belonging to members of the international affairs community are active.	Also known as APT 31 and Judgement Panda.	\N	https://blogs.microsoft.com/on-the-issues/2020/09/10/cyberattacks-us-elections-trump-biden/ | https://malpedia.caad.fkie.fraunhofer.de/actor/apt31	CHN
458	Targeting of the Donald J. Trump presidential campaign	2020-09-10	Iranian hackers attempted to log into accounts associated with the Trump administration and campaign staff.	Charming Kitten	\N	https://blogs.microsoft.com/on-the-issues/2020/09/10/cyberattacks-us-elections-trump-biden/	IRN
459	Targeting of U.S. political campaigns, advocacy groups, and political consultancies	2020-09-10	Russian hackers attempted to steal log-in credentials primarily belonging to more than two hundred political campaigns, advocacy groups, parties, and consultants.	APT 28	\N	https://blogs.microsoft.com/on-the-issues/2020/09/10/cyberattacks-us-elections-trump-biden/	RUS
460	Targeting of U.S. information technology, government, health-care, finance, and media industries	2020-09-15	Iranian hackers scanned U.S. government and private networks for virtual private network (VPN) and cloud computing vulnerabilities with the aim of exfiltrating data.	Pioneer Kitten	Confirmation   https://us-cert.cisa.gov/ncas/alerts/aa20-259a	https://us-cert.cisa.gov/ncas/alerts/aa20-259a	IRN
461	Targeting of Iranian expats and dissidents	2020-09-18	Iranian hackers stole personal documents and two-factor authentication codes from SMS messages, recorded phonesâ€™ surroundings, and used Telegram phishing accounts to target Iranian expats and dissidents.	Pioneer Kitten	\N	https://research.checkpoint.com/2020/rampant-kitten-an-iranian-espionage-campaign/ | https://www.crowdstrike.com/blog/who-is-pioneer-kitten/	IRN
462	Targeting of Azerbaijani government networks	2020-09-22	Responsible for disguising Zebrocy malware, which creates a persistent backdoor, as North Atlantic Treaty Organization (NATO) training materials. Azerbaijan, which cooperates with NATO, is a suspected target.	APT 28	\N	https://www.secrss.com/articles/24798 | https://quointelligence.eu/2020/09/apt28-zebrocy-malware-campaign-nato-theme/	RUS
463	Penetration of unnamed U.S. federal agency	2020-09-24	Russian hackers used compromised credentials to install malware and ultimately steal files from unnamed U.S. government agency computers.	APT 28	Confirmation   https://us-cert.cisa.gov/ncas/analysis-reports/ar20-268a	https://us-cert.cisa.gov/ncas/analysis-reports/ar20-268a | https://www.wired.com/story/russias-fancy-bear-hack-us-federal-agency/	RUS
464	Targeting of entities in India, Kazakhstan, Kyrgyzstan, Malaysia, Russia, and Ukraine	2020-10-01	Chinese hackers distributed SlothfulMedia malware, which modifies files and logs keystrokes. Specific targets have yet to be disclosed.	Government of China	\N	https://us-cert.cisa.gov/ncas/analysis-reports/ar20-275a | https://www.cyberscoop.com/chinese-hackers-espionage-russia-india-dhs-cisa-alert/	CHN
465	Targeting of network technology providers and organizations working with refugees in the Middle East	2020-10-05	Iranian hacking group MuddyWater exploited known Zerologon vulnerabilities to compromise servers used by organizations working with refugees in the Middle East.	MuddyWater	\N	https://www.zdnet.com/article/microsoft-says-iranian-hackers-are-exploiting-the-zerologon-vulnerability/ | https://techcommunity.microsoft.com/t5/microsoft-365-defender/zerologon-is-now-detected-by-microsoft-defender-for-identity-cve/ba-p/1734034	IRN
466	Targeting of Vietnamese dissidents, human rights workers, journalists, and private companies in Germany	2020-10-08	Vietnamese hackers spied on dissidents, human rights workers, and journalists using malware installed through spear-phishing campaigns. The hackers are also suspected of stealing sensitive data from BMW.	Ocean Lotus	\N	https://web.br.de/interaktiv/ocean-lotus/	VNM
467	Targeting of TrickBot computer networks	2020-10-09	U.S. hackers targeted the Russian botnet Trickbot, known for spreading the Ryuk ransomware, in preparation for the 2020 U.S. presidential election.	U.S. Cyber Command	\N	https://www.washingtonpost.com/national-security/cyber-command-trickbot-disrupt/2020/10/09/19587aae-0a32-11eb-a166-dc429b380d10_story.html	USA
468	Targeting of the Norwegian parliamentâ€™s email system	2020-10-13	Russian hackers compromised email accounts of Norwegian politicians and parliament employees. The intrusion occurred months after Norway warned that â€œRussia shows increased willingness and ability to use a wide range of instruments to achieve its political goals.â€	Government of Russia	Confirmation   https://www.regjeringen.no/en/aktuelt/datainnbruddet-i-stortinget/id2770135/	https://www.bbc.com/news/world-europe-54518106 | https://norway.mid.ru/ru/embassy/press-centre/news/kommentariy_posolstva_rossii_v_norvegii_/	RUS
469	Targeting of universities in the United States, Canada, Denmark, the Netherlands, Singapore, Sweden, and the United Kingdom	2020-10-14	Iranian hackers attempted to steal intellectual property and research documents using phishing emails and websites to obtain student and staff credentials.	Cobalt Dickens	\N	https://blog.malwarebytes.com/malwarebytes-news/2020/10/silent-librarian-apt-phishing-attack/	IRN
470	Targeting of U.S. individuals with fake McAfee software installations	2020-10-16	Hackers impersonating McAfee antivirus software emailed links that would download malware from GitHub onto victimsâ€™ computers.	Zirconium	\N	https://blog.google/threat-analysis-group/how-were-tackling-evolving-online-threats | https://www.theverge.com/2020/10/17/21520799/google-chinese-hackers-biden-campaign-mcafee-malware	CHN
471	Targeting of Israeli organizations with ransomware	2020-10-16	Iranian hackers used the PowGoop downloader, delivered through phishing emails, and publicly known Microsoft Exchange server vulnerabilities to deliver Thanos ransomware.	MuddyWater	\N	https://www.clearskysec.com/wp-content/uploads/2020/10/Operation-Quicksand.pdf	IRN
472	Targeting of Japanese companies involved in COVID-19 vaccine development	2020-10-19	Chinese hackers used phishing emails to deliver malware disguised as new coronavirus information. No data appears to have been successfully exfiltrated.Â	Government of China	\N	https://www.scmp.com/news/asia/article/3106106/australias-coronavirus-hotspot-victoria-eases-restrictions-indias | https://www.japantimes.co.jp/news/2020/10/19/national/cyberattacks-coronavirus-vaccine-china-japan/	CHN
473	Targeting of Russian aerospace and defense companies	2020-10-19	North Korean hackers used spear-phishing emails and social media messages in hopes of stealing credentials related to Russian aerospace and defense companies.	Kimsuky	\N	https://cryptonews.com/news/north-korean-crypto-hackers-now-target-russian-defense-firms-8029.htm | https://www.kommersant.ru/doc/4538451 | https://www.nknews.org/2020/10/north-korean-group-accused-of-phishing-attack-against-russian-defense-industry/	PRK
474	Targeting of Tokyo Olympics organizers, logistics services, and sponsors	2020-10-19	The Russian threat group Sandworm targeted Tokyo Olympics organizers, logistics services, and sponsors through cyber reconnaissance operations.	Sandworm	\N	https://www.ncsc.gov.uk/news/uk-and-partners-condemn-gru-cyber-attacks-against-olympic-an-paralympic-games | https://www.gov.uk/government/news/uk-exposes-series-of-russian-cyber-attacks-against-olympic-and-paralympic-games | https://www.zdnet.com/article/uk-says-russia-was-preparing-cyber-attacks-against-the-tokyo-olympics/?web_view=true	RUS
475	Targeting of U.S. military and defense computer networks	2020-10-20	Chinese hackers used publicly known vulnerabilities to infiltrate military and defense networks containing sensitive intellectual property, state secrets, and other information.	Government of China	Confirmation   https://www.aha.org/system/files/media/file/2020/10/nsa-warns-chinese-state-sponsored-malicious-cyber-actors-exploiting-25-cves-10-20-20.PDF	https://www.wsj.com/articles/u-s-spy-agency-warns-beijing-s-hackers-aiming-at-u-s-defense-industry-military-11603206459 | https://www.aha.org/system/files/media/file/2020/10/nsa-warns-chinese-state-sponsored-malicious-cyber-actors-exploiting-25-cves-10-20-20.PDF	CHN
476	Targeting of U.S. government networks	2020-10-22	Russian hackers used publicly known networking gear vulnerabilities to steal data from U.S. state, local, territorial, and aviation computer networks. The Cybersecurity and Infrastructure Security Agency and the FBI reported that the stolen information included network configurations and vendor lists and that the hackers potentially had access to election information.	Energetic Bear	Confirmation   https://us-cert.cisa.gov/ncas/alerts/aa20-296a	https://us-cert.cisa.gov/ncas/alerts/aa20-296a	RUS
477	Targeting of experts and think tanks in the United States, Japan, and South Korea	2020-10-27	The North Korean threat actor APT Kimsuky targeted think tanks in the United States, Japan, and South Korea working on nuclear policy and sanctions. The hackers used spear-phishing emails and watering-hole attacks to gain access to victimsâ€™ networks.	Kimsuky	\N	https://us-cert.cisa.gov/sites/default/files/publications/TLP-WHITE_AA20-301A_North_Korean_APT_Focus_Kimsuky.pdf	PRK
478	Targeting of Think20 Summit and Munich Security Conference attendees	2020-10-28	Iranian hackers posing as conference organizers sent fraudulent invitations linking to credential-harvesting pages to government officials, policy experts, and academics expected to attend the Think20 Summit and the Munich Security Conference.	APT 35	\N	https://www.cyberscoop.com/munich-security-conference-phishing-iran-apt35/?web_view=true | https://apnews.com/article/germany-hacking-iran-email-saudi-arabia-807fe633c5388341f19a050414f65669	IRN
479	KillSomeOne	2020-11-04	A Chinese actor that uses DLL side-loading to install malware on targeted systems.	\N	\N	https://threatpost.com/apt-leaves-killlsomeone-clue/160975/ | https://news.sophos.com/en-us/2020/11/04/a-new-apt-uses-dll-side-loads-to-killlsomeone/	CHN
480	Targeting of nongovernmental organizations in Myanmar	2020-11-04	Chinese hackers used DLL side-loading to install malware on nongovernmental organizationsâ€™ systems in Myanmar.	KilllSomeOne	\N	https://threatpost.com/apt-leaves-killlsomeone-clue/160975/ | https://news.sophos.com/en-us/2020/11/04/a-new-apt-uses-dll-side-loads-to-killlsomeone/	CHN
481	Targeting of Vietnamese and Southeast Asian internet users	2020-11-06	The Vietnamese threat actor APT Ocean Lotus created Vietnamese-language news websites with articles that installed malware, loaded a web profiling framework, or redirected users to phishing pages.	Ocean Lotus	\N	https://www.volexity.com/blog/2020/11/06/oceanlotus-extending-cyber-espionage-operations-through-fake-websites/	VNM
482	Targeting of vaccine researchers with spear-phishing emails	2020-11-13	The North Korean threat group Cerium masqueraded as World Health Organization representatives in spear-phishing emails to victims.	Cerium	\N	https://blogs.microsoft.com/on-the-issues/2020/11/13/health-care-cyberattacks-covid-19-paris-peace-forum/	PRK
483	Targeting of pharmaceutical companies and vaccine researchers with password spraying	2020-11-13	Russian hackers used password spraying in attempts to access accounts belonging to individuals involved in vaccine development.	APT 28	\N	https://blogs.microsoft.com/on-the-issues/2020/11/13/health-care-cyberattacks-covid-19-paris-peace-forum/	RUS
484	Zinc	2020-11-13	Hackers posing as recruiters in spear-phishing emails to steal credentials belonging to individuals involved in vaccine development.	\N	\N	https://blogs.microsoft.com/on-the-issues/2020/11/13/health-care-cyberattacks-covid-19-paris-peace-forum/	PRK
485	Cerium	2020-11-13	Hackers posing as World Health Organization officials in spear-phishing emails to steal credentials belonging to individuals involved in vaccine development.	\N	\N	https://blogs.microsoft.com/on-the-issues/2020/11/13/health-care-cyberattacks-covid-19-paris-peace-forum/	PRK
486	Targeting of vaccine researchers with fake job opportunities	2020-11-13	The North Korean threat group Zinc used spear-phishing emails to pose as job recruiters.	Zinc	\N	https://blogs.microsoft.com/on-the-issues/2020/11/13/health-care-cyberattacks-covid-19-paris-peace-forum/	PRK
487	Targeting of U.S. government agency networks	2020-11-14	Chinese hackers scanned networks in search of virtual private network (VPN) and email server vulnerabilities with the aim of exfiltrating data.	Believed to be the work of the Chinese government.Â	Confirmation   https://us-cert.cisa.gov/ncas/alerts/aa20-258a	https://us-cert.cisa.gov/ncas/alerts/aa20-258a	CHN
488	Targeting of South Korean supply chains using stolen security certificates	2020-11-16	The North Korean threat actor Lazarus Group targeted South Korean users of WIZVERA VeraPort software, commonly used by South Korean banking and government websites, by compromising websites with VeraPort support. Using stolen security certificates, hackers installed malware onto victimsâ€™ devices when they visited the compromised websites. Â	Lazarus Group	\N	https://www.welivesecurity.com/2020/11/16/lazarus-supply-chain-attack-south-korea/ | https://www.zdnet.com/article/lazarus-malware-strikes-south-korean-supply-chains/	PRK
489	Targeting of Japanese companies and global subsidiaries	2020-11-17	APT 10 used a wide range of tools, many publicly available, to infect Japanese companies and their global subsidiaries with malware for reconnaissance purposes.	APT 10	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/cicada-apt10-japan-espionage?utm_campaign=wp_the_cybersecurity_202&utm_medium=email&utm_source=newsletter&wpisrc=nl_cybersecurity202	CHN
490	Targeting of Apple MacOS users	2020-11-27	Vietnamese hackers sent phishing emails containing zip files disguised as Microsoft Word documents to install malware on computers running Appleâ€™s MacOS.	Ocean Lotus	\N	https://www.trendmicro.com/en_us/research/20/k/new-macos-backdoor-connected-to-oceanlotus-surfaces.html | https://www.zdnet.com/article/hackers-are-targeting-macos-users-with-this-updated-malware/	VNM
491	Targeting of companies involved in vaccine development	2020-11-27	North Korean hackers targeted at least six companies involved in the development of a COVID-19 vaccine. Masquerading as recruiters on WhatsApp and LinkedIn, the hackers used documents containing fake job descriptions to install malware on computers belonging to company staff.	Kimsuky	\N	https://www.reuters.com/article/us-healthcare-coronavirus-astrazeneca-no/exclusive-suspected-north-korean-hackers-targeted-covid-vaccine-maker-astrazeneca-sources-idUSKBN2871A2 | https://www.wsj.com/articles/north-korean-hackers-are-said-to-have-targeted-companies-working-on-covid-19-vaccines-11606895026?mod=tech_lead_pos6	PRK
492	Infection of French and Vietnamese companies and government agencies with crypto-mining malware	2020-11-30	Vietnamese hackers installed Monero crypto-mining malware on victim computers in July and August 2020, possibly aiming to generate revenue from their broader espionage operations and mitigate detection by masking intrusions as low-priority threats. Crypto-mining malware is rarely affiliated with nation-state actors.	Ocean Lotus	\N	https://www.microsoft.com/security/blog/2020/11/30/threat-actor-leverages-coin-miner-techniques-to-stay-under-the-radar-heres-how-to-spot-them/ | https://www.zdnet.com/article/microsoft-links-vietnamese-state-hackers-to-crypto-mining-malware-campaign/	VNM
493	Targeting of unnamed European foreign ministry	2020-12-02	The Russian threat actor Turla used specialized malware called Crutch to exfiltrate documents belonging to an unidentified European foreign ministry.	Turla	\N	https://www.zdnet.com/article/cyber-espionage-campaign-opens-backdoor-to-steal-documents-from-infected-pcs/?web_view=true | https://www.welivesecurity.com/2020/12/02/turla-crutch-keeping-back-door-open/	RUS
494	Targeting of Mongolian government agencies	2020-12-09	The Chinese threat actor Emissary Panda compromised Able Desktop chat software used by over 430 Mongolian government agencies and a national data center. The ShadowPad backdoor, previously attributed to a suspected subset of the Winnti Umbrella, was also used.	Emissary Panda	\N	https://www.zdnet.com/article/chinese-apt-suspected-of-supply-chain-attack-on-mongolian-government-agencies/ | https://decoded.avast.io/luigicamastra/apt-group-targeting-governmental-agencies-in-east-asia/ | https://www.welivesecurity.com/2020/12/10/luckymouse-ta428-compromise-able-desktop/	CHN
495	Targeting of SolarWinds customers	2020-12-09	The Russian APT group Cozy Bear inserted malware into a service that pushes software updates for SolarWindsâ€™ Orion platform, which is used across countless U.S. government agencies and Fortune 500 firms. FireEye was the first to reveal that it had fallen victim to the intrusion and later presented evidence that the Orion platform was compromised as far back as March 2020.	Cozy Bear,Â APT 29	Sanctions   https://www.whitehouse.gov/briefing-room/statements-releases/2021/04/15/fact-sheet-imposing-costs-for-harmful-foreign-activities-by-the-russian-government/	https://www.wired.com/story/russia-solarwinds-hack-roundup/ | https://krebsonsecurity.com/2020/12/solarwinds-hack-could-affect-18k-customers/ | https://www.cnet.com/news/solarwinds-not-the-only-company-used-to-hack-targets-tech-execs-say-at-hearing/	RUS
496	Targeting of the African Union	2020-12-16	The China-affiliated threat actor Mustang Panda stole security footage from the African Union headquarters. Hackers had access to meeting rooms, hallways, and parking lots.	Mustang Panda	\N	https://www.reuters.com/article/idUSKBN28Q1DB | https://www.voanews.com/east-asia-pacific/voa-news-china/experts-report-china-hacking-african-union-hq-fits-larger-pattern	CHN
497	Targeting of thirty-six Al Jazeera employeesâ€™ iPhones	2020-12-20	Government operators from Saudi Arabia and the United Arab Emirates used Pegasus, spyware developed by NSO Group, to compromise the iPhones of thirty-six employees of the Doha-based Al Jazeera news agency.	Saudi and Emirati governments	\N	https://citizenlab.ca/2020/12/the-great-ipwn-journalists-hacked-with-suspected-nso-group-imessage-zero-click-exploit/ | https://www.zdnet.com/article/zero-click-ios-zero-day-found-deployed-against-al-jazeera-employees/	\N
498	Targeting of international gambling firms	2021-01-06	Chinese threat actor Emissary Panda locked the servers of five gambling firms marketing to Chinese nationals, requesting $100 million in ransom payment. The victim companies reported that no payment was made.	Emissary Panda	\N	https://shared-public-reports.s3-eu-west-1.amazonaws.com/APT27+turns+to+ransomware.pdf | https://www.gamblingnews.com/news/chinese-state-backed-hackers-target-gambling-companies-in-100m-ransomware-attack/ | https://calvinayre.com/2021/01/06/business/china-state-sponsored-hackers-online-gambling-ransomware/	CHN
499	Targeting of Malwarebytesâ€™ Office 365 tenant	2021-01-19	The same threat actor that compromised SolarWinds abused applications with privileged access to Microsoft 365 and Azure environments, granting the actor access to a limited subset of Malwarebytesâ€™ internal emails.	Cozy Bear	\N	https://blog.malwarebytes.com/malwarebytes-news/2021/01/malwarebytes-targeted-by-nation-state-actor-implicated-in-solarwinds-breach-evidence-suggests-abuse-of-privileged-access-to-microsoft-office-365-and-azure-environments/	RUS
500	Targeting of security researchers with malware	2021-01-25	North Korean hackers used spear-phishing social media techniques to target security researchers to install malware onto targetsâ€™ Windows systems.Â	Lazarus Group	\N	https://blog.google/threat-analysis-group/new-campaign-targeting-security-researchers/ | https://www.zdnet.com/article/google-north-korean-hackers-have-targeted-security-researchers-via-social-media/ | https://blog.google/threat-analysis-group/update-campaign-targeting-security-researchers/	PRK
501	Disruption of NetWalker ransomware	2021-01-27	U.S. and Bulgarian authorities disrupted the NetWalker ransomware in a coordinated effort that disabled dark web resources and led to the arrest of a Canadian citizen and the seizure of approximately $500,000 in cryptocurrency delivered by victims as ransomware payments.	Federal Bureau of Investigation, Bulgarian National Investigative Service	\N	https://www.zdnet.com/article/us-and-bulgarian-authorities-dirsupt-netwalker-ransomware-operation/ | https://www.justice.gov/opa/pr/department-justice-launches-global-action-against-netwalker-ransomware?utm_campaign=wp_the_cybersecurity_202&utm_medium=email&utm_source=newsletter&wpisrc=nl_cybersecurity202	\N
502	Take down of EMOTET botnet	2021-01-27	An international coalition of law enforcement authorities successfully took down notorious criminal botnet EMOTET by taking control of its command-and-control servers.	Law enforcement agencies in the United States, Canada, France, Germany, Lithuania, the Netherlands, Ukraine, and United Kingdom	\N	https://www.europol.europa.eu/media-press/newsroom/news/world%e2%80%99s-most-dangerous-malware-emotet-disrupted-through-global-action	\N
503	Targeting of South Sudanese citizens	2021-02-02	The South Sudanese government acquired surveillance capabilities from Israeli company Verint Systems between 2015 and 2017 to spy on South Sudanese citizens, according to a report by Amnesty International.	South Sudanese government	\N	https://www.amnesty.org/en/latest/news/2021/02/south-sudan-abusive-surveillance-by-national-security-service-climate-of-fear/	\N
504	Targeting of SolarWinds	2021-02-02	Suspected Chinese hackers breached SolarWinds software, potentially accessing payroll information for hundreds of thousands of federal employees. Details about specific actors and the scale of the breach remain unknown.	Believed to be the work of the Chinese government	\N	https://www.wired.com/story/solarwinds-hack-china-usda/ | https://www.reuters.com/article/us-cyber-solarwinds-china/exclusive-suspected-chinese-hackers-used-solarwinds-bug-to-spy-on-u-s-payroll-agency-sources-idUSKBN2A22K8 | https://www.mandiant.com/resources/unc2452-merged-into-apt29	CHN
505	Targeting of Qatari royal family	2021-02-06	The United Arab Emirates, using hackers contracted through CyberPoint, intercepted emails between former First Lady Michelle Obama and Her Highness Sheikha Moza bint Nasser of Qatar. The operation took place in 2015 but remained unreported until February 2021.	Emirati government	\N	https://www.nytimes.com/2021/02/06/technology/cyber-hackers-usa.html | https://www.newyorker.com/magazine/2021/02/08/the-next-cyberattack-is-already-under-way	ARE
506	Targeting of domestic citizens in Iran	2021-02-08	Iranian APT Domestic Kitten used spyware FurBall to surveil domestic citizens and anyone considered a threat to Tehran. Campaigns have been ongoing since 2017, with the latest launched in November 2020.	Domestic Kitten	\N	https://research.checkpoint.com/2018/domestic-kitten-an-iranian-surveillance-operation/ | https://research.checkpoint.com/2021/domestic-kitten-an-inside-look-at-the-iranian-surveillance-operations/	IRN
507	Domestic Kitten	2021-02-08	Iranian APT believed to be primarily involved in domestic surveillance.	\N	\N	https://research.checkpoint.com/2021/domestic-kitten-an-inside-look-at-the-iranian-surveillance-operations/ | https://research.checkpoint.com/2018/domestic-kitten-an-iranian-surveillance-operation/	IRN
508	Targeting of United Arab Emirates government employees	2021-02-10	Iranian threat actor Static Kitten used malicious executables and URLs that impersonated Kuwaitâ€™s Ministry of Foreign Affairs to install remote management tool ScreenConnect onto Emirati government computers. The primary objective of the campaign was likely data theft.	Static Kitten	\N	https://www.anomali.com/blog/probable-iranian-cyber-actors-static-kitten-conducting-cyberespionage-campaign-targeting-uae-and-kuwait-government-agencies?utm_campaign=wp_the_cybersecurity_202&utm_medium=email&utm_source=newsletter&wpisrc=nl_cybersecurity2â€¦	IRN
509	Targeting of government authorities in Pakistan and Kashmir	2021-02-11	Indian APT Confucius used novel android spyware Hornbill and SunBird to scrape call logs and WhatsApp messages of government authorities in Pakistan and Kashmir.Â	Confucius	\N	https://resources.lookout.com/blog/lookout-discovers-novel-confucius-apt-android-spyware-linked-to-india-pakistan-conflict	IND
510	Confucius	2021-02-11	Indian APT believed to have targeted communications of government authorities in Pakistan and Kashmir.	\N	\N	https://resources.lookout.com/blog/lookout-discovers-novel-confucius-apt-android-spyware-linked-to-india-pakistan-conflict	IND
511	Targeting of French IT monitoring company	2021-02-15	Russian APT Sandworm used two different malware strains to hack the IT monitoring software of French cybersecurity firm Centreon. The hacking campaign lasted from 2017 to 2020 and only affected entities using the open-source version of Centreonâ€™s software.	Sandworm	\N	https://www.cert.ssi.gouv.fr/uploads/CERTFR-2021-CTI-005.pdf | https://www.centreon.com/en/blog/centreon-provides-clarification-following-the-publication-of-the-anssi-report/	RUS
512	Targeting of Pfizer vaccine data	2021-02-16	South Korean lawmaker Ha Tae-keung told reporters that North Korean hackers attempted to steal COVID-19 vaccine data from U.S. pharmaceutical company Pfizer. It is unclear whether the alleged operation was successful.	North Korean government	\N	https://www.washingtonpost.com/world/asia_pacific/north-korea-pfizer-coronavirus-vaccine-hack/2021/02/16/c09ec7fc-702e-11eb-8651-6d3091eac63f_story.html | https://www.reuters.com/article/us-northkorea-cybercrime-pfizer-idUKKBN2AG0NI	PRK
513	Targeting of cryptocurrency exchanges and financial service companies	2021-02-17	North Korean APT Lazarus Group disseminated cryptocurrency trading applications outfitted with the AppleJeus malware. AppleJeus was used to steal cryptocurrency from unsuspecting victims in over thirty countries in 2020.	Lazarus Group	\N	https://www.cisa.gov/uscert/ncas/alerts/aa21-048a	PRK
514	Targeting of Dutch data center	2021-02-18	Iranian-backed hackers compromised a server in a Dutch data center to spy on Iranian dissidents.	Prince of Persia	\N	https://nltimes.nl/2021/02/18/iran-using-dutch-data-center-espionage-report | https://www.datacenterdynamics.com/en/news/iranian-apt-campaign-hosted-dutch-data-centers/ | https://download.bitdefender.com/resources/files/News/CaseStudies/study/393/Bitdefender-Whitepaper-Iranian-APT-Makes-a-Comeback-with-Thunder-and-Lightning-Backdoor-and-Espionage-Combo.pdf?adobe_mc=MCMID%3D04110006218078118983488905031698739309%7CMCORGID%â€¦	IRN
515	Targeting of Ukrainian web servers	2021-02-22	Russian threat actors targeted vulnerable web servers of multiple Ukrainian security and defense organizations with a virus that added them to a botnet used to carry out distributed denial of service attacks.	Russian government	Confirmation   https://www.rnbo.gov.ua/en/Diialnist/4820.html	https://www.reuters.com/article/us-ukraine-cyber/ukraine-accuses-russian-networks-of-new-massive-cyber-attacks-idUSKBN2AM1VF | https://www.rnbo.gov.ua/en/Diialnist/4820.html	RUS
516	Targeting of Ukrainian government document management system	2021-02-24	Russian threat actor Gamaredon targeted users of the Ukrainian governmentâ€™s document management system, the System of Electronic Interaction of Executive Bodies (SEIEB), with malware-encrypted documents.	Gamaredon	Confirmation   http://rnbo.gov.ua/en/Diialnist/4823.html	https://www.rnbo.gov.ua/en/Diialnist/4823.html	RUS
517	Targeting of human rights activists in Vietnam	2021-02-24	Ocean Lotus used spyware to target two human rights defenders and VOICE, a nonprofit human rights organization.	Ocean Lotus	\N	https://www.amnesty.org/en/latest/research/2021/02/click-and-bait-vietnamese-human-rights-defenders-targeted-with-spyware-attacks/	VNM
518	Targeting of the defense industry	2021-02-25	North Korean APT Lazarus Group used a custom backdoor dubbed ThreatNeedle to laterally move through infected defense firm networks and gather sensitive information in over a dozen countries. The actor achieved initial entry to victim networks through spear-phishing emails with malicious attachments or links.	Lazarus Group	\N	https://usa.kaspersky.com/about/press-releases/2021_kaspersky-finds-lazarus-apt-targeting-the-defense-industry	PRK
519	Targeting of Tibetan organizations	2021-02-25	Chinese APT Lucky Cat has been using a malicious Mozilla Firefox browser extension dubbed FriarFox to infiltrate and control targetsâ€™ Gmail accounts. Primary objectives of the actor appear to be espionage and surveillance of dissidents, including the Tibetan diaspora.	Lucky Cat	\N	https://www.proofpoint.com/us/blog/threat-insight/ta413-leverages-new-friarfox-browser-extension-target-gmail-accounts-global?utm_campaign=wp_the_cybersecurity_202&utm_medium=email&utm_source=newsletter&wpisrc=nl_cybersecurity202	CHN
520	Targeting of Indiaâ€™s power infrastructure	2021-02-28	Amid mounting border tensions between China and India in 2020, Chinese threat actors allegedly infected Indiaâ€™s power gridâ€™s control systems with malware.	Winnti Umbrella	\N	https://www.recordedfuture.com/redecho-targeting-indian-power-sector/ | https://www.nytimes.com/2021/02/28/us/politics/china-india-hacking-electricity.html	CHN
521	Targeting of Indian vaccine makers	2021-03-01	APT 10 targeted Indian vaccine makers Bharat Biotech and the Serum Institute of India for espionage purposes.Â	APT 10	\N	https://www.reuters.com/article/health-coronavirus-india-china/update-1-chinese-hackers-target-indian-vaccine-makers-sii-bharat-biotech-says-security-firm-idUSL2N2KZ13L	CHN
522	Targeting of organizations via Microsoft Exchange Server vulnerability	2021-03-02	The Chinese threat actor Hafnium exploited vulnerabilities in the Microsoft Exchange Server to access the emails of hundreds of thousands of entities across the globe.	Hafnium	\N	https://www.microsoft.com/security/blog/2021/03/02/hafnium-targeting-exchange-servers/ | https://www.volexity.com/blog/2021/03/02/active-exploitation-of-microsoft-exchange-zero-day-vulnerabilities/	CHN
523	Hafnium	2021-03-02	The Chinese APT believed to be behind the exploitation of vulnerabilities in the Microsoft Exchange email server to access user emails. Historically, Hafnium has primarily targeted entities in the United States.	\N	\N	https://blogs.microsoft.com/on-the-issues/2021/03/02/new-nation-state-cyberattacks/	CHN
524	Targeting of the Parliament of Western Australia	2021-03-04	Chinese hackers exploited a Microsoft vulnerability to target the Parliament of Western Australiaâ€™s email server.	Chinese government	\N	https://www.abc.net.au/news/2021-03-17/wa-parliament-targeted-cyber-attack/13253926	CHN
525	Targeting of Middle Eastern and Azerbaijani organizations	2021-03-05	Iran-linked hackers used spear-phishing emails to distribute malware to organizations in the Middle East and Azerbaijan.	MuddyWater	\N	https://www.trendmicro.com/en_us/research/21/c/earth-vetala---muddywater-continues-to-target-organizations-in-t.html	IRN
526	Targeting of Linux endpoints and servers	2021-03-11	Chinese threat actors used a new sophisticated backdoor called RedXOR to target Linux endpoints and servers.	Winnti Umbrella	\N	https://www.intezer.com/blog/malware-analysis/new-linux-backdoor-redxor-likely-operated-by-chinese-nation-state-actor/	CHN
527	Targeting of classified government data in Ukraine	2021-03-16	Unnamed Russian threat actors attempted a large-scale cyber operation to obtain classified government data. However, Ukrainian authorities prevented a breach.	Russian government	\N	https://www.reuters.com/article/us-ukraine-cyber/ukraine-accuses-russian-hackers-of-new-cyber-attack-idUSKBN2B81D8?utm_campaign=wp_the_cybersecurity_202&utm_medium=email&utm_source=newsletter&wpisrc=nl_cybersecurity202 | https://www.rferl.org/a/ukraine-accuses-russia-of-fresh-cyberattack/31153635.html	RUS
528	Targeting of telecommunications companiesâ€™ employees	2021-03-16	The Chinese APT Mustang Panda phished telecommunications companiesâ€™ employees by sending them malicious domains masquerading as Huaweiâ€™s career site.	Mustang Panda	\N	https://www.mcafee.com/blogs/other-blogs/mcafee-labs/operation-dianxun-cyberespionage-campaign-targeting-telecommunication-companies/	CHN
529	Targeting of Uyghur activists, journalists, and dissidents	2021-03-24	The Chinese threat actor Evil Eye used fake Facebook profiles and websites that masqueraded as legitimate Turkish and Uyghur news sites to disseminate malicious links to Uyghur activists around the world.	Poison Carp	\N	https://about.fb.com/news/2021/03/taking-action-against-hackers-in-china/	CHN
530	Targeting of U.S. and Israeli medical researchers	2021-03-30	The Iranian threat actor Charming Kitten targeted medical researchers in the United States and Israel with spear-phishing techniques. The threat actor used a malicious Gmail account masquerading as a prominent Israeli physicist to trick targets into downloading malware.	Charming Kitten	\N	https://www.proofpoint.com/us/blog/threat-insight/badblood-ta453-targets-us-and-israeli-medical-research-personnel-credential?utm_campaign=wp_the_cybersecurity_202&utm_medium=email&utm_source=newsletter&wpisrc=nl_cybersecurity202	IRN
531	Targeting of the Vietnamese and Thai governments and military	2021-04-05	APT 27 conducted a wide-ranging espionage campaign to gather data from a variety of institutions throughout Southeast Asia, primarily concentrated in Vietnam.	Emissary Panda	\N	https://www.kaspersky.com/about/press-releases/2021_advanced-threat-actors-engaged-in-cyberespionage-in-apac-up-their-game-in-new-campaign	CHN
532	Targeting of Lebanese job seekers	2021-04-08	Lebanese job seekers were sent a compromised pdf document claiming to be an offer from an American IT firm. The exact targets of this phishing campaign remain unclear.	APT 34, OilRig	\N	https://research.checkpoint.com/2021/irans-apt34-returns-with-an-updated-arsenal/	IRN
533	Targeting of South African freight companies	2021-04-08	Vyveva, a known Lazarus Group malware tool, was spotted in the systems of South African shipping companies. The malware appears designed to facilitate file transfers.	Lazarus Group	\N	https://www.welivesecurity.com/2021/04/08/are-you-afreight-dark-watch-out-vyveva-new-lazarus-backdoor/?web_view=true	PRK
534	Targeting of Japanese businesses and research groups	2021-04-19	A Chinese-sponsored threat actor known as Tick is believed to have breached hundreds of businesses and research institutes in Japan, including the Japanese Aerospace Exploration Agency. The threat actor is believed to have gained access to the businesses through a compromised rental server.	Tick	Confirmation   https://www.japantimes.co.jp/news/2021/04/20/national/chinese-military-japan-cyberattacks/	https://www.japantimes.co.jp/news/2021/04/20/national/chinese-military-japan-cyberattacks/ | https://cyware.com/news/japanese-organizations-hacked-tick-is-the-culprit-5ce7afa3	CHN
535	Targeting of Ukrainian elected officials by Russian-sponsored hackers	2021-04-19	From January 2021 to at least March 2021, Gamaredon, a group associated with Russian intelligence agencies, sent malicious documents to several high-ranking Ukranian officials. The objectives of this spear-phishing campaign are still unclear.	Primitive Bear, Gamaredon	\N	https://www.anomali.com/blog/primitive-bear-gamaredon-targets-ukraine-with-timely-themes	RUS
599	Targeting of Israeli companies and government agencies	2021-12-16	An Iranian-linked threat actor was detected exploiting a new vulnerability in the open-source Log4j software to attack at least seven Israeli companies and government agencies.Â Â	Charming KittenÂ	\N	https://www.securityweek.com/iran-linked-hackers-attack-israeli-targets-company | https://www.timesofisrael.com/iranian-hackers-targeting-israel-using-ultra-exploitable-coding-flaw-experts/	IRN
536	Targeting of U.S. federal agencies via PulseSecure VPN	2021-04-20	Five U.S. federal agencies were targeted in a Chinese espionage operation, along with several defense contractors and financial institutions in the country. The hackers made use of zero-day vulnerabilities in the PulseSecure VPN system to gain access to the different organizations' systems.	APT 5	Confirmation   https://www.cisa.gov/uscert/ncas/alerts/aa21-110a	https://www.mandiant.com/resources/suspected-apt-actors-leverage-bypass-techniques-pulse-secure-zero-day	CHN
537	UNC1151	2021-04-28	UNC1151 has been identified as the group orchestrating a long-running espionage campaign, known as Ghostwriter, across various east European countries focused on compromising governmentsâ€™ communications systems and gathering data that can be used in ongoing information warfare campaigns.	Belarus, Ghostwriter.	\N	https://www.mandiant.com/resources/espionage-group-unc1151-likely-conducts-ghostwriter-influence-activity	BLR
538	Targeting of Russian submarine designer	2021-04-30	Chinese-linked hackers targeted the general director of a Russian nuclear submarine design company with a spear-phishing email designed to share a malicious link.	Tonto Team or TA428	\N	https://www.cybereason.com/blog/portdoor-new-chinese-apt-backdoor-attack-targets-russian-defense-sector	CHN
539	Targeting of Indian military and defense organizations	2021-05-13	A Pakistani-sponsored threat actor used watering-hole attacks to target Indian military personnel.	APT 36, Mythic Leopard	\N	https://blog.talosintelligence.com/2021/05/transparent-tribe-infra-and-targeting.html?web_view=true	PAK
540	Targeting of U.S. Agency for International Development	2021-05-27	The Russian hacking group Nobelium compromised the company hosting the servers for the U.S. Agency for International Development (USAID) and used its access to send phishing emails to other aid groups.	Nobelium	Confirmation   https://www.cisa.gov/uscert/ncas/alerts/aa21-148a	https://www.microsoft.com/security/blog/2021/05/27/new-sophisticated-email-based-attack-from-nobelium/ | https://www.nytimes.com/2021/05/28/us/politics/russia-hack-usaid.html?web_view=true	RUS
541	Targeting of Uyghurs in China and Pakistan	2021-05-27	Chinese hackers distributed malware pretending to be a UN document on funding for displaced Uyghurs. The hackers impersonated several UN websites for most of 2020 to spread the malware and communicate with infected systems.	China	\N	https://research.checkpoint.com/2021/uyghurs-a-turkic-ethnic-minority-in-china-targeted-via-fake-foundations/	CHN
542	Targeting of South Korean government	2021-06-01	The South Korean government was targeted in a wide-ranging attack by North Korean threat actors. The attacks installed the AppleSeed backdoor, which was used to exfiltrate information.	Kimsuky	\N	https://blog.malwarebytes.com/threat-intelligence/2021/06/kimsuky-apt-continues-to-target-south-korean-government-using-appleseed-backdoor/?web_view=true	PRK
543	Targeting of Myanmar's presidential website	2021-06-02	The Chinese hacking group Red Echo inserted malicious code into a download link on the webpage for Myanmar's president. This marks the second time Myanmarâ€™s presidential website has been used in watering-hole attacks by Chinese hackers.	Winnti Umbrella	\N	https://therecord.media/backdoor-malware-found-on-the-myanmar-presidents-website-again/?web_view=true | https://cyberintelmag.com/malware-viruses/backdoor-planted-on-the-myanmar-presidents-website/	CHN
544	Targeting of Southeast Asian ministry of foreign affairs	2021-06-03	A South Asian government was targeted as part of a long-running cyber espionage campaign carried out by a Chinese threat actor. The campaign used spear phishing to drop malware onto the government's systems.	Sharp Panda	\N	https://research.checkpoint.com/2021/chinese-apt-group-targets-southeast-asian-government-with-previously-unknown-backdoor/	CHN
545	Targeting of cloud computing servers in brute force attacks	2021-06-06	Russian hackers targeted various enterprise and cloud computing companies across the world with brute force attacks in attempts to gain access.	Fancy Bear, APT 28	Confirmation   https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/2677750/nsa-partners-release-cybersecurity-advisory-on-brute-force-global-cyber-campaign/#:~:text=The%20National%20Security%20Agency%20(NSA,intelligence%20against%20U.S.%â€¦	https://media.defense.gov/2021/Jul/01/2002753896/-1/-1/1/CSA_GRU_GLOBAL_BRUTE_FORCE_CAMPAIGN_UOO158036-21.PDF | https://www.aha.org/fbi-tlp-alert/2021-07-06-tlp-white-joint-cybersecurity-advisory-russian-gru-kubernetes-brute-force	RUS
546	Targeting of Ukrainian agencies in Russian spear-phishing campaign	2021-06-07	Russian hackers targeted Ukrainian officials in a series of spear-phishing attacks to gain access to government servers for espionage purposes.	Russian Federation	Confirmation   https://ssu.gov.ua/novyny/sbu-zablokuvala-masovu-kiberataku-spetssluzhb-rf-na-kompiuterni-merezhi-ukrainskykh-orhaniv-vlady	https://ssu.gov.ua/novyny/sbu-zablokuvala-masovu-kiberataku-spetssluzhb-rf-na-kompiuterni-merezhi-ukrainskykh-orhaniv-vlady | https://therecord.media/ukraine-warns-of-massive-russian-spear-phishing-campaign/?web_view=true	RUS
547	Targeting of Russian government agencies	2021-06-08	Chinese-linked hacking group TA428 is believed to be responsible for a series of attacks on the Russian government in late 2020. The goal of the attackers was to penetrate officials' emails and classified networks and steal information.	TA428, Wekby, Dynamite Panda	\N	https://www.sentinelone.com/labs/thundercats-hack-the-fsb-your-taxes-didnt-pay-for-this-op/	CHN
548	Targeting of Dutch police in the investigation of flight MH17 shootdown	2021-06-09	The Dutch police units investigating the destruction of Malaysia Airlines Flight 17 over Ukraine in 2014 were hacked sometime in 2017 by groups associated with the Russian intelligence services.	Cozy Bear, APT29	\N	https://blog.malwarebytes.com/reports/2021/06/russia-accused-of-hacking-dutch-police-during-mh17-investigation/	RUS
549	Targeting of South Korean companies with ransomware	2021-06-15	North Korean hackers launched ransomware attacks on South Korean businesses. The malware used is an old incarnation of Lazarus Groupâ€™s espionage tools with added ransomware functionality.Â	Lazarus Group	\N	https://securelist.com/andariel-evolves-to-target-south-korea-with-ransomware/102811/?web_view=true	PRK
550	Targeting of major companies and government organizations in seven countries	2021-06-16	A Chinese threat actor was detected running a cyber espionage campaign since at least 2014 in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan. Attackers compromised numerous companies in a variety of industries, along with government and military systems.	PLA Unit 69010, RedFoxTrot	\N	https://www.recordedfuture.com/redfoxtrot-china-pla-targets-bordering-asian-countries/?__hstc=156209188.4e2c9b763994bd69da31c853d744d104.1637602252473.1640797019943.1640802426993.20&__hssc=156209188.1.1640802426993&__hsfp=1461018766 | https://therecord.media/sprawling-cyber-espionage-campaign-linked-to-chinese-military-unit/?web_view=true	CHN
551	RedFoxTrot	2021-06-16	RedFoxTrot, a group associated with PLA Unit 69010, ran a long-term cyber espionage campaign since at least 2014 directed primarily toward countries in Central Asia, as well as Afghanistan, India, and Pakistan. The group is believed to operate out of Xinjiang.	Also known as PLA Unit 69010.	\N	https://www.recordedfuture.com/redfoxtrot-china-pla-targets-bordering-asian-countries/?__hstc=156209188.4e2c9b763994bd69da31c853d744d104.1637602252473.1640797019943.1640802426993.20&__hssc=156209188.1.1640802426993&__hsfp=1461018766	CHN
552	Targeting of South Korean nuclear research center	2021-06-18	South Korea's nuclear research center detected an intrusion into its systems in the middle of May 2021, but was able to remove the malicious code from its VPN before it could be executed.	Kimsuky	\N	https://abcnews.go.com/International/north-korea-attempted-hack-south-koreas-nuclear-tank/story?id=78372452 | https://www.reuters.com/world/asia-pacific/north-korea-hackers-target-skorea-nuclear-think-tank-lawmaker-2021-06-18/	PRK
553	Targeting of Polish members of parliament's email accounts	2021-06-18	In a campaign known as Ghostwriter, Polish politicians' personal email accounts were targeted by hackers who stole classified documents. The Polish government has said Russia was behind the attack, a claim disputed by Mandiant, which attributes the attack to Belarus.	UNC1151	\N	https://www.mandiant.com/resources/unc1151-linked-to-belarus-government | https://www.reuters.com/world/europe/cyber-attack-polish-officials-came-russia-kaczynski-says-2021-06-18/	BLR
554	Targeting of Norwegian government's IT network	2021-06-19	An investigation by the Norwegian Police Security Service (PST) found that a 2018 breach of the government's IT systems was carried out by a Chinese threat actor. The hackers removed large amounts of data in the breach, although the PST is still unsure of exactly how much data or what files were taken	APT 31, Hurricane Panda	\N	https://therecord.media/norway-says-chinese-group-apt31-is-behind-catastrophic-2018-government-hack/ | https://www.nrk.no/norge/pst_-har-etterretning-om-at-kinesisk-gruppe-stod-bak-dataangrep-mot-statsforvaltere-1.15540601	CHN
555	Targeting of government and energy organizations in India and Afghanistan	2021-06-22	Pakistani threat actors compromised Indian government organizations and energy suppliers with open-source remote access Trojan horses.	Pakistan	\N	https://blog.lumen.com/suspected-pakistani-actor-compromises-indian-power-company-with-new-reverserat/	PAK
556	Targeting of the Afghan National Security Council	2021-07-01	A Chinese threat actor targeted the Afghan National Security Council with spear-phishing attacks. The attackers pretended to be from the Administrative Office of the President of Afghanistan to get victims to download a dropper.	IndigoZebra	\N	https://research.checkpoint.com/2021/indigozebra-apt-continues-to-attack-central-asia-with-evolving-tools/ | https://securelist.com/apt-trends-report-q2-2017/79332/	CHN
557	IndigoZebra	2021-07-01	IndigoZebra has been observed targeting Afghanistan and former Soviet republics, including Krygzstan and Uzbekistan.	\N	\N	https://securelist.com/apt-trends-report-q2-2017/79332/ | https://research.checkpoint.com/2021/indigozebra-apt-continues-to-attack-central-asia-with-evolving-tools/	CHN
558	Targeting of Philippine dissident websites	2021-07-01	Units in the Philippine Army are believed to be behind a series of DDoS attacks launched against two opposition websites, Bulatlat and Altermidya. The attacks brought the websites down for a few hours but did not cause any lasting damage.	Philippine Army	Denial   https://therecord.media/investigation-links-ddos-attack-on-filipino-media-outlets-to-government-agencies/?web_view=true	https://www.qurium.org/press-releases/investigation-of-ddos-attacks-against-independent-media-shows-links-to-philippine-government-and-army/ | https://therecord.media/investigation-links-ddos-attack-on-filipino-media-outlets-to-government-agencies/?web_view=true	\N
559	Targeting of prospective engineers and programmers	2021-07-06	Lazarus Group was accused of sending phishing emails pretending to be from major engineering firms to engineers looking for work. The engineers were prompted to download malicious Microsoft Word documents.	Lazarus Group	\N	https://cybersecurity.att.com/blogs/labs-research/lazarus-campaign-ttps-and-evolution | https://threatpost.com/lazarus-engineers-malicious-docs/167647/?web_view=true	PRK
560	Targeting of Republican National Committee	2021-07-06	Cozy Bear, a group of Russian-sponsored hackers, were accused of breaking into the U.S. Republican National Committee's computer systems. How much access the group obtained or what information they were able to remove is unknown	Cozy Bear, APT 29	\N	https://www.bloomberg.com/news/articles/2021-07-06/russian-state-hackers-breached-republican-national-committee?web_view=true | https://www.theverge.com/2021/7/6/22565779/rnc-breach-russian-hackers-cozy-bear	RUS
561	Targeting of civil society groups in Nepal, the Philippines, Taiwan, and Hong Kong	2021-07-09	Chinese state-sponsored hackers were detected infiltrating networks in Nepal, the Philippines, Taiwan, and Hong Kong, with a focus on academic and governmental networks.	TAG-22, Winnti Umbrella	\N	https://www.recordedfuture.com/chinese-group-tag-22-targets-nepal-philippines-taiwan/ | https://www.cyberscoop.com/chinese-apt-hacking-taiwan-semiconductor/	CHN
562	Targeting of Ukrainian naval exercises	2021-07-09	Russian hackers were accused of defacing the Ukrainian Navy's website and uploading fake documents to spread disinformation about the annual Sea Breeze military exercises.	Russian Federation	Confirmation	https://www.rferl.org/a/ukraine-hack-russia-navy-sea-breeze/31351045.html | https://thehill.com/policy/international/russia/562365-ukraine-says-russian-linked-hackers-attacked-its-navys-website	RUS
563	Targeting of academics focusing on the Middle East	2021-07-13	Charming Kitten was found using spear-phishing attacks against UK experts who study the Middle East. The attacks involved impersonating scholars from the University of London's School of Oriental and African Studies and prompted the victims to either turn over sensitive information or download malware onto their systems.	TA453, Charming Kitten	\N	https://www.proofpoint.com/us/blog/threat-insight/operation-spoofedscholars-conversation-ta453	IRN
564	Targeting of Philippine and Nepalese governments	2021-07-14	Kaspersky Labs detected a high-volume campaign in Southeast Asia primarily aimed at government agencies in Myanmar, Nepal, and the Philippines. The attackers used a compromised version of the popular video conference application Zoom to break into computers.	HoneyMyte, Mustang Panda, Bronze President	\N	https://securelist.com/apt-luminousmoth/103332/ | https://www.bleepingcomputer.com/news/security/chinese-cyberspies-wide-scale-apt-campaign-hits-asian-govt-entities/?web_view=true	CHN
565	Targeting of U.S. defense industry using Facebook	2021-07-15	Iran was accused of attempting to break into the personal accounts of over two hundred senior defense personnel in the United States and United Kingdom. The individuals were targeted in phishing attacks.	Tortoiseshell, Â Charming Kitten	\N	https://about.fb.com/news/2021/07/taking-action-against-hackers-in-iran/ | https://www.cbsnews.com/news/facebook-iran-hackers-us-military-defense-contractors-fake-accounts/?web_view=true	IRN
566	Targeting of U.S. oil and gas companies	2021-07-20	The U.S. Cybersecurity and Infrastructure Security Agency released the indicators of compromise for a series of attacks on U.S. oil and gas companies, which lasted from 2011 to 2013. The agency confirmed that at least twenty companies had been compromised and that the depth of the intrusions was not entirely clear.	Comment Crew	\N	https://www.cisa.gov/uscert/ncas/alerts/aa21-201a | https://abcnews.go.com/Blotter/mandiant-report-fingers-chinese-military-us-hack-attacks/story?id=18537307	CHN
567	Targeting of French corporations using compromised Wi-Fi routers	2021-07-21	A Chinese threat actor operated a long-term campaign to break into home Wi-Fi routers and launch reconnaissance attacks against French companies and organizations.	Judgement Panda, APT 31	\N	https://cert.ssi.gouv.fr/ioc/CERTFR-2021-IOC-003/ | https://www.bleepingcomputer.com/news/security/france-warns-of-apt31-cyberspies-targeting-french-organizations/?web_view=true	CHN
568	Targeting of the United States, Belarus, Canada, Mongolia, and Russia in an espionage operation	2021-08-03	APT 31 was detected using a new remote access Trojan horse in more than ten attacks throughout the first half of 2021 to target governmental groups in Russia and several other countries.	APT 31, Judgement Panda	\N	https://www.ptsecurity.com/ww-en/analytics/pt-esc-threat-intelligence/apt31-new-attacks/ | https://thehackernews.com/2021/08/new-chinese-spyware-being-used-in.html?web_view=true	CHN
569	Targeting of Southeast Asian telecommunication companies	2021-08-03	The Chinese threat actor Naikon was detected targeting countries in Southeast Asia in a malware campaign that likely ended in early 2021. The attackers likely used access to the networks of telecommunication companies to launch further attacks against corporations and governments who used the companiesâ€™ telecommunication services.	Naikon, APT 30, Deadringer	\N	https://www.cybereason.com/blog/deadringer-exposing-chinese-threat-actors-targeting-major-telcos | https://www.scmp.com/news/china/diplomacy/article/3143676/chinese-hackers-targeted-telecoms-firms-southeast-asia-report	CHN
570	Targeting of Iranian reformists	2021-08-04	Iranian-linked threat actor Charming Kitten deployed Android malware and WhatsApp exploits to spy on reformist politicians within the country. The Android malware, known as LittleLooter, was especially sophisticated and was able to record almost all actions taken on a compromised device.	Charming Kitten, Phosphorous	\N	https://cyware.com/news/iranian-apt-itg18-targets-reformists-within-the-country-cc149c88 | https://securityintelligence.com/posts/itg18-operational-security-errors-plague-iranian-threat-group/	IRN
571	Targeting of Israeli entities	2021-08-10	As part of a broader espionage campaign spanning multiple countries, Chinese-linked APT UNC215 inserted malware into Israeli government computers to extract data	UNC215	\N	https://www.mandiant.com/resources/unc215-chinese-espionage-campaign-in-israel | https://www.haaretz.com/israel-news/tech-news/chinese-cyberattack-targeted-dozens-of-israeli-public-and-private-organizations-1.10102531	CHN
572	Targeting of Air India	2021-08-12	While investigating a breach of Air India's data systems, cybersecurity researchers stumbled on a previously undetected intrusion into Air India's systems likely carried out by Chinese threat actors.	APT 41, Barium, TA415	\N	https://blog.group-ib.com/colunmtk_apt41	CHN
573	Targeting of manufacturing groups across Asia	2021-08-12	The Pakistani-linked APT Aggah launched a spear-phishing campaign in early 2021 that targeted manufacturing firms in Taiwan and South Korea, as well as other countries.	Aggah, Gorgon Group	\N	https://www.anomali.com/blog/aggah-using-compromised-websites-to-target-businesses-across-asia-including-taiwan-manufacturing-industry | https://threatpost.com/aggah-wordpress-spearphishing/168657/?web_view=true	PAK
574	Targeting of Slovakian government agencies	2021-08-13	Nobelium launched spear-phishing attacks against Slovakian diplomats by posing as the Slovak National Security Authority.	Nobelium, APT 29	\N	https://www.istrosec.com/blog/apt-sk-cobalt/ | https://therecord.media/russian-cyberspies-targeted-slovak-government-for-months/?web_view=true	RUS
575	Targeting of Israeli software supply chain	2021-08-18	An Iranian threat actor is believed to be responsible for using fake job offers to gain access to the email systems of major Israeli software companies. After gaining access to a system, the threat actor would install a backdoor to gain further information from the company's system or to launch phishing attacks.	Siamesekitten, Lyceum	\N	https://www.clearskysec.com/wp-content/uploads/2021/08/Siamesekitten.pdf	IRN
576	Siamesekitten	2021-08-18	Siamesekitten was first detected using fake job postings and applications to phish software engineers in Israel. The attacker's goal appeared to be to escalate access once it had compromised the initial networks and to launch phishing attacks against other individuals and organizations. The malware toolkit used in Siamesekitten's attacks is gearedÂ towards reconnaissance.	Also known asÂ Lyceum. The group has also been connected to OilRig.	\N	https://www.clearskysec.com/wp-content/uploads/2021/08/Siamesekitten.pdf	IRN
577	Watering-hole attack on popular North Korean news site	2021-08-18	North Korea launched watering-hole attacks from popular anti-North Korea website the Daily NK.	APT 37, ScarCruft, Stardust Chollima	\N	https://securelist.com/scarcruft-surveilling-north-korean-defectors-and-human-rights-activists/105074/ | https://thehackernews.com/2021/11/new-chinotto-spyware-targets-north.html	PRK
578	Targeting of U.S. computer retail business	2021-08-24	Winnti Umbrella was found to have repurposed a backdoor, known as Crosswalk, to infiltrate the systems of a computer retailer in the United States.	Winnti Umbrella, SparklingGoblin	\N	https://www.welivesecurity.com/2021/08/24/sidewalk-may-be-as-dangerous-as-crosswalk/ | https://thehackernews.com/2021/08/new-sidewalk-backdoor-targets-us-based.html?web_view=true	CHN
579	Targeting of Microsoft Exchange and MySQL servers	2021-09-09	A Chinese threat actor that had been launching attacks using the novel backdoor technique SideWalk for several months is associated with the Chinese threat actor Winnti Umbrella. The attacks targeted businesses and academic institutions in the United States.	Winnti Umbrella, Grayfly	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/grayfly-china-sidewalk-malware | https://threatpost.com/sidewalk-backdoor-china-espionage-grayfly/169310/?web_view=true | https://threatpost.com/sparklinggoblin-apt/168928/	CHN
580	Targeting of Indonesian intelligence agencies	2021-09-10	A Chinese threat actor had access to servers used to store Indonesian intelligence records for at least five months in the spring and summer of 2021.	Mustang Panda, Bronze President	Denial   https://www.securityweek.com/indonesia-says-no-evidence-alleged-chinese-intel-hack?web_view=true	https://therecord.media/indonesian-intelligence-agency-compromised-in-suspected-chinese-hack/ | https://www.infosecurity-magazine.com/news/mustang-panda-compromises/ | https://www.securityweek.com/indonesia-says-no-evidence-alleged-chinese-intel-hack?web_view=true	CHN
581	Targeting of Indian media organizations	2021-09-21	A Chinese threat actor was found using phishing attacks to gain access to the systems of several Indian media groups.	TAG-28	\N	https://go.recordedfuture.com/hubfs/reports/cta-2021-0921.pdf	CHN
582	Targeting of Afghan telecommunication firm Roshan	2021-09-28	An email server controlled by the Afghan telecommunication company Roshan was targeted by a Chinese threat actor since at least July 2020. RedFoxTrot was also identified targeting other unnamed Afghan telecommunication companies during the same period.	RedFoxTrot	\N	https://www.recordedfuture.com/chinese-APT-groups-target-afghan-telecommunications-firm/?__hstc=156209188.bb009bd700ffdb42f1bd71351aa875c2.1628778103997.1632758893662.1632844704571.22&__hssc=156209188.1.1632844704571&__hsfp=4085325968	CHN
583	Calypso	2021-09-28	Calypso has been observed targeting government agencies worldwide since 2016, including institutions in Brazil, Indonesia, Russia, Thailand, and Turkey. The group was also implicated in a breach of Afghan telecommunication company Roshan.	\N	\N	https://www.ptsecurity.com/ww-en/analytics/calypso-apt-2019/	CHN
584	Targeting of major aerospace companies in the United States, Russia, Europe, and the Middle East	2021-10-06	An Iranian-linked threat actor dubbed MalKamak used a remote access Trojan (RAT) known as ShellClient to target aerospace and telecommunication companies. The RAT employed had been in development since at least 2018 and piggybacked off of Dropbox servers.	MalKamak	\N	https://www.cybereason.com/blog/research/operation-ghostshell-novel-rat-targets-global-aerospace-and-telecoms-firms	IRN
585	MalKamak	2021-10-06	MalKamak was first discovered conducting a long-term espionage campaign against aerospace and telecommunication companies using Dropbox servers to stealthily exfiltrate data.Â	\N	\N	https://www.cybereason.com/blog/operation-ghostshell-novel-rat-targets-global-aerospace-and-telecoms-firms	IRN
586	Targeting of various industries through Gmail compromises	2021-10-07	APT28 was detected conducting a wide-ranging phishing attack against more than fourteen thousand Gmail users who work as activists, journalists, and national security officials.Â	APT 28	\N	https://therecord.media/google-notifies-14000-gmail-users-of-targeted-apt28-attacks/	RUS
587	IronHusky	2021-10-12	IronHusky was detected using a Windows zero-day to launch a remote access Trojan dubbed MysterySnail.Â  Command and control infrastructure IronHusky use has been active since at least 2012.	MysterySnail	\N	https://securelist.com/mysterysnail-attacks-with-windows-zero-day/104509/ | https://www.csoonline.com/article/3637068/chinese-apt-group-ironhusky-exploits-zero-day-windows-server-privilege-escalation.html	CHN
588	Targeting of REvil	2021-10-18	The FBI, U.S. Cyber Command, and allied governments took down the Tor servers of the ransomware gang REvil.	NSA, U.S. Cyber Command, FBI, and partner agencies in several unknown countries.Â	\N	https://www.reuters.com/technology/exclusive-governments-turn-tables-ransomware-gang-revil-by-pushing-it-offline-2021-10-21/	USA
589	Targeting of South Korean think tank	2021-10-26	Using an unusual route to gain access to civil society and government groups, North Korean hackers accessed the servers of a South Korean think tank by compromising a Latvian company providing third-party services.Â	Lazarus GroupÂ	\N	https://securelist.com/apt-trends-report-q3-2021/104708/ | https://www.cpomagazine.com/cyber-security/north-korean-lazarus-hacking-group-leverages-supply-chain-attacks-to-distribute-malware-for-cyber-espionage/	PRK
590	Targeting of U.S. and Australian critical infrastructure	2021-11-17	Iranian hackers have been penetrating networks in both the United States and Australia with ransomware, either to disrupt critical infrastructure or turn a profit.Â	Believed to be the work of the Islamic Republic of Iran's government	\N	https://www.cisa.gov/uscert/ncas/alerts/aa21-321a | https://www.ft.com/content/22b323e0-b781-4eba-9d0b-dc62a0aad235	IRN
591	Targeting of U.S. newspaper chain	2021-11-18	Iranian hackers are accused of compromising a major U.S. newspaper before the 2020 election.Â	Emennet PasargadÂ	Sanctions   https://home.treasury.gov/news/press-releases/jy0494	https://home.treasury.gov/news/press-releases/jy0494	IRN
592	Emennet Pasargad	2021-11-18	An Iranian company hired by the Iranian government to interfere in U.S. elections. Emennet Pasargad has attacked voting-related websites and news outlets and distributed misinformation designed to undermine confidence in the U.S. electoral system.Â	Believed to be the work of the Iranian government. Also known as Holy Souls and Neptunium.	Sanctions   https://home.treasury.gov/news/press-releases/jy0494	https://www.ic3.gov/Media/News/2022/220126.pdf	IRN
593	Targeting of Chinese cybersecurity researchers.	2021-11-22	The North Korean cyber gang Lazarus Group was accused of attempting to breach Chinese cyber espionage groups' systems in 2020 in an effort to exploit zero-days and other vulnerabilities. The effort is likely related to an earlier North Korean attempt to attack cybersecurity researchers in the United States and Eastern Europe.Â	Lazarus Group	\N	https://www.thedailybeast.com/north-korean-hackers-caught-snooping-on-chinas-cyber-squad	PRK
594	Targeting of North Korean defectors and South Korean journalists	2021-11-29	North Korea conducted a spear-phishing campaign against North Korean defectors and South Korean journalists.Â	APT37	\N	https://securelist.com/scarcruft-surveilling-north-korean-defectors-and-human-rights-activists/105074/ | https://thehackernews.com/2021/11/new-chinotto-spyware-targets-north.html?web_view=true	\N
595	Targeting of South Korean company recruiters	2021-11-30	Hackers from the North Korean Lazarus Group sent malware disguised as job openings at Samsung to engineers. These attacks followed a methodology similar to that of a July 2021 Lazarus Group campaign against engineering firms in South Korea.Â	Lazarus Group	\N	https://services.google.com/fh/files/misc/gcat_threathorizons_full_nov2021.pdf | https://therecord.media/north-korean-hackers-posed-as-samsung-recruiters-to-target-security-researchers/	PRK
596	Targeting of French public organizations	2021-12-07	Nobelium, a Russian threat actor, is believed to have compromised the servers of several French organizations as early as February 2021 to launch spear-phishing attacks against foreign organizations.Â	The Dukes	\N	https://securityaffairs.co/wordpress/125342/apt/nobelium-targets-french-orgs.html?web_view=true | https://www.cert.ssi.gouv.fr/cti/CERTFR-2021-CTI-010/	RUS
597	Targeting of telecommunication companies in Asia and the Middle East	2021-12-14	Iran launched an espionage campaign directed against telecommunication companies throughout Asia and the Middle East. The attacks could have been aimed at inserting malware into the supply chain, although the exact purpose is unclear.Â	MuddyWater	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/espionage-campaign-telecoms-asia-middle-east | https://threatpost.com/seedworm-attackers-telcos-asia-middle-east/176992/?web_view=true	IRN
598	Targeting of Asian airline	2021-12-15	An Iranian threat actor was found using a backdoor against an Asian airline in the summer of 2021. The attackers used Slack as the command and control hub for the backdoor they had inserted, the first observation of the use of the workplace messaging application in such a way by a state-sponsored actor.Â	MuddyWater	\N	https://www.forbes.com/sites/thomasbrewster/2021/12/15/iran-backed-hackers-use-slack-for-cyber-espionage/?utm_campaign=wp_the_cybersecurity_202&utm_medium=email&utm_source=newsletter&wpisrc=nl_cybersecurity202&sh=911b48470424 | https://www.zdnet.com/article/suspected-iranian-hackers-target-airline-with-new-backdoor/	IRN
600	Targeting of the United Nations' human rights investigator in Yemen	2021-12-20	Saudi Arabia was accused of using Pegasus spyware to break into the mobile phone of Kamel Jendoubi, the lead investigator for the United Nations examining allegations of war crimes in Yemenâ€™s ongoing civil war.Â	Believed to be the work of the Saudi Arabian government.	\N	https://www.theguardian.com/world/2021/dec/20/un-backed-investigator-into-possible-yemen-war-crimes-targeted-by-spyware	SAU
601	Targeting of Jamal Khashoggi's wife, Hanan Elatr	2021-12-21	The widow of Saudi dissident Jamal Khashoggi, who was assassinated by the Saudi Arabian government in 2018, was targeted by the NSO Group's Pegasus malware at the request of the United Arab Emirates. The malware was allegedly installed while Elatr was detained at the Dubai airport.Â	Believed to be the work of the Saudi Arabian government.	\N	https://www.washingtonpost.com/nation/interactive/2021/hanan-elatr-phone-pegasus/ | https://www.theverge.com/2021/12/21/22848485/pegasus-spyware-jamal-khashoggi-murder-nso-hanan-elatr-new-analysis	ARE
602	Targeting of Afghan government and military	2021-12-22	A Pakistani threat actor launched a series of spear-phishing attacks against the Afghan government. The attackers stole personal information from high-level diplomats and military officials, including names, email addresses, and diplomatic visa forms.Â	APT 36	\N	https://about.fb.com/news/2021/11/taking-action-against-hackers-in-pakistan-and-syria/ | https://cyware.com/news/sidecopy-apt-targets-indian-and-afghan-governments-16b376a5	PAK
603	Targeting of Polish dissidents with Pegasus spyware	2021-12-23	The Polish government is accused of installing the NSO Group's Pegasus spyware onto the mobile phones of several opposition politicians. Senator Krzysztof Brezja, one of the most prominent victims of the attack, has accused the government of using stolen text messages in attack advertisements directed against him in the 2019 presidential race.Â	Believed to be the work of the Polish government.	\N	https://apnews.com/article/technology-business-middle-east-elections-europe-c16b2b811e482db8fbc0bbc37c00c5ab	\N
604	Targeting of Japanese corporations	2021-12-28	Japanese corporations were targeted in a spear-phishing campaign launched by a Chinese threat actor. The campaign is likely focused on acquiring trade secrets from targeted companies.Â	BlackTech	\N	https://insight-jp.nttsecurity.com/post/102hf3q/flagpro-the-new-malware-used-by-blacktech	\N
605	Targeting of Russian diplomats in Asia	2022-01-03	The North Korean threat actor Konni launched a spear-phishing campaign against Russian diplomats in Indonesia. Konni spoofed the email address of the Russian embassy in Serbia to send a fake celebratory email that downloaded a remote access trojan once opened.Â	Konni Group	\N	https://cluster25.io/2022/01/03/konni-targets-the-russian-diplomatic-sector/ | https://therecord.media/north-korean-hackers-attack-russian-diplomats-using-new-year-greetings/	PRK
606	Targeting of Pakistani research institutions	2022-01-07	An Indian threat actor was found using spear-phishing attacks against Pakistani targets, including the Ministry of Defense and several major research universities in the country. The threat actor had infected its own systems with the remote access trojan deployed in the attacks. This oversight allowed cybersecurity researchers to use the functions of the trojan to spy on the threat actor and understand its attack schemes and networks.Â	Patchwork	\N	https://blog.malwarebytes.com/threat-intelligence/2022/01/patchwork-apt-caught-in-its-own-web/ | https://www.bleepingcomputer.com/news/security/oops-cyberspies-infect-themselves-with-their-own-malware/	IND
607	Targeting of journalists in El Salvador	2022-01-12	The Salvadoran government used NSO Group's Pegasus spyware to break into the phones of more than thirty five people. Among those targeted were at least twenty reporters investigating the government's ongoing negotiations with the criminal gang MS-13.Â	Believed to be the work of El Salvador's government.	\N	https://citizenlab.ca/2022/01/project-torogoz-extensive-hacking-media-civil-society-el-salvador-pegasus-spyware/	\N
608	Targeting of cryptocurrency start-ups	2022-01-15	BlueNoroff, an offshoot of the North Korean threat actor Lazarus Group, mounted a long-running campaign against cryptocurrency firms and exchanges in a bid to steal cryptocurrency.Â Â	Lazarus Group	\N	https://securelist.com/the-bluenoroff-cryptocurrency-hunt-is-still-on/105488/ | https://www.kaspersky.com/about/press-releases/2022_snatch-that-crypto-bluenoroff-threat-actor-drains-cryptocurrency-startups-accounts	PRK
609	Targeting of Ukrainian government and information technology (IT) sector systems with WhisperGate malware	2022-01-15	The Russian Armyâ€™s Main Intelligence Directorate (the GRU) used WhisperGate wiper malware on Ukrainian systems on January 13, 2022. The wiper masqueraded as ransomware, offering victims the chance to decrypt their data for a fee, while in reality, the malware wiped the system. The wiper was found on systems throughout Ukraine, including the foreign ministry and networks used by the Ukrainian cabinet.	Nodaria	Unknown	https://www.microsoft.com/security/blog/2022/01/15/destructive-malware-targeting-ukrainian-organizations/ | https://query.prod.cms.rt.microsoft.com/cms/api/am/binary/RE4Vwwd	RUS
610	Targeting of Ukrainian government websites	2022-01-16	The Ukrainian government accused Russia of defacing several government websites. Ukraine claimed that the cyberattack was intended as a false flag, as it utilized malware from an external ransomware group in an attempt to obfuscate attribution. The move came as Ukraine and Russia were locked in a state of heightened conflict, with the Ukrainian government accusing Russia of mounting a far larger campaign to place wipers on Ukrainian government systems that could be activated in the event of an invasion.Â	UNC1151Â	\N	https://www.reuters.com/world/europe/exclusive-ukraine-suspects-group-linked-belarus-intelligence-over-cyberattack-2022-01-15/ | https://www.microsoft.com/security/blog/2022/01/15/destructive-malware-targeting-ukrainian-organizations/ | https://therecord.media/ukrainian-government-calls-out-false-flag-operation-in-recent-data-wiping-attack/	BLR
611	Earth Lusca	2022-01-17	Earth Lusca is a threat actor that targets organizations of interest to the Chinese government, including academic institutions, telecommunication companies, religious organizations, and other civil society groups. Earth Lusca's tools closely resemble those used by Winnti Umbrella, but the group appears to operate separately from Winnti. Earth Lusca has also been observed targeting cryptocurrency payment platforms and cryptocurrency exchanges in what are likely financially motivated attacks.Â	\N	\N	https://www.trendmicro.com/en_id/research/22/a/earth-lusca-sophisticated-infrastructure-varied-tools-and-techni.html | https://www.trendmicro.com/content/dam/trendmicro/global/en/research/22/a/earth-lusca-employs-sophisticated-infrastructure-varied-tools-and-techniques/technical-brief-delving-deep-an-analysis-of-earth-lusca-operations.pdf	CHN
612	Targeting of transportation companies via UEFI firmware implant	2022-01-20	The Winnti group is suspected of deploying an advanced Unified Extensible Firmware Interface (UEFI) implant, dubbed Moonbounce, to the systems of a transportation company. Moonbounce is highly targeted and was likely created to access the networks of a small number of institutions and companies.Â	Winnti Umbrella	\N	https://media.kasperskycontenthub.com/wp-content/uploads/sites/43/2022/01/19115831/MoonBounce_technical-details_eng.pdf	CHN
613	Targeting of Israeli activist	2022-01-20	The Israeli government used the NSO Group's spyware tool Pegasus to spy on an Israeli activist. The authorities allegedly catalogued his activity on a dating site for use as future leverage.Â	Believed to be the work of Israel's government.	Denial   https://www.calcalistech.com/ctech/articles/0%2C7340%2CL-3927606%2C00.html	https://www.calcalistech.com/ctech/articles/0%2C7340%2CL-3927606%2C00.html	ISR
614	Targeting of Middle Eastern government institutions in phishing campaign	2022-01-20	The Palestinian threat actor Molerats launched a spear-phishing attack by sending malicious documents to government departments across the Middle East. The documents were ostensibly an analysis of the conflict between Israel and Palestine.Â Â	Believed to be the work of Hamas.	\N	https://www.zscaler.com/blogs/security-research/new-espionage-attack-molerats-apt-targeting-users-middle-east?web_view=true	\N
615	Targeting of dissidents and opposition political candidates in Ghana	2022-01-20	The Israeli spyware firm NSO Group sold Pegasus spyware to the government of Ghana, which used the tools to spy on political opponents and dissidents. Ghana's intelligence agency launched an investigation into the spyware allegations. NSO Group has claimed that although Ghana bought the spyware, it was never actually used in the country.Â	Believed to be the work of Ghana's government	Denial   https://www.haaretz.com/israel-news/tech-news/nso-ghana-op-exposed-never-before-seen-pegasus-spyware-footage-workers-passports-1.10553725	https://www.haaretz.com/israel-news/tech-news/2022-01-20/ty-article/nso-ghana-op-exposed-never-before-seen-pegasus-spyware-footage-workers-passports/0000017f-f1fb-df98-a5ff-f3ffb9a20000	\N
616	Targeting of local Israeli officials	2022-01-23	The signals intelligence unit of the Israeli police is suspected of using Pegasus spyware to surveil local officials and their families in Israel. The warrantless surveillance conducted with Pegasus was used to inform later prosecutions for bribery, some of which were dismissed in court for lack of evidence. The police attempted to cover up evidence that they had used Pegasus in the investigations.Â	Believed to be the work of Israel's government	Unknown	https://www.calcalistech.com/ctech/articles/0%2C7340%2CL-3927704%2C00.html	ISR
617	Targeting of German companies	2022-01-26	The Chinese group Emissary Panda installed malware inside the corporate networks of German companies. The actor may have attempted to steal business secrets and intellectual property, target customers, and use its access to the companiesâ€™ networks to conduct a supply chain attack.Â	Emissary Panda	Confirmation   https://www.verfassungsschutz.de/SharedDocs/kurzmeldungen/DE/2022/2022-01-26-cyberbrief.html	https://therecord.media/german-government-warns-of-apt27-activity-targeting-local-companies/ | https://www.verfassungsschutz.de/SharedDocs/kurzmeldungen/DE/2022/2022-01-26-cyberbrief.html	CHN
618	Targeting of German pharmaceutical and technology firms	2022-01-27	The Chinese group APT27 was detected launching attacks starting in 2021 against German companies. The attacks were primarily directed at technology and pharmaceutical firms. The group stole trade secrets and intellectual property and also aimed to use its access in certain companies to launch spear-phishing attacks against other targets.Â Â	Emissary Panda	\N	https://www.reuters.com/world/chinese-hackers-target-german-pharma-tech-firms-2022-01-26 | https://therecord.media/german-government-warns-of-apt27-activity-targeting-local-companies/	CHN
619	Targeting of Ukrainian organizations and Western government entity	2022-01-29	Russian threat actor Gamaredon used spear-phishing emails and malware to target Ukrainian emergency response, security, and aid distribution organizations. In addition, Gamaredon presumably targeted a Western government entity in Ukraine.Â Â	Gamaredon	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/shuckworm-gamaredon-espionage-ukraine | https://www.microsoft.com/security/blog/2022/02/04/actinium-targets-ukrainian-organizations/ | https://unit42.paloaltonetworks.com/gamaredon-primitive-bear-ukraine-update-2021/	RUS
620	Targeting of Turkish government organizations	2022-01-31	The Iranian threat actor MuddyWater sent malicious PDFs and Microsoft Office documents posing as the Turkish Health and Interior Ministries. The campaign targeted government entities including the Scientific and Technological Research Council of Turkey (TUBITAK).Â	MuddyWater	\N	https://blog.talosintelligence.com/2022/01/iranian-apt-muddywater-targets-turkey.html?web_view=true	IRN
621	Antlion	2022-02-02	Antlion is a Chinese threat actor suspected of targeting organizations in Taiwan using custom backdoors to deploy both custom and off-the-shelf malware. Antlion has conducted extended espionage campaigns against private sector companies.Â	\N	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/china-apt-antlion-taiwan-financial-attacks	\N
622	Targeting of Palestinian entities and activists	2022-02-02	The Hamas-linked threat actor APT-C-23 used malware embedded in politically themed decoy files and documents to install backdoors on the systems of targeted Palestinian individuals and organizations.Â Â	APT-C-23	\N	https://www.cyberscoop.com/palestinian-targeted-arid-viper-hamas/ | https://blog.talosintelligence.com/2022/02/arid-viper-targets-palestine.html	\N
623	Targeting of journalists at News Corp	2022-02-04	A Chinese threat actor hacked the email accounts of journalists employed at American media company News Corp. The attackers aimed to uncover journalistsâ€™ sources, as well as drafts of upcoming articles. No consumer or financial data was compromised.Â	Believed to be the work of China's government.	\N	https://www.nytimes.com/2022/02/04/business/media/news-corp-email-hack.html	CHN
624	Targeting of Middle Eastern governments, foreign policy think tanks, and a state-affiliated airline	2022-02-08	The Palestinian threat actor Molerats targeted Middle Eastern governments, foreign policy think tanks, and a state-affiliated airline with spear-phishing emails containing a remote access Trojan. To avoid detection, Molerats used geofencing and URL redirects to legitimate sites. The hackers masqueraded as the site Quora and also created target-specific lures that it delivered to organizations in the form of Dropbox and WordPress URLs.Â	Believed to be the work of Palestine's government	\N	https://www.proofpoint.com/us/blog/threat-insight/ugg-boots-4-sale-tale-palestinian-aligned-espionage	\N
625	Targeting of the International Atomic Energy Agency and South Korean defense contractor	2022-02-08	The North Korean threat actor Kimsuky used spear-phishing techniques to masquerade as websites and applications to get victims to input their credentials. The victims included a security officer at the International Atomic Energy Agency.Â	Kimsuky	\N	https://asia.nikkei.com/Spotlight/N-Korea-at-crossroads/North-Korea-targeted-IAEA-in-cyberattacks-draft-U.N.-report	PRK
650	Targeting of Hungary's foreign ministry networks	2022-03-29	Hackers from the Russian Federal Security Service (FSB) and military intelligence agency, GRU, conducted a lengthy espionage campaign targeting Hungaryâ€™s foreign ministry networks. The initial infection was delivered via attachments in phishing emails and spread through the internal network, compromising more than 150 sites of more than 90 Hungarian foreign missions.â€¯Â	Believed to be the work of Russia's government	\N	https://www.direkt36.hu/en/putyin-hekkerei-is-latjak-a-magyar-kulugy-titkait-az-orban-kormany-evek-ota-nem-birja-elharitani-oket/	RUS
626	ModifiedElephant	2022-02-09	ModifiedElephant is a threat actor that has targeted activists, human rights defenders, journalists, academics, and law professionals in India for at least the past ten years. It primarily targets victims with remote access Trojans delivered through spear-phishing emails containing malicious file attachments. ModifiedElephant planted incriminating digital evidence used by Indian authorities to convict at least one activist of terrorism.Â	\N	\N	https://www.sentinelone.com/labs/modifiedelephant-apt-and-a-decade-of-fabricating-evidence/ | https://www.washingtonpost.com/world/2022/02/10/bhima-koregaon-india-sentinelone/	IND
627	Targeting of Australian media outlet	2022-02-10	Chinese hackers exploited the Log4Shell vulnerability in order to enter the systems of an Australian media outlet and access passwords and data.Â	Believed to be the work of China's government	\N	https://www.abc.net.au/radionational/programs/breakfast/china-allegedly-hacked-australian-media-outlet/13748612	CHN
628	Targeting of American defense contractors	2022-02-16	For at least two years spanning from January 2020 through February 2022, Russian state-sponsored threat actors targeted American cleared defense contractors (CDCs) to acquire and exfiltrate sensitive data and export-controlled technology. These CDCs were contracted by the Department of Defense (DoD) and the U.S. Intelligence Community in areas including command and control, intelligence, surveillance, and weapon development. Threat actors used brute force techniques to collect credentials and sent spear-phishing emails embedded with malicious links.Â	Believed to be the work of Russia's government	Confirmation   https://www.cisa.gov/uscert/ncas/alerts/aa22-047a	https://www.cisa.gov/uscert/ncas/alerts/aa22-047a	RUS
629	Targeting of Ukrainian banks and defense ministry	2022-02-16	Russia targeted the Ukrainian defense ministry website and multiple banks with a DDoS attack, taking their sites offline and halting ATM service in some cases. Ukraine, the United States, and the United Kingdom attributed the attack to Russia, which denied the accusations.Â	Believed to be the work of Russia's government	Confirmation   https://www.reuters.com/technology/recent-ukraine-outage-caused-by-modest-cyberattack-data-shows-2022-02-17/	https://www.reuters.com/technology/recent-ukraine-outage-caused-by-modest-cyberattack-data-shows-2022-02-17/ | https://www.rferl.org/a/us-blames-russia-cyberattack-ukraine/31710689.html | https://www.gov.uk/government/news/uk-assess-russian-involvement-in-cyber-attacks-on-ukraine	RUS
630	Targeting of Bahraini activists with Pegasus spyware	2022-02-18	The Bahraini government used NSO Groupâ€™s Pegasus spyware to surveil the iPhones of at least three Bahraini activists. The NSO Group denied knowledge of the abuse.Â	Believed to be the work of Bahrain's government	\N	https://citizenlab.ca/2022/02/bahraini-activists-hacked-with-pegasus/	\N
631	Targeting of VMWare Horizon servers with Log4Shell vulnerability	2022-02-18	The Iranian threat actor APT 35 leveraged the Log4Shell vulnerability to run malicious PowerShell commands, deploy backdoors, steal credentials, and move laterally through systems.Â Â	APT 35	\N	https://www.sentinelone.com/labs/log4j2-in-the-wild-iranian-aligned-threat-actor-tunnelvision-actively-exploiting-vmware-horizon/ | https://www.bleepingcomputer.com/news/security/iranian-hackers-target-vmware-horizon-servers-with-log4j-exploits/	IRN
632	Targeting of Taiwanese financial institutions	2022-02-21	The Chinese threat actor APT10 used a vulnerability in a web interface to install a version of theâ€¯Quasar remote access Trojan. The attack was initially overlooked because of the focus on a credential stuffing attack, where hackers use mass amounts of previously stolen information to try to break into a system,Â seemingly conducted by APT10 to secure access to trading accounts and make transactions on the Hong Kong stock market. The credential stuffing was used by APT10 as a smokescreen for its larger operation.Â	APT 10	\N	https://medium.com/cycraft/china-implicated-in-prolonged-supply-chain-attack-targeting-taiwan-financial-sector-264b6a1c3525 | https://therecord.media/chinese-hackers-linked-to-months-long-attack-on-taiwanese-financial-sector/	CHN
633	Targeting of Latvian, Lithuanian, and Ukrainian computer systems	2022-02-23	Russian threat actors targeted computer systems in Latvia, Lithuania, and Ukraine with a wiper dubbed HermeticWiper. The malware was aimed at Windows devices, corrupting systemsâ€™ master boot records, displaying signs of ransomware as a decoy, and destroying stored data. This followed another wiper attack aimed at Ukraine in January.Â	Sandworm	\N	https://www.cisa.gov/uscert/ncas/alerts/aa22-057a | https://www.sentinelone.com/labs/hermetic-wiper-ukraine-under-attack/ | https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/ukraine-wiper-malware-russia	RUS
634	Targeting of Ukrainian, Latvian, and Lithuanian computer systems	2022-02-23	Russian threat actors targeted computer systems in Ukraine, Latvia, and Lithuania with a HermeticWiper malware attack. The malware was aimed at Windows devices, corrupting systemsâ€™ master boot records, displaying signs of ransomware as a decoy, and destroying stored data.	Sandworm	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/ukraine-wiper-malware-russia | https://query.prod.cms.rt.microsoft.com/cms/api/am/binary/RE4Vwwd	RUS
635	Targeting of Ukrainian and Polish military personnel	2022-02-25	Belarusian threat actor UNC1151 targeted the private email addresses of Ukrainian soldiers in a phishing attack. UNC1151 hacked the email accounts of military personnel and then leveraged the compromised address books to send further malicious emails, many of which were sent to Polish military personnel.Â	UNC1151	Confirmation   https://www.reuters.com/world/europe/ukraine-says-its-military-is-being-targeted-by-belarusian-hackers-2022-02-25/	https://blog.google/threat-analysis-group/update-threat-landscape-ukraine/ | https://therecord.media/ukraine-says-belarusian-hackers-are-targeting-its-military-personnel/	\N
636	Targeting of Moscow Stock Exchange and Sberbank websites	2022-02-28	Hackers from Ukraineâ€™s IT Army targeted the websites of the Moscow Stock Exchange and Russian lender Sberbank with a DDoS attack. The incident was planned and conducted through posts on Telegram channels and other social media directing thousands of members to attack specified targets.Â	Ukrainian IT Army	\N	https://www.forbes.com/sites/thomasbrewster/2022/02/28/moscow-exchange-and-sberbank-websites-knocked-offline-was-ukraines-cyber-army-responsible/?sh=f88a24477cae | https://www.wsj.com/articles/volunteer-hackers-join-ukraines-fight-against-russia-11646082782 | https://www.kmu.gov.ua/en/news/mincifri-it-armiya-blokuye-rosijski-sajti-za-dekilka-hvilin-golovni-peremogi-ukrayini-na-kiberfronti	UKR
649	Targeting of Hungarian Foreign Ministry networks	2022-03-29	The Federal Security Service and the Russian military intelligence agency have conducted cyberattacks against the Hungarian Foreign Ministry since at least 2012 to retrieve critical information Hungaryâ€™s diplomatic relations with the North Atlantic Treaty Organization and the European Union (EU).	Believed to be the work of the government of the Russian Federation.	Confirmation   https://www.direkt36.hu/en/putyin-hekkerei-is-latjak-a-magyar-kulugy-titkait-az-orban-kormany-evek-ota-nem-birja-elharitani-oket/	https://www.direkt36.hu/en/putyin-hekkerei-is-latjak-a-magyar-kulugy-titkait-az-orban-kormany-evek-ota-nem-birja-elharitani-oket/	RUS
637	Ukrainian IT Army	2022-02-28	The Ukrainian IT Army is a threat actor comprised of international and Ukrainian volunteer hackers working in collaboration with officials from Ukraine's defense ministry to target Russian infrastructure and websites. The IT Army is organized through a Telegram channel where new Russian targets are listed for volunteers to attack.Â	\N	\N	https://www.kmu.gov.ua/en/news/mincifri-it-armiya-blokuye-rosijski-sajti-za-dekilka-hvilin-golovni-peremogi-ukrayini-na-kiberfronti | https://www.reuters.com/technology/ukrainian-cyber-resistance-group-targets-russian-power-grid-railways-2022-03-01/ | https://www.forbes.com/sites/thomasbrewster/2022/02/28/moscow-exchange-and-sberbank-websites-knocked-offline-was-ukraines-cyber-army-responsible/?sh=39701bf77cae	UKR
638	Targeting of Viasat's satellite broadband service	2022-03-05	The Russian military intelligence agency, known as GRU, targeted the internet provider Viasatâ€™s satellite modems with a wiper that caused widespread communication outagesâ€¯throughout Ukraine on February 24, the same day Russian forces invaded the country.Â  The attack caused a loss in military communications at the start of the war and affected other government services. The outage also affected thousands of Viasat customers across Eastern and Central Europe.Â	Believed to be the work of Russia's government	\N	https://web.archive.org/web/20220330125237/https://www.viasat.com/about/newsroom/blog/ka-sat-network-cyber-attack-overview/ | https://www.washingtonpost.com/national-security/2022/03/24/russian-military-behind-hack-satellite-communication-devices-ukraine-wars-outset-us-officials-say/ | https://www.state.gov/attribution-of-russias-malicious-cyber-activity-against-ukraine/	RUS
639	Targeting of European diplomatic entities, research entities, and internet service providers	2022-03-07	The Chinese-linked threat actor Mustang Panda targeted European diplomatic entities with malicious files containing geopolitical themes, including a file titled â€œSituation at the EU borders with Ukraine.zip.â€ The hackers used a European diplomatâ€™s compromised email address to send the malware-laced emails to other countriesâ€™ diplomatic offices.Â	Mustang Panda	\N	https://www.welivesecurity.com/2022/03/23/mustang-panda-hodur-old-tricks-new-korplug-variant/ | https://www.proofpoint.com/us/blog/threat-insight/good-bad-and-web-bug-ta416-increases-operational-tempo-against-european | https://blog.google/threat-analysis-group/update-threat-landscape-ukraine/	CHN
640	Targeting of Ukrainian state entities	2022-03-07	The Belarusian threat actor UNC1151 targeted multiple Ukrainian government agencies with a backdoor called MicroBackdoor. The malwareâ€¯was delivered via phishing emails that included a bait image and files containing malicious code. The backdoor and loader were created in January 2022, before Russiaâ€™s invasion of Ukraine.Â Â	UNC1151	\N	https://cert.gov.ua/article/37626	BLR
641	Targeting of American state governments' networks	2022-03-08	The Chinese cyber threat group APT41 conducted an extended campaign targeting the networks of at least six U.S. state governments. For over a year, APT41 exploited internet-facing web applications and leveraged a zero-day vulnerability in the USAHerds application used by many state governments, gaining access to the broader networks of state governments.Â	APT 41	\N	https://www.mandiant.com/resources/apt41-us-state-governments	CHN
642	Targeting   of entities   in Turkey   and the   Arabian   Peninsula	2022-03-10	MuddyWaterÂ conducted aÂ campaignÂ targeting entities in Turkey and theÂ ArabianÂ Peninsula withÂ maliciousÂ filesâ€¯used toÂ deliver a remoteÂ access TrojanÂ called SloughRATÂ to victimâ€™sÂ computers.Â These attacks,Â though distinct,Â are related to theÂ January 2022Â MuddyWaterÂ campaignÂ targeting theÂ TurkishÂ government,Â leading expertsÂ to conclude thatÂ this Iranian APTÂ is comprised of multiple teamsÂ operatingÂ independently.Â	MuddyWater	\N	https://blog.talosintelligence.com/2022/03/iranian-supergroup-muddywater.html	IRN
643	Targeting of Ukrainian organizations with CaddyWiper	2022-03-15	Sandworm targeted Ukrainian organizations with CaddyWiper malware, destroying user data hosted on several dozen systems. Evidence suggests Sandworm infiltrated the targetsâ€™ networks before installing the wiper.	Sandworm	\N	https://query.prod.cms.rt.microsoft.com/cms/api/am/binary/RE4Vwwd | https://www.welivesecurity.com/2022/03/15/caddywiper-new-wiper-malware-discovered-ukraine/	RUS
644	Targeting of Asus routers	2022-03-17	Sandworm targeted WatchGuard and ASUS routers with Cyclops Blink malware, an advanced modular botnet. The malware gives Sandworm access to data and files stored on compromised networks. The malware affects devicesâ€¯that do not belong to critical organizations, suggesting that its purpose may be to build infrastructure for later attacks on high-value targets.Â	Sandworm	Criminal charges   https://www.justice.gov/opa/pr/justice-department-announces-court-authorized-disruption-botnet-controlled-russian-federation	https://www.trendmicro.com/en_us/research/22/c/cyclops-blink-sets-sights-on-asus-routers--.html | https://www.justice.gov/opa/pr/justice-department-announces-court-authorized-disruption-botnet-controlled-russian-federation	RUS
645	Targeting of Ukrainian state bodies	2022-03-18	Russian APTâ€¯InvisiMole, which has ties to Gamaredon, conducted a phishing campaign targeting Ukrainian organizations with the LoadEdge backdoor. The backdoor allowed Gamaredon to install surveillance software and other malware onto infected systems.Â	Gamaredon	Confirmation   https://cert.gov.ua/article/37829	https://cert.gov.ua/article/37829 | https://www.zdnet.com/article/ukraine-warns-of-invisimole-attacks-tied-to-state-sponsored-russian-hackers/#ftag=RSSbaffb68	RUS
646	Targeting of American news media and IT companies	2022-03-24	The Lazarus Group used a Google Chrome zero-day to target employees at American news media and IT companies. The Lazarus Group used phishing emails impersonating recruiters at Disney, Google, and Oracle with fake job opportunities, which included malicious links to spoofed Indeed and ZipRecruiter websites. An exploit kit hidden within the websites fingerprinted the target system and collected available client information.Â	Lazarus Group	\N	https://blog.google/threat-analysis-group/countering-threats-north-korea/ | https://www.cyberscoop.com/north-korea-hackers-google-dream-job/	PRK
647	Targeting of Ukrainian government officials	2022-03-24	The Chinese threat actor Scarab targeted Ukrainian government officials with lure documents used to load HeaderTip malware onto target systems. The lure documents mimic releases from the National Police of Ukraine.Â	Believed to be the work of China's government	\N	https://www.sentinelone.com/labs/chinese-threat-actor-scarab-targeting-ukraine/	CHN
648	Targeting of Ukrainian telecommunication company's internet service	2022-03-28	Russian hackers targeted Ukrainian telecommunication company Ukrtelecomâ€™s internet service, forcing users offline. Whether the malicious activity was a DDoS attack or a more sophisticated intrusion remains unclear. Service was restored fifteen hours after the initial compromise.Â	Believed to be the work of Russia's government	Confirmation   https://twitter.com/dsszzi/status/1508528209075257347	https://www.reuters.com/business/media-telecom/ukrainian-telecom-companys-internet-service-disrupted-by-powerful-cyberattack-2022-03-28/ | https://netblocks.org/reports/internet-disruptions-registered-as-russia-moves-in-on-ukraine-W80p4k8K	RUS
651	Targeting of Indian government and military officials	2022-03-29	The threat actor APT36 targeted Indian government and military organizations with three malicious implants, including CrimsonRAT. APT36 used fake domains that mimicked legitimate government, military, and defense organizations in order to deliver malicious payloads.â€¯Â	APT 36	\N	https://blog.talosintelligence.com/2022/03/transparent-tribe-new-campaign.html | https://thehackernews.com/2022/02/new-caprarat-android-malw	PAK
652	Targeting of Jordanian activists	2022-04-05	The devices of at least four Jordanian human rights activists, lawyers, and journalists were infected with NSO Groupâ€™s Pegasus spyware between August 2019 and December 2021. Two Pegasus operators involved in the incident, named Mansaf and BlackIris, are likely connected to agencies of the Jordanian government.	Believed to be the work of the Jordanian government	\N	https://citizenlab.ca/2022/04/peace-through-pegasus-jordanian-human-rights-defenders-and-journalists-hacked-with-pegasus-spyware/	\N
653	Targeting of government agencies in the European Union	2022-04-05	Russian threat actor Gamaredon targeted Ukrainian organizations in a phishing campaign. The hackers sent malicious emails with lures related to the Russia-Ukraine conflict, including attachments labeled â€œInformation on war criminals of the Russian Federationâ€ and â€œNecessary_military_assistance.â€ The emails contained malware which allowed Russian operators to conduct espionage.	Gamaredon	Confirmation   https://cert.gov.ua/article/39086	https://www.bleepingcomputer.com/news/security/ukraine-spots-russian-linked-armageddon-phishing-attacks/	RUS
654	Targeting of organizations in Asia, Europe, and North America	2022-04-05	Chinese threat actor APT 10 used a vulnerability in Microsoft Exchange to gain access to victimsâ€™ networks, where the attackers deployed a custom loader and the Sodamaster backdoor. APT 10 also used a custom loader to obtain credentials. The attackers spent up to nine months in victimsâ€™ networks.	APT 10	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/cicada-apt10-china-ngo-government-attacks	CHN
655	Targeting of Ukrainian organizations	2022-04-05	Russian threat actor Gamaredon targeted Ukrainian organizations in a phishing campaign. The hackers sent malicious emails with lures related to the Russia-Ukraine conflict, including attachments labeled â€œInformation on war criminals of the Russian Federationâ€ and â€œNecessary_military_assistance.â€ The emails contained malware that allowed Russian operators to conduct espionage.	Gamaredon	Confirmation   https://cert.gov.ua/article/39138	https://www.bleepingcomputer.com/news/security/ukraine-russian-armageddon-phishing-targets-eu-govt-agencies/	RUS
656	Targeting of the Indian power grid	2022-04-06	A Chinese state-sponsored threat actor targeted Indian power-grid organizations using ShadowPad malware. The actor intruded at least seven times into the networks of Indian State Load Despatch Centres, which oversee operations for grid control and electricity dispatch, particularly in North India. India claimed it had foiled the attack, while China denied it was behind the incident.	Believed to be the work of the Chinese government	Confirmation   https://www.thedefensepost.com/2022/04/08/india-chinese-cyber-attack/	https://www.cyberscoop.com/chinese-hackers-india-power-grid-recorded-future-red-echo/ | https://www.thedefensepost.com/2022/04/08/india-chinese-cyber-attack/	\N
657	Targeting of Israeli officials	2022-04-06	Hamas-linked actor APT-C-23 targeted Israelis with an espionage campaign to exfiltrate sensitive information from individuals working in law enforcement, the military, and emergency services. The attackers used fabricated Facebook profiles to lure targets to install trojanized direct message applications.	APT-C-23	\N	https://www.cybereason.com/blog/operation-bearded-barbie-apt-c-23-campaign-targeting-israeli-officials | https://www.bloomberg.com/news/articles/2022-04-06/hackers-posed-as-flirtatious-women-to-target-israeli-officials	\N
658	Targeting of Ukrainian institutions and U.S. and European foreign policy institutions and think tanks	2022-04-07	Russian threat actor APT 28 targeted Ukrainian media organizations, government institutions, and foreign policy think tanks in the United States and the European Union with attempts to establish access to victimsâ€™ systems, gain tactical information related to the invasion, and exfiltrate other sensitive information. Microsoft assumed control of seven of APT 28â€™s internet domains used in the attacks, redirecting site traffic to a sinkhole.	APT 28	\N	https://blogs.microsoft.com/on-the-issues/2022/04/07/cyberattacks-ukraine-strontium-russia/	RUS
659	Targeting of Ukrainian power stations	2022-04-12	Russian-linked Sandworm hackers targeted high-voltage electrical substations in Ukraine. The attackers used a novel variant of Industroyer malware, dubbed Industroyer2, which interacts with control systems that manage the flow of power. The hackers also deployed multiple strains of wiper malware as part of the attack.	Sandworm	Confirmation   https://cert.gov.ua/article/39518	https://www.welivesecurity.com/2022/04/12/industroyer2-industroyer-reloaded/	RUS
660	Targeting of telecommunication companies, internet service providers, and the data services sector	2022-04-12	Chinese threat actor Hafnium targeted an un-patched zero-day vulnerability in Zoho products to implant a web shell. Hafnium exploited the Windows Task Scheduler to execute hidden scheduled tasks, allowing the malware to avoid detection.	Hafnium	\N	https://www.microsoft.com/security/blog/2022/04/12/tarrask-malware-uses-scheduled-tasks-for-defense-evasion/	CHN
661	Targeting of South Korean chemical sector organizations	2022-04-14	In an extension of its Operation Dream Job campaign, North Koreaâ€™s Lazarus Group targeted individuals working at chemical sector organizations in South Korea. Lazarus used fake job-themed lures to bait victims into opening a malicious link and downloading malware used for cyber espionage.	Lazarus Group	Unknown	https://therecord.media/chemical-sector-targeted-by-north-korea-linked-hacking-group-researchers-say/ | https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/lazarus-dream-job-chemical	PRK
662	Targeting of Axie Infinityâ€™s Ronin Network	2022-04-14	The North Koreaâ€“linked Lazarus Group stole more than $600 million worth of cryptocurrency from the Axie Infinity video game. The hackers infiltrated Ronin Network, a decentralized finance platform used to earn and pay for in-game items with cryptocurrency. Lazarus then used a cryptocurrency mixer, Tornado Cash, to launder a portion of the stolen funds to avoid tracing and asset freezes. In response, the U.S. Treasuryâ€™s Office of Foreign Assets Control implemented sanctions against the Lazarus Group.	Lazarus Group	Sanctions   https://home.treasury.gov/policy-issues/financial-sanctions/recent-actions/20220414	https://therecord.media/us-agency-attributes-540-million-ronin-hack-to-north-korean-apt-group/ | https://home.treasury.gov/policy-issues/financial-sanctions/recent-actions/20220414	PRK
754	Targeting of users of Kakao	2023-01-13	Kimsuky, a North Korean threat actor, ran a phishing campaign that distributed fake login pages for the popular South Korean messaging app Kakao. Kimsuky likely aimed to steal victimsâ€™ passwords; whether the campaign specifically targeted any users is unclear.	Kimsuky	Unknown	https://blog.alyac.co.kr/5043	PRK
663	Targeting of Catalan separatists	2022-04-18	The devices of at least sixty-five pro-independence Catalans were targeted with Pegasus and Candiru spyware. Most of the incidents occurred between 2017 and 2020, amid rising tensions over Catalan separatism and the 2017 Catalan independence referendum. Analysts found evidence on the victimsâ€™ devices of â€œzero-clickâ€ exploits, which infect phones and computers even without users clicking on malicious links. Reports indicate Spainâ€™s intelligence service had prior court approval to use the spyware to target Catalan separatists.	Believed to be the work of the Spanish government	\N	https://www.timesofisrael.com/spain-got-judicial-approval-to-use-israeli-spyware-on-catalan-separatists-report/ | https://catalonia.citizenlab.ca/	ESP
664	Targeting of UK government officials	2022-04-18	A United Arab Emiratesâ€“sponsored operator targeted networks belonging to the UK prime ministerâ€™s office and the Foreign and Commonwealth Office with Pegasus spyware. Multiple intrusions occurred in both 2020 and 2021.	Believed to be the work of the United Arab Emirates government	\N	https://citizenlab.ca/2022/04/uk-government-officials-targeted-pegasus/	ARE
665	Targeting of cryptocurrency company employees	2022-04-19	North Korean hackers targeted cryptocurrency company employees in a phishing campaign to access systems and make fraudulent trades. Lazarus sent mass emails with job offers embedded with malicious links. When victims clicked, their devices downloaded TraderTraitor malware, which enabled the hackers to execute commands and infiltrate company networks to make fraudulent blockchain transactions.	Lazarus Group	Confirmation   https://www.cisa.gov/uscert/ncas/alerts/aa22-108a	https://www.cisa.gov/uscert/ncas/alerts/aa22-108a | https://www.cyberscoop.com/tradertraitor-malware-warning-cisa-lazarus-group-north-korea/	PRK
666	Targeting of journalists reporting on North Korea	2022-04-21	North Koreaâ€“linked threat actor APT 37 targeted journalists with novel Goldbackdoor malware. APT 37 initially used RokRat malware to hack the email account of a former director at South Koreaâ€™s National Intelligence Service. The hackers then impersonated the official and targeted South Korean journalists, sending emails laced with Goldbackdoor malware. The malware can be used to steal passwords and documents.	APT 37	\N	https://stairwell.com/news/threat-research-the-ink-stained-trail-of-goldbackdoor/ | https://www.nknews.org/2022/04/north-korean-hackers-steal-ex-intelligence-officials-emails-in-malware-attack/	PRK
667	Targeting of a Ukrainian transportation and logistics provider	2022-04-27	Sandworm targeted the network of a Ukrainian transportation and logistics provider with a destructive attack. The provider is based in western Ukraine, which is also where foreign military and humanitarian assistance enters the country, suggesting an intent to disrupt the movement of Ukrainian supplies to conflict hotspots.	Sandworm	\N	https://query.prod.cms.rt.microsoft.com/cms/api/am/binary/RE4Vwwd	RUS
668	Targeting of government network in Vinnytsia, Ukraine	2022-04-27	APT 28 conducted phishing campaigns targeting the Ukrainian military and government employees. Strontium succeeded in compromising a government network in Vinnytsia, a city in western Ukraine.	APT 28	\N	https://query.prod.cms.rt.microsoft.com/cms/api/am/binary/RE4Vwwd	RUS
669	Targeting of major Ukrainian broadcasting company	2022-04-27	Russian threat actors targeted a major broadcasting company with the DesertBlade wiper. This incident followed the Russian militaryâ€™s announcement that it would destroy Ukrainian disinformation targets.	Believed to be the work of the Russian government	\N	https://query.prod.cms.rt.microsoft.com/cms/api/am/binary/RE4Vwwd	RUS
670	Targeting of Russian military officials	2022-04-27	Chinese threat actor Mustang Panda targeted Russian government computer systems with PlugX malware. The malware was disguised in a malicious file masquerading as a PDF, which was named after a Russian border guard unit.	Mustang Panda	\N	https://www.cyberscoop.com/chinese-hacking-russia-ukraine-bronze-president/ | https://www.secureworks.com/blog/bronze-president-targets-russian-speakers-with-updated-plugx	CHN
671	Targeting of specialized engineering companies	2022-04-27	North Korean threat actor Lazarus Group targeted a specialized engineering company to steal sensitive intellectual property. The hackers breached the organizationâ€™s network by exploiting the Log4j vulnerability, moving laterally to compromise eighteen other computers. The hackers installed a backdoor to steal credentials and exfiltrate sensitive data.	Lazarus Group	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/stonefly-north-korea-espionage | https://therecord.media/north-korea-hackers-stonefly-symantec/	PRK
672	Targeting of Ukrainian agricultural firm	2022-04-27	Sandworm targeted a Ukrainian agricultural firmâ€™s network by placing a file encryptor on its network, leaving it vulnerable to future destruction. Assessments indicate Sandworm intended to disrupt grain production and exports.	Sandworm	\N	https://query.prod.cms.rt.microsoft.com/cms/api/am/binary/RE4Vwwd	RUS
673	Targeting of diplomatic organizations in the Americas, Asia, and Europe	2022-04-28	Russian threat actor APT 29 targeted diplomatic entities with spear- phishing emails disguised as embassy administrative notices, which were sent from compromised email addresses of other diplomatic entities. The campaign used services such as Trello, Firebase, and Dropbox for command and control. Once the hackers infiltrated the target system, they established long-term access and collected sensitive diplomatic and foreign policy information.	The Dukes	\N	https://www.mandiant.com/resources/tracking-apt29-phishing-campaigns | https://securityaffairs.co/wordpress/130787/apt/apt29-targets-diplomats.html	RUS
674	Targeting of a defense and cybersecurity organization in the Baltics	2022-05-03	Russian threat actor Turla targeted defense and cybersecurity organizations in the Baltic states. Turla sent emails to targets, each with unique links that led victims to download a malicious file.	Turla	\N	https://blog.google/threat-analysis-group/update-on-cyber-activity-in-eastern-europe/ | https://blog.sekoia.io/turla-new-phishing-campaign-eastern-europe/	RUS
675	Targeting of Ukrainian users of Chrome, Edge, and Firefox browsers	2022-05-03	Russian threat actor APT 28 targeted Ukrainian internet users with a new malware variant. The malware was sent to targets via email attachments titled â€œua_report.zip.â€ When executed, the malware enables hackers to steal and exfiltrate cookies and saved passwords from Chrome, Edge, and Firefox browsers.	APT 28	\N	https://blog.google/threat-analysis-group/update-on-cyber-activity-in-eastern-europe/	RUS
676	Targeting of Russian and Belarusian websites	2022-05-04	Ukraineâ€™s IT Army compromised Docker Engine honeypots in an attempt to execute distributed denial-of-service (DDoS) attacks against Russian and Belarusian websites.	Ukrainian IT Army	\N	https://www.crowdstrike.com/blog/compromised-docker-honeypots-used-for-pro-ukrainian-dos-attack/	UKR
755	Targeting of the Iranian government	2023-01-18	Mirage, a Chinese threat actor, deployed a new backdoor, dubbed Turian, against the Iranian government in 2022. What agencies in the Iranian government were compromised, or what information Mirage found, is unclear.	Mirage	Unknown	https://unit42.paloaltonetworks.com/playful-taurus/#post-126622-_f65uqufagf4w	CHN
677	Targeting of technology and manufacturing companies in Asia, Europe, and North America	2022-05-04	Chinese APT Winnti Umbrella targeted technology and manufacturing companies across Asia, Europe, and North America in a sophisticated cyber espionage campaign that began in 2019. Winnti used a novel strain of malware to exfiltrate the victimsâ€™ intellectual property, including documents, blueprints, diagrams, formulas, and manufacturing-related proprietary data.	Winnti Umbrella	\N	https://www.cybereason.com/blog/operation-cuckoobees-cybereason-uncovers-massive-chinese-intellectual-property-theft-operation	CHN
678	Targeting of Ukrainian organizations in phishing campaign	2022-05-06	APT 28 sent phishing emails masquerading as the Computer Emergency Response Team of Ukraine (CERT-UA) with the subject line "Cyberattack.â€ The email included a malware-laced attachment enabling APT 28 to gather and steal data.	APT 28	Confirmation   https://cert.gov.ua/article/40106	https://cert.gov.ua/article/40106	RUS
679	Targeting of telecommunications providers across the United States, Asia, and the Middle East	2022-05-07	Chinese threat actor Red Menshen used a custom backdoor dubbed BPFDoor to target telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam. Red Menshen moved laterally across Windows systems, sending commands via a virtual private server that were administered by compromised Taiwanese routers.	Red Menshen	\N	https://doublepulsar.com/bpfdoor-an-active-chinese-global-surveillance-tool-54b078f1a896	CHN
680	Red Menshen	2022-05-07	A Chinese threat actor believed to have used a custom backdoor to target telecommunications providers and entities in the government, education, and logistics sectors in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam.	\N	\N	https://doublepulsar.com/bpfdoor-an-active-chinese-global-surveillance-tool-54b078f1a896	CHN
681	Targeting of Jordanian government	2022-05-10	Iranian threat actor APT 34 targeted Jordanian officials with the novel backdoor Saitama, which abuses the domain name system (DNS) protocol for command and control communications. Masquerading as the Government of Jordan, APT 34 sent an email via Microsoft Outlook with a malicious Excel document that contained the Saitama backdoor to other officials in the Jordanian government.	APT 34	\N	https://blog.malwarebytes.com/threat-intelligence/2022/05/apt34-targets-jordan-government-using-new-saitama-backdoor/	IRN
682	Targeting of Rostec	2022-05-19	A Chinese threat actor targeted two research institutes run by Rostec, a major Russian state-owned defense conglomerate. The attackers used spear-phishing lures to plant malware and steal data on Russian radar and electronic warfare capabilities.	Believed to be the work of the Chinese government	\N	https://blog.checkpoint.com/2022/05/19/twisted-panda-check-point-research-unveils-a-chinese-apt-espionage-campaign-against-russian-state-owned-defense-institutes/	CHN
683	Targeting of Boston Childrenâ€™s Hospital	2022-06-01	Iranian government-backed hackers are believed to have launched a ransomware attack against the Boston Children's Hospital in the summer of 2021. The attack was foiled after a partner country shared intelligence with the FBI.	Believed to be the work of the Iranian government.	Denouncement   https://www.wsj.com/articles/fbi-chief-blames-iran-for-cyberattack-on-boston-childrens-hospital-11654096382	https://www.wsj.com/articles/fbi-chief-blames-iran-for-cyberattack-on-boston-childrens-hospital-11654096382 | https://www.bostonglobe.com/2022/06/01/business/hackers-linked-iran-targeted-boston-childrens-hospital-fbi-boss-says/	IRN
684	Targeting of Tibetans living abroad	2022-06-01	A Chinese threat actor was found using a zero-day vulnerability, dubbed Follina, in Microsoft Office products to distribute zero-click malware. The attackers used Follina to target Tibetan organizations and Tibetans living abroad with malware.	Lucky Cat	\N	https://www.bleepingcomputer.com/news/security/windows-msdt-zero-day-now-exploited-by-chinese-apt-hackers/ | https://techcrunch.com/2022/06/01/china-backed-hackers-are-exploiting-unpatched-microsoft-zero-day/	CHN
685	Targeting of Palauans via an Australian telecommunications company	2022-06-03	Chinese threat actor APT 40 was found using a zero-day in Microsoft Office products, dubbed Follina, as part of a spear-phishing campaign against targets in Palau.	APT 40	\N	https://decoded.avast.io/threatintel/outbreak-of-follina-in-australia/	CHN
686	Targeting of major telecommunications and network service providers	2022-06-08	Chinese-backed threat actors identified vulnerabilities to gain access to major telecommunication companies and network service providers to access and exfiltrate victim data.	Believed to be the work of the Chinese government	Confirmation   https://www.cisa.gov/uscert/ncas/alerts/aa22-158a	https://www.bleepingcomputer.com/news/security/us-chinese-govt-hackers-breached-telcos-to-snoop-on-network-traffic/ | https://www.cisa.gov/uscert/ncas/alerts/aa22-158a	CHN
687	Aoqin Dragon	2022-06-09	This Chinese threat actor has operated since 2013 and targets government, education, and telecommunication organizations in Australia and Southeast Asia. Aoqin Dragon seeks initial access primarily through document exploits and fake removable devices such as USB drives.	\N	\N	https://www.sentinelone.com/labs/aoqin-dragon-newly-discovered-chinese-linked-apt-has-been-quietly-spying-on-organizations-for-10-years/	CHN
688	Targeting of media stations such as newspapers and radio stations in Ukraine	2022-06-09	The Computer Emergency Response Team of Ukraine (CERT-UA) warned that Sandworm was exploiting the newly discovered Follina vulnerability in Microsoft Office to attack media organizations in the country.	Sandworm	Confirmation   https://securityaffairs.co/wordpress/132227/apt/cert-ua-sandworm-follina-rce.html	https://www.computing.co.uk/news/4051248/follina-flaw-exploited-russian-hackers-info-stealers | https://securityaffairs.co/wordpress/132227/apt/cert-ua-sandworm-follina-rce.html	RUS
689	Targeting of telecommunications companies operating in Africa, Europe, and Southeast Asia	2022-06-13	Gallium, a Chinese APT, is thought to have operated since 2012 and primarily targets telecommunications companies, financial institutions, and governments. The group has previously used advanced, difficult-to-detect malware in its campaigns.	Gallium	\N	https://unit42.paloaltonetworks.com/pingpull-gallium/	CHN
690	Targeting of high-level U.S. and Israeli officials	2022-06-14	Lyceum, an Iranian threat actor, used a newly developed and customized .NET-based malware that targeted government officials across the Middle East.	Siamesekitten, OilRig	\N	https://research.checkpoint.com/2022/check-point-research-exposes-an-iranian-phishing-campaign-targeting-former-israeli-foreign-minister-former-us-ambassador-idf-general-and-defense-industry-executives/	IRN
691	Targeting of Indian activists	2022-06-16	The Pune police department has been tied to a hacking campaign known as Modified Elephant. The Modified Elephant hackers are believed to have fabricated evidence of criminal wrongdoing before the arrest and trial of human rights activists known as the Bhima Koregaon 16.	ModifiedElephant, Pune Police	\N	https://www.wired.com/story/modified-elephant-planted-evidence-hacking-police/	IND
692	Targeting of St. Petersburg Economic Forum	2022-06-17	The Ukrainian IT Army attacked the systems of the St. Petersburg Economic Forum in advance of Russian leader Vladimir Putinâ€™s speech, delaying it for over an hour.	Ukrainian IT Army	Unknown	https://www.bloomberg.com/news/articles/2022-06-17/kremlin-says-cyberattack-delays-putin-s-forum-speech-by-1-hour#xj4y7vzkg | https://therecord.media/inside-the-it-army-of-ukraine-a-hub-for-digital-resistance	UKR
693	Targeting of Middle Eastern countries	2022-06-21	Since the last quarter of 2020, MuddyWater has maintained a campaign targeting countries in the Middle East. Samples of attacks were gathered from November 2020 to January 2022, but given the more recent samples found, this campaign could be currently active.	MuddyWater	\N	https://lab52.io/blog/muddywaters-light-first-stager-targetting-middle-east/	IRN
694	Targeting of individual suspects in serious criminal investigations within Canada	2022-06-29	The Royal Canadian Mounted Police (RCMP) has confirmed that it uses spyware to infiltrate the mobile devices of suspects in highly sensitive criminal and national security investigations. From 2018 to 2020, the RCMP said it used spyware in ten investigations.	Believed to be the work of the Canadian government	\N	https://www.politico.com/news/2022/06/29/canada-national-police-spyware-phones-00043092	CAN
695	Targeting of UN Interim Force in Lebanon (UNIFIL)	2022-06-29	The Israeli defense minister has accused Iran and Hezbollah of attempting a cyberattack against the UNIFIL to steal information about its activities within southern Lebanon.	Believed to be the work of the Iranian government	Confirmation   https://www.timesofisrael.com/gantz-says-iran-and-hezbollah-attempted-to-hack-unifil-steal-deployment-infomation/	https://www.timesofisrael.com/gantz-says-iran-and-hezbollah-attempted-to-hack-unifil-steal-deployment-infomation/	IRN
696	Targeting of various industries with Maui ransomware	2022-07-06	The Lazarus Group used Maui ransomware to target government and civil institutions in order to raise money for the North Korean government.	Lazarus Group	Denouncement	https://www.cisa.gov/uscert/ncas/alerts/aa22-187a | https://securelist.com/andariel-deploys-dtrack-and-maui-ransomware/107063/	PRK
697	Targeting of government, military, and energy sectors in Pakistan	2022-07-13	An Indian threat actor, Confucius, launched a spear-phishing campaign against military and government officials in Pakistan to steal information.	Confucius	Unknown	https://www.globaltimes.cn/page/202207/1270391.shtml	IND
698	Targeting of U.S. political reporters and White House correspondents	2022-07-14	Since 2021, Zirconium, a Chinese threat actor, has carried out phishing attacks against U.S.-based journalists to uncover sensitive information about U.S. politics.	Zirconium	Unknown	https://www.proofpoint.com/us/blog/threat-insight/above-fold-and-your-inbox-tracing-state-aligned-activity-targeting-journalists | https://therecord.media/chinese-hackers-targeted-us-reporters-before-capitol-attack-and-russian-invasion-report-finds/	CHN
699	Targeting of pro-democracy organizations and activists in Thailand	2022-07-17	Pegasus spyware was used to hack the phones of pro-democracy groups and individuals in Thailand.	Believed to be the work of the government of Thailand.	Unknown	https://citizenlab.ca/2022/07/geckospy-pegasus-spyware-used-against-thailands-pro-democracy-movement/ | https://www.reuters.com/world/asia-pacific/thailand-admits-using-phone-spyware-cites-national-security-2022-07-20/	\N
700	Targeting of Belgian Defense Ministry	2022-07-18	Chinese threat actors targeted the Belgian Defense Ministry as part of a wide-ranging cyberespionage campaign involving multiple threat actors, which also targeted the Interior Service. Belgian authorities condemned the activity.	Gallium	Denouncement   https://diplomatie.belgium.be/en/news/declaration-minister-foreign-affairs-malicious-cyber-activities	https://diplomatie.belgium.be/en/news/declaration-minister-foreign-affairs-malicious-cyber-activities	CHN
701	Targeting of the Belgian Federal Public Service Interior by Chinese threat actors	2022-07-18	Chinese threat actors targeted the Belgian Federal Public Service Interior as part of a wide-ranging cyber espionage campaign involving multiple threat actors. Belgian authorities condemned the activity.	Emissary Panda	Denouncement   https://diplomatie.belgium.be/en/news/declaration-minister-foreign-affairs-malicious-cyber-activities	https://diplomatie.belgium.be/en/news/declaration-minister-foreign-affairs-malicious-cyber-activities | https://www.bleepingcomputer.com/news/security/belgium-says-chinese-hackers-attacked-its-ministry-of-defense/	CHN
702	Targeting of the Belgian Federal Public Service Interior in Chinese espionage campaign	2022-07-18	Chinese threat actors targeted the Belgian Federal Public Service Interior as part of a wide-ranging cyberespionage campaign involving multiple threat actors. Belgian authorities condemned the activity.	Zirconium	Denouncement   https://diplomatie.belgium.be/en/news/declaration-minister-foreign-affairs-malicious-cyber-activities	https://diplomatie.belgium.be/en/news/declaration-minister-foreign-affairs-malicious-cyber-activities | https://www.bleepingcomputer.com/news/security/belgium-says-chinese-hackers-attacked-its-ministry-of-defense/	CHN
703	Targeting of high-profile individuals at European embassies	2022-07-19	The Dukes sent out phishing emails to targets at European embassies to gain access to sensitive information.	The Dukes	Unknown	https://www.zdnet.com/article/hackers-turn-to-cloud-storage-services-in-attempt-to-hide-their-attacks/ | https://unit42.paloaltonetworks.com/cloaked-ursa-online-storage-services-campaigns/	RUS
704	Targeting of the Ukrainian Azov Regiment	2022-07-19	Turla distributed Android-related malware disguised as an app that contributes to distributed denial of service (DDoS) attacks against Russian websites. However, the application did not conduct DDoS attacks and instead provided Turla access to infected systems.	Turla	Unknown	https://blog.google/threat-analysis-group/continued-cyber-activity-in-eastern-europe-observed-by-tag/ | https://www.bleepingcomputer.com/news/security/google-catches-turla-hackers-deploying-android-malware-in-ukraine/	RUS
705	Targeting of European Union (EU) member states	2022-07-23	A North Korean advanced persistent threat group used malware known as Konni, a remote-access Trojan, to hack into high-level organizations across the EU.	APT 37	Unknown	https://www.bleepingcomputer.com/news/security/north-korean-hackers-attack-eu-targets-with-konni-rat-malware/	PRK
706	Targeting of South Korea with multiple spear-phishing campaigns	2022-07-25	A North Korean threat actor targeted South Korean government agencies, think tanks, and companies in the defense, education, energy, and medical-care sectors using spear- phishing campaigns to extract confidential information.	Kimsuky	Unknown	https://ti.qianxin.com/blog/articles/king-of-phishing-analysis-of-kimsuky%27s-recent-spear-phishing-attacks-targeting-south-korea-with-multiple-topics/ | https://www.nknews.org/2022/05/north-korean-hackers-weaponize-covid-outbreak-in-latest-cyber-attack/	PRK
771	Targeting of European diplomatic entities	2023-03-15	Russian threat group the Dukes ran a spear-phishing campaign against diplomatic entities and systems that were transmitting sensitive information about regional politics, aiding Ukrainian citizens fleeing the country, and helping the government of Ukraine.	The Dukes	Unknown	https://blogs.blackberry.com/en/2023/03/nobelium-targets-eu-governments-assisting-ukraine	RUS
707	Targeting of Albanian government	2022-08-04	Iranian threat actors targeted Albanian government networks with ransomware. The attack appears to have been motivated by Albaniaâ€™s hosting a conference for the Peopleâ€™s Mojahedin Organization of Iran, a group previously listed as a terrorist organization by the European Union (EU) and United States and dedicated to opposing the Iranian regime.	Believed to be the work of the Iranian government	Denouncement   https://twitter.com/JasonMBrodsky/status/1567465232083165184?s=20&amp;t=nJqgodp_ASXIZWex6LR3Ig	https://www.mandiant.com/resources/blog/likely-iranian-threat-actor-conducts-politically-motivated-disruptive-activity-against?1= | https://www.cisa.gov/uscert/ncas/alerts/aa22-264a	IRN
708	Targeting of military personnel, government officials, employees of human rights and other nonprofit organizations, and students in Afghanistan, India, Pakistan, Saudi Arabia, and the United Arab Emirates (UAE)	2022-08-04	A Pakistani advanced persistent threat actor used emails and social media to target people online and plant malware on their devices.	APT 36	Unknown	https://about.fb.com/news/2022/08/metas-adversarial-threat-report-q2-2022/	PAK
709	Targeting of military and public institutions in Afghanistan and several east European countries	2022-08-07	The attackers sent phishing emails containing a malicious Microsoft Word document, which installed multiple Backdoors on targeted systems. The group likely used that access to conduct espionage.	APT 18	Unknown	https://www.kaspersky.com/about/press-releases/2022_golden-ticket-for-industrial-espionage-apt-group-takes-over-it-infrastructure | https://www.bleepingcomputer.com/news/security/chinese-hackers-use-new-windows-malware-to-backdoor-govt-defense-orgs/	CHN
710	Targeting of industrial enterprises and public institutions in Central Asia and Eastern Europe	2022-08-08	Chinese hackers used phishing emails to plant PortDoor malware on the systems of industrial organizations in Afghanistan, Belarus, Russia, and Ukraine. Security researchers detected the hackers exfiltrating data to a server with a Chinese IP address.	APT 18	Unknown	https://ics-cert.kaspersky.com/publications/reports/2022/08/08/targeted-attack-on-industrial-enterprises-and-public-institutions/	CHN
711	Targeting of Ukrainian government agencies	2022-08-11	The Computer Emergency Response Team of Ukraine found that Gamaredon had been breaking into Ukrainian government email accounts.\nÂ	Gamaredon	Confirmation	https://cert.gov.ua/article/2681855	RUS
712	Targeting of Montenegrin government infrastructure	2022-08-25	Montenegro accused the Russian government of launching a widespread cyberattack against computer systems. The attack lasted several days and severely harmed several vital industries, including electricity and water systems, transportation networks, and online portals for state services. The U.S. embassy issued a warning to travelers in the country that immigration systems run by the Montenegrin government could have been affected by the hack.	Believed to be the work of the government of the Russian Federation.	Denouncement   https://www.bleepingcomputer.com/news/security/montenegro-says-russian-cyberattacks-threaten-key-state-functions/	https://www.bleepingcomputer.com/news/security/montenegro-says-russian-cyberattacks-threaten-key-state-functions/ | https://me.usembassy.gov/security-alert-montenegro-august-26-2022/ | https://www.latimes.com/world-nation/story/2022-09-12/nato-montenegro-massive-cyberattack-russia-blamed	RUS
713	Targeting of Israeli organizations using SysAid	2022-08-25	MuddyWater discovered a new way to utilize the Log4Shell vulnerability in attacks. The group used the Log4Shell bug in SysAid software, a commonly used IT management and help-desk tool, to access the networks of Israeli organizations.	MuddyWater	Unknown	https://www.microsoft.com/security/blog/2022/08/25/mercury-leveraging-log4j-2-vulnerabilities-in-unpatched-systems-to-target-israeli-organizations/ | https://www.bleepingcomputer.com/news/security/microsoft-iranian-hackers-still-exploiting-log4j-bugs-against-israel/	IRN
714	Targeting of South Korean diplomats, professors, and researchers	2022-08-25	Kimsuky was found launching spear-phishing attacks against numerous current and former South Korean diplomats and prominent foreign policy academics in South Korea.	Kimsuky	Unknown	https://securelist.com/kimsukys-golddragon-cluster-and-its-c2-operations/107258/	PRK
715	Targeting of Australian, Malaysian, and European organizations and organizations operating in and around the South China Sea.	2022-08-30	APT 40 launched an espionage campaign targeting Australian, European, and Asian organizations involved in maintaining and producing wind turbines in the South China Sea, as well as Malaysian organizations working in the Kasawari gas field.	APT 40	Unknown	https://www.proofpoint.com/us/blog/threat-insight/chasing-currents-espionage-south-china-sea | https://www.bleepingcomputer.com/news/security/chinese-hackers-target-australian-govt-with-scanbox-malware/ | https://therecord.media/china-linked-hackers-target-organizations-operating-in-south-china-sea/	CHN
716	Targeting of Northwestern Polytechnical University	2022-09-05	China accused the U.S. National Security Agency (NSA) of hacking into the networks of Northwestern Polytechnical University, a prominent defense research university in Xi'an, in June 2022. Some researchers expressed doubt at the claims, as the report accused the NSA of using a tool more than ten years old that was leaked more than five years ago.	National Security Agency, Tailored Access Operations	Denouncement   https://www.bloomberg.com/news/articles/2022-09-05/china-accuses-us-of-repeated-hacks-on-polytechnic-university#xj4y7vzkg	https://therecord.media/china-linked-hackers-target-organizations-operating-in-south-china-sea/	USA
717	Targeting of organizations in an Iranian ransomware campaign	2022-09-07	Charming Kitten launched ransomware attacks against multiple organizations.	Charming Kitten	Unknown	https://www.microsoft.com/security/blog/2022/09/07/profiling-dev-0270-phosphorus-ransomware-operations	IRN
718	APT 42	2022-09-07	APT 42 has a wide variety of targets and typically aims to access the networks of organizations and individuals who oppose the Iranian regime. Some overlap also exists between APT 42 and an Iranian-sponsored ransomware actor, UNC2448.	Iran, APT 35	Unknown	https://www.mandiant.com/resources/blog/apt42-charms-cons-compromises	IRN
719	Targeting of government officials in Europe, the Middle East, and South America	2022-09-08	Mustang Panda targeted government organizations in a phishing campaign. The campaign used PlugX, a frequently implemented Chinese modular malware tool.	Mustang Panda	Unknown	https://www.secureworks.com/blog/bronze-president-targets-government-officials	CHN
720	Targeting of nuclear security researcher	2022-09-13	An expert in nuclear security was targeted as part of an Iranian spear-phishing campaign. The threat actors conversed at length with the target via email before sending a malicious document to the researcher.	Charming Kitten	Unknown	https://www.proofpoint.com/us/blog/threat-insight/ta453-uses-multi-persona-impersonation-capitalize-fomo	IRN
721	Space Pirates	2022-09-15	Researchers identified a Chinese cyber-espionage group that has exchanged tools with Winnti Umbrella, APT 27, and Mustang Panda. The group has been observed using repurposed, publicly available malware in espionage campaigns throughout Asia since at least early 2022. The group could also be moonlighting as criminal hackers, as they have been observed attacking Chinese companies after typical work hours. Â	Also known as Space Pirates	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/webworm-espionage-rats | https://www.ptsecurity.com/ww-en/analytics/pt-esc-threat-intelligence/space-pirates-tools-and-connections/	CHN
722	Targeting of an Asian IT provider	2022-09-15	Cybersecurity researchers identified a new campaign run by a Webworm, a Chinese cyber-espionage group. The campaign is in its early stages and appears to use publicly available malware to breach systems and steal information.	Space Pirates	Unknown	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/webworm-espionage-rats	CHN
723	Targeting of Ukrainian government agencies in espionage campaign	2022-09-15	Gamaredon, a Russian threat actor, was found using newly developed malware to steal information from Ukrainian government agencies. The malware was distributed through a phishing campaign.	Gamaredon	Unknown	https://blog.talosintelligence.com/2022/09/gamaredon-apt-targets-ukrainian-agencies.html	RUS
724	Targeting of Ukrainian networks via fake telecommunications firms	2022-09-19	A Russian threat actor masqueraded as a Ukrainian telecommunications firm in order to gain access to other networks in Ukraine, both through spear-phishing and malicious public domains.	Sandworm	Unknown	https://www.recordedfuture.com/russia-nexus-uac-0113-emulating-telecommunication-providers-in-ukraine	RUS
725	Targeting of governments in the Middle East and Africa	2022-09-29	APT 10 installed web shells on public-facing servers and extracted information from Middle Eastern governments and an African stock exchange.	APT 10	Unknown	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/witchetty-steganography-espionage	CHN
726	Targeting of Mexican journalists and human rights defenders	2022-10-02	The Mexican government is reported to have used Pegasus spyware to conduct mobile surveillance operations against journalists and a human rights advocate between 2019 and 2022.	Believed to be the work of the Mexican government	Unknown	https://citizenlab.ca/2022/10/new-pegasus-spyware-abuses-identified-in-mexico/	\N
727	Targeting of medical professionals	2022-10-04	As part of a larger Iranian espionage campaign against medical professionals, TA453 targeted an individual with a spear-phishing lure to gain access to their credentials. The earlier campaign, known as BadBlood, targeted researchers in the United States and Israel, although the location of the researcher targeted in this latest attack remains unclear.\nÂ	Charming Kitten	Unknown	https://www.proofpoint.com/us/blog/threat-insight/badblood-ta453-targets-us-and-israeli-medical-research-personnel-credential	IRN
728	Targeting of Myanmar government agencies	2022-10-06	Mustang Panda launched a watering-hole attack by impersonating Burmese news outlets to gain access to Myanmar's government networks.\nÂ	Mustang Panda	Unknown	https://blogs.blackberry.com/en/2022/10/mustang-panda-abuses-legitimate-apps-to-target-myanmar-based-victims	CHN
729	Targeting of Sri Lankan government	2022-10-12	Researchers found that Chinese-sponsored hacking group Winnti stole documents from the Sri Lankan government and remotely accessed software from August to October 2022.	Winnti Umbrella	Unknown	https://www.malwarebytes.com/blog/threat-intelligence/2022/10/winnti-apt-group-docks-in-sri-lanka-for-new-campaign	CHN
730	Targeting of Japanese crypto-asset businesses	2022-10-14	Lazarus, a North Korean state-sponsored hacking group, conducted several years of phishing attacks aimed at Japanese crypto-asset businesses to steal cryptocurrency.\nÂ	Lazarus Group	Confirmation	https://japannews.yomiuri.co.jp/politics/defense-security/20221015-64792/	PRK
731	Targeting of companies in Hong Kong	2022-10-18	Winnti Umbrella targeted government organizations in Hong Kong with malware to steal sensitive data from victims. The attacks are likely an expansion of Operation CuckooBees, previously documented in May 2022, which targeted businesses' networks in the United States and Europe to steal intellectual property.\nÂ	Winnti Umbrella	Unknown	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/spyder-loader-cuckoobees-hong-kong	CHN
732	Targeting of Iranian citizens	2022-10-20	Iranian state-sponsored hacking group Prince of Persia targeted Iranian citizens for mobile surveillance by masking malware as an application that translates documents from English to Persian.	Prince of Persia	Unknown	https://www.welivesecurity.com/2022/10/20/domestic-kitten-campaign-spying-iranian-citizens-furball-malware/	IRN
733	Targeting of Uyghur populations	2022-11-10	Chinese-affiliated threat actor APT 15 led a mobile surveillance campaign against Uyghurs in China and abroad using BadBazaar malware masquerading as Android apps.Â	Mirage	Unknown	https://www.lookout.com/blog/uyghur-surveillance-campaign-badbazaar-moonshine	CHN
734	Targeting of Polish and Ukrainian transportation companies	2022-11-10	Russian threat actor Sandworm targeted transportation and logistics organizations in Ukraine and Poland with Prestige ransomware starting in October 2022.	Sandworm	Unknown	https://www.microsoft.com/en-us/security/blog/2022/11/10/microsoft-threat-intelligence-presented-at-cyberwarcon-2022/	RUS
735	Targeting of Uyghur communities	2022-11-10	Chinese-affiliated group Poison Carp conducted a mobile surveillance campaign against Uyghurs in China and abroad using Android exploit and malware kit Moonshine. This is the second time Moonshine has reportedly been used; the first was in 2019 to surveil Tibetan activists.	Poison Carp	Unknown	https://www.lookout.com/blog/uyghur-surveillance-campaign-badbazaar-moonshine	CHN
736	Targeting of Asian government agencies and certificate authorities	2022-11-15	Chinese-affiliated APT Thrip compromised a digital certificate authority in an Asian country. Thrip likely used the certificates to sign malware used to target government agencies for the last six months.	Thrip	Unknown	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/espionage-asia-governments-cert-authority	CHN
737	Targeting of Asian and Australian governments and government partners	2022-11-18	China-affiliated APT Mustang Panda conducted a spear-fishing campaign against several Asian governments starting in March 2022. Mustang Panda used two new malware families, Toneins and Toneshell, in the campaign.\nÂ	Mustang Panda	Unknown	https://www.trendmicro.com/en_us/research/22/k/earth-preta-spear-phishing-governments-worldwide.html	CHN
738	Targeting of U.S. federal agency	2022-11-21	Iran-affiliated group Nemesis Kitten targeted an unnamed U.S. federal agency, though suspected to be the U.S. Merit Systems Protections Board, and installed cryptocurrency-mining software into the government agency's network.	Charming Kitten	Confirmation   https://www.cisa.gov/uscert/ncas/alerts/aa22-320a	https://www.cisa.gov/uscert/ncas/alerts/aa22-320a	IRN
739	Targeting of the Pakistani government	2022-11-23	The threat actors behind Patchwork, an Indian APT, used spear-fishing tactics to install the Badnews backdoor and steal information from Pakistani government agencies.\nÂ	Patchwork	Unknown	https://mp.weixin.qq.com/s?__biz=MzUyMjk4NzExMA%3D%3D&mid=2247491294&idx=1&sn=ed14ce2973f920a1bcb1f92dc306764f&chksm=f9c22dd7ceb5a4c168c7b41466ee51a4ae554cf088fa4ae59b82eced616b36a31a2222b073ee&scene=178&cur_album_id=1955835290309230595	IND
740	Targeting of Ukrainian local government organization	2022-11-26	Sandworm targeted Ukrainian local government networks in November 2022 with Caddywiper malware, which wipes most data on a system while preserving domain controllers. Researchers speculate this function allows Sandworm to maintain access inside networks after deploying Caddywiper.	Sandworm	Unknown	https://thehackernews.com/2022/11/russia-based-ransomboggs-ransomware.html	RUS
741	Targeting of Chinese users with three zero days	2022-12-02	Ocean Lotus, a Vietnamese APT, was found deploying three zero days on Chinese networks. The attacks were primarily directed at gaining and expanding access to routers, networks, and cameras in China. Ocean Lotus could have also incorporated some of the compromised devices into its Torii botnet.\nÂ	Ocean Lotus	Unknown	https://mp.weixin.qq.com/s/2RluW4O56UWiNSQB2hQtGA	VNM
742	Targeting of users of cryptocurrency applications	2022-12-03	North Korean hacking group Lazarus created a fake brand called BloxHolder to spread fake cryptocurrency apps that would infect users with AppleJeus malware to steal money and cryptocurrency. The campaign was active from June to at least October 2022.\nÂ	Lazarus Group	Unknown	https://www.volexity.com/blog/2022/12/01/buyer-beware-fake-cryptocurrency-applications-serving-as-front-for-applejeus-malware/ | https://www.bleepingcomputer.com/news/security/hackers-use-new-fake-crypto-app-to-breach-networks-steal-cryptocurrency/	PRK
743	Targeting of Amnesty International Canada	2022-12-05	Chinese threat actors compromised the networks of Amnesty International Canada to steal information on Amnesty's investigations into Chinese human rights abuses.	Believed to be the work of the Chinese government\nÂ	Unknown	https://amnesty.ca/news/news-releases/cyber-breach-statement/	CHN
744	Targeting of the Burmese government and passport storage systems	2022-12-05	Researchers discovered a compromised server being used by Mustang Panda as a temporary storage point for exfiltrated data, including recordings, webmail dumps, and scans of passports from American, Asian, and European citizens and diplomats applying for Burmese visas.\nÂ	Mustang Panda	Unknown	https://cyware.com/news/researchers-laid-bare-toolset-distribution-point-of-mustang-panda-aff098ef | https://decoded.avast.io/threatintel/apt-treasure-trove-avast-suspects-chinese-apt-group-mustang-panda-is-collecting-data-from-burmese-government-agencies-and-opposition-groups/	\N
745	Targeting of activists at Human Rights Watch, journalists, and politicians	2022-12-05	Iran-affiliated threat actor Charming Kitten conducted a social-engineering and credential-phishing campaign targeting two Human Rights Watch staff members and at least eighteen other high-profile activists, journalists, researchers, academics, diplomats, and politicians working on Middle East issues in 2022.\nÂ	Charming Kitten	Confirmation   https://www.hrw.org/news/2022/12/05/iran-state-backed-hacking-activists-journalists-politicians	https://www.hrw.org/news/2022/12/05/iran-state-backed-hacking-activists-journalists-politicians | https://therecord.media/iranian-espionage-campaign-targets-journalists-diplomats-activists-says-human-rights-watch/	IRN
746	Targeting of U.S. COVID relief funds	2022-12-05	APT 41 targeted the U.S. Small Business Administration and stole at least $20 million in U.S. COVID relief benefits allocated to businesses in several different U.S. states.\nÂ	APT 41	Denouncement   https://www.nbcnews.com/tech/security/chinese-hackers-covid-fraud-millions-rcna59636	https://www.nbcnews.com/tech/security/chinese-hackers-covid-fraud-millions-rcna59636	CHN
747	Targeting of Citrix Systems software	2022-12-05	The U.S. National Security Agency issued a warning that two pieces of software from Citrix Systems, which are commonly used in corporate servers, had major vulnerabilities that were being actively exploited by APT 5.\nÂ	APT 5	Unknown	https://media.defense.gov/2022/Dec/13/2003131586/-1/-1/0/CSA-APT5-CITRIXADC-V1.PDF	CHN
748	Targeting of organizations supporting Ukraine	2022-12-06	As part of a phishing campaign, Calisto targeted NATO-affiliated military and strategic research institutes, a Ukraine-based defense contractor, and former intelligence officials and Russia experts who were working at nongovernmental organizations.	Calisto	Unknown	https://blog.sekoia.io/calisto-show-interests-into-entities-involved-in-ukraine-war-support/	RUS
749	Targeting of U.S. satellite network	2022-12-16	The U.S. Cybersecurity and Infrastructure Security Agency said Russian cyber operatives had infiltrated the network of a U.S. satellite communications provider. How far the intrusion extended or what kind of information the Russians could have stolen remains unclear.\nÂ	APT 28	Unknown	https://www.cyberscoop.com/apt28-fancy-bear-satellite/	RUS
750	Targeting of European government trade departments	2022-12-23	Chinese operators sent phishing emails disguised as memos on migration and trade policy to several different European governments. The campaign ran from September to November 2022 and utilized a new version of the modular PlugX malware.\nÂ	Mustang Panda	Unknown	https://www.recordedfuture.com/reddelta-targets-european-government-organizations-continues-iterate-custom-plugx-variant	CHN
751	Targeting of non-fungible token (NFT) owners	2022-12-24	Lazarus Group targeted the owners of non-fungible tokens in a phishing campaign. The phishing sites allowed Lazarus to drain victims' accounts of both NFTs and cryptocurrencies.\nÂ	Lazarus Group	Unknown	https://slowmist.medium.com/slowmist-our-in-depth-investigation-of-north-korean-apts-large-scale-phishing-attack-on-nft-users-362117600519	PRK
752	Targeting of Ukrainian organizations with old cybercrime malware	2023-01-05	A Russian threat actor, Turla, used defunct command and control website domains to reactivate dormant backdoors installed before 2013 by criminal hackers. Turla then downloaded new information-stealing malware on the infected networks to identify whether they would be valuable for espionage.	Turla	Unknown	https://www.mandiant.com/resources/blog/turla-galaxy-opportunity	RUS
753	Calisto	2023-01-06	Calisto is a Russian government-affiliated threat actor. The group uses spear-phishing tactics to compromise individual email accounts for espionage purposes. The group has also been known to leak stolen emails as part of information-warfare efforts.	Also known as Cold River, Seaborgium, TA446, TAG-53	Confirmation   https://www.ncsc.gov.uk/news/spear-phishing-campaigns-targets-of-interest	https://www.microsoft.com/en-us/security/blog/2022/08/15/disrupting-seaborgiums-ongoing-phishing-operations/ | https://www.ncsc.gov.uk/news/spear-phishing-campaigns-targets-of-interest | https://www.recordedfuture.com/exposing-tag-53-credential-harvesting-infrastructure-for-russia-aligned-espionage-operations	RUS
756	Targeting of Harmony cryptocurrency bridge	2023-01-23	Lazarus Group stole nearly $100 million in cryptocurrency from the platform Harmony Bridge in June 2022. The FBI formally attributed the hack to Lazarus in January 2023 after the hackers attempted to launder nearly $60 million through cryptocurrency mixers and a series of wallets.`	Lazarus Group	Confirmation   https://www.fbi.gov/news/press-releases/fbi-confirms-lazarus-group-cyber-actors-responsible-for-harmonys-horizon-bridge-currency-theft	https://www.fbi.gov/news/press-releases/fbi-confirms-lazarus-group-cyber-actors-responsible-for-harmonys-horizon-bridge-currency-theft	PRK
757	Targeting of Hive ransomware group	2023-01-26	The U.S. Department of Justice ran a months-long disruption campaign against the Hive ransomware group. During this time, the FBI infiltrated the groupâ€™s servers and stole decryption keys, which they distributed to victims, preventing $130 million in ransom payouts.	U.S. Department of Justice, FBI	Unknown	https://www.justice.gov/opa/pr/us-department-justice-disrupts-hive-ransomware-variant	USA
758	Targeting of Ukrainian national news agency, Ukrinform	2023-01-27	The Russian threat group Sandworm used a new Golang-based data wiper, SwiftSlicer, to violate the integrity and accessibility of information within the network of Ukrainian news agency Ukrinform.	Sandworm	Confirmation   https://cert.gov.ua/article/3718487	https://cert.gov.ua/article/3718487 | https://www.bleepingcomputer.com/news/security/ukraine-sandworm-hackers-hit-news-agency-with-5-data-wipers/	RUS
759	Targeting of Ukrainian government authorities	2023-02-01	Gamaredon, a Russian threat actor group, targeted Ukrainian government authorities. The group used spear-phishing emails to gain initial access and deployed surveillance malware on affected systems.	Gamaredon	Confirmation   https://scpc.gov.ua/api/docs/19b0a96e-8c31-44bf-863e-cd3e0b651f22/19b0a96e-8c31-44bf-863e-cd3e0b651f22.pdf	https://scpc.gov.ua/api/docs/19b0a96e-8c31-44bf-863e-cd3e0b651f22/19b0a96e-8c31-44bf-863e-cd3e0b651f22.pdf	RUS
760	Targeting of an Indian medical research organization and technology and energy sectors	2023-02-02	Lazarus Group targeted an Indian health-care organization, a technology manufacturer, and the chemical engineering department of a leading research university. The campaignâ€™s goal appeared to be collecting intelligence on major Indian industries.\nÂ	Lazarus Group	Unknown	https://labs.withsecure.com/publications/no-pineapple-dprk-targeting-of-medical-research-and-technology-sector	PRK
761	Nodaria	2023-02-08	Nodaria is a Russia-linked threat actor. It has been active since March 2021 and is primarily linked to attacks against Ukraine, including the January 2022 WhisperGate wiper attacks. The group likely also targeted organizations in Georgia and Kyrgyzstan.Â	Also known as UAC-0056 and Ember Bear.	Unknown	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/nodaria-ukraine-infostealer | https://thehackernews.com/2023/02/russian-hackers-using-graphiron-malware.html	RUS
762	Targeting of Scottish National Party member of Parliament (MP)	2023-02-08	Russia-backed threat actor Calisto is believed to be behind a spear-phishing attack on the email accounts of Stewart McDonald, a Scottish National Party MP, and a member of his staff. McDonald said he worried the Russian government planned to leak the emails it stole, although as of March 28, 2023, none have been made public.	Calisto	Denouncement   https://www.theguardian.com/politics/2023/feb/08/scottish-mp-stewart-mcdonald-emails-hacked-russia-linked-group	https://www.theguardian.com/politics/2023/feb/08/scottish-mp-stewart-mcdonald-emails-hacked-russia-linked-group	RUS
763	Targeting of telecommunications and media firms in Vietnam	2023-02-13	China-backed threat actor Goblin Panda has been observed using lure documents with embedded malicious macros. The group deployed three major variants of ShellFang, a custom shellcode loader, against the telecommunications and media sectors in Vietnam throughout 2022.	Goblin Panda	Unknown	https://www.trendmicro.com/en_us/research/23/b/earth-zhulong-familiar-patterns-target-southeast-asian-firms.html	CHN
764	Targeting of Indian two-factor authentication tool Kavach	2023-02-21	Pakistani threat actor APT 36 targeted Indian government entities with a spear-phishing campaign that used a new version of ReverseRAT malware. The attacks aimed to compromise Kavach, a two-factor authentication system the Indian government used to secure its systems.	APT 36	Unknown	https://industrialcyber.co/ransomware/sidecopy-apt-group-uses-reverserat-backdoor-to-target-indian-government-agencies-threatmon-reports/	PAK
765	Targeting of Ukrainian government websites using two-year-old backdoors	2023-02-23	Ukraineâ€™s Computer Emergency Response Team said that Russian state hackers, Nodaria, breached multiple government websites using backdoors placed as far back as December 2021. The hackers used the backdoors to modify content on the affected websites, although what content was modified is unclear.	Nodaria	Confirmation   https://cert.gov.ua/article/3947787	https://cert.gov.ua/article/3947787	RUS
766	Targeting of Asian conglomerate in the materials sector	2023-02-28	Chinese APT Winnti Umbrella has been targeting multiple subsidiaries of an Asian conglomerate in the materials and composites sector using open-source malware. The group likely tried to steal intellectual property.	Winnti Umbrella	Unknown	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/blackfly-espionage-materials	CHN
767	Targeting of Belgian member of Parliament	2023-03-01	Chinese actor Zirconium targeted a Belgian MP, Samuel Cogolati, with a spear-phishing attack. The attack came soon after Cogolati authored a resolution condemning the crimes against humanity committed against Uyghur Muslims in Chinaâ€™s Xinjiang region.	Zirconium	Denouncement   https://www.ft.com/content/5c32261c-b1a6-488e-9002-0ca9e0c8ff1b	https://www.ft.com/content/5c32261c-b1a6-488e-9002-0ca9e0c8ff1b	CHN
768	Targeting of the Technion, the Israeli Institute of Technology	2023-03-07	Iranian threat actor MuddyWater launched a ransomware attack against the Technion in February 2023, forcing the school to delay its final exams by several days.	MuddyWater	Unknown	https://therecord.media/israel-technion-ransomware-attack-iran-darkbit-muddywater	IRN
769	Targeting of Mexican journalists and human rights advocates	2023-03-07	Documents leaked from the Mexican government detail how the Military Intelligence Center, a department within Mexicoâ€™s intelligence agency, deployed spyware against three Mexican journalists and Raymundo Ramos, a human rights advocate in the country, between 2019 and 2021.	Believed to be the work of a Mexican intelligence agency.	Unknown	https://www.nytimes.com/2023/03/07/world/americas/mexico-military-surveillance.html	\N
770	Targeting of infrastructure projects in Indonesia, Thailand, and Vietnam	2023-03-08	A Chinese threat actor was detected targeting the strategic infrastructure projects of government organizations in Indonesia, Thailand, and Vietnam. Active since late 2022, the campaign uses spear-fishing emails for initial access and deploys the Soul malware framework once inside the network.	Believed to be the work of the Chinese government	Unknown	https://research.checkpoint.com/2023/pandas-with-a-soul-chinese-espionage-attacks-against-southeast-asian-government-entities/	CHN
772	Targeting of high-value customers of an East Asian data-loss prevention company	2023-03-15	Tick, a Chinese intelligence-aligned actor, compromised an internal update to the servers of a data-loss prevention company in order to deliver malware within the network. Tick packaged its malware as part of legitimate installers so that the malware was eventually executed on computers of the companyâ€™s customers.Â	Bronze Butler	Unknown	https://www.welivesecurity.com/2023/03/14/slow-ticking-time-bomb-tick-apt-group-dlp-software-developer-east-asia/	CHN
773	Targeting of U.S. federal civilian agency	2023-03-15	Chinese threat actor Hafnium attacked an unnamed U.S. government civilian agency from August to January 2023. Hafnium exploited a known vulnerability in software in the agencyâ€™s Microsoft Internet Information Services (IIS) web server.	Hafnium	Unknown	https://www.cisa.gov/sites/default/files/2023-03/aa23-074a-threat-actors-exploit-telerik-vulnerability-in-us-government-iis-server_1.pdf	CHN
774	Targeting with spyware of Meta employee who holds U.S. and Greek citizenship	2023-03-20	Greeceâ€™s national intelligence service installed Predator spyware onto the phone of a Meta employee in the country, Artemis Seaford, in September 2021 and operated the malware for at least two months. Why Seaford was targeted is unclear, and the Greek authorities have said they will launch an investigation into the hack.	Believed to be the work of the Greek intelligence service	Unknown	https://www.nytimes.com/2023/03/20/world/europe/greece-spyware-hacking-meta.html	\N
775	Targeting of Indian governmentâ€™s premier defense technology research agency	2023-03-23	The Pakistani cyberespionage group APT 36 targeted workers at Indiaâ€™s Defense Research and Development Organization with the goal of stealing sensitive military secrets. The group used spear phishing for initial entry with emails that alleged they contained research material about military technologies sent as attachments, but which actually contained malware.	APT 36	Unknown	https://blog.cyble.com/2023/03/21/notorious-sidecopy-apt-group-sets-sights-on-indias-drdo/	PAK
776	Targeting of Middle Eastern telecommunications providers	2023-03-23	The Chinese state actor Gallium targeted Middle Eastern telecommunications companies in a prolonged spear-phishing campaign dubbed Operation Soft Cell. After gaining access, attackers have been observed stealing credentials, performing general reconnaissance, and exfiltrating data.	Gallium	Unknown	https://www.sentinelone.com/labs/operation-tainted-love-chinese-apts-target-telcos-in-new-attacks/	CHN
777	Targeting of American defense industry	\N	The North Korean threat actor Lazarus Group leveraged a Windows update to conduct spear-phishing attacks, sending fake job offers from Lockheed Martin. Lazarus has used fake job offers in the past to plant malware on defense industry systems.Â Â	Lazarus Group	\N	https://blog.malwarebytes.com/threat-intelligence/2022/01/north-koreas-lazarus-apt-leverages-windows-update-client-github-in-latest-campaign/	PRK
778	Targeting of Association of Southeast Asian Nations (ASEAN) email servers	\N	Chinese state-sponsored hackers breached the ASEAN email servers in February 2022, stealing over thirty gigabytes of data. That data is believed to contain information about the economic outlook and political conditions of member countries.	Believed to be the work of the Chinese government	Unknown	https://www.rappler.com/technology/chinese-state-sponsored-hackers-target-asean-members-report	CHN
779	Targeting of the Belgian Federal Public Service Interior as part of espionage campaign	\N	Chinese threat actors targeted the Belgian Federal Public Service Interior as part of a wide-ranging cyberespionage campaign involving multiple threat actors. Belgian authorities condemned the activity.	APT 30	Denouncement   https://diplomatie.belgium.be/en/news/declaration-minister-foreign-affairs-malicious-cyber-activities	https://diplomatie.belgium.be/en/news/declaration-minister-foreign-affairs-malicious-cyber-activities | https://www.bleepingcomputer.com/news/security/belgium-says-chinese-hackers-attacked-its-ministry-of-defense/	CHN
780	Leafminer	\N	This threat actor targets government organizations and entities in the financial, petrochemical, and transportation sectors for espionage purposes.	\N	\N	https://www.symantec.com/blogs/threat-intelligence/leafminer-espionage-middle-east	IRN
781	Kimusky	\N	This threat actor targeted foreign ministries and think tanks in Europe and the United States using malware hidden in Microsoft Word documents and antiquated file formats.	Also known as Thallium and Smoke Screen	\N	https://blog.prevailion.com/2019/09/autumn-aperture-report.html	\N
782	APT 28	\N	This threat actor is linked to espionage campaigns, high-profile doxing efforts, and disruptive incidents that compromised targets believed to be of interest to the Russian government.	Also known asÂ Pawn Storm, Fancy Bear, Sofacy, Tsar Team, Strontium, Sednit, and UNC2452.Â Estonian and BritishÂ intelligence servicesÂ associate this group with Russian military intelligence (GRU). The United States believes that GRU units 26165 and 74455 form a part of this threat actor.	Denouncement   https://www.cisa.gov/uscert/sites/default/files/publications/JAR_16-20296A_GRIZZLY%20STEPPE-2016-1229.pdf	https://www2.fireeye.com/rs/fireye/images/rpt-apt28.pdf | https://www.trendmicro.de/cloud-content/us/pdfs/security-intelligence/white-papers/wp-operation-pawn-storm.pdf | https://www.mandiant.com/resources/apt28-targets-hospitality-sector-presents-threat-travelers	RUS
783	Targeting of humanitarian, think tank, and governmental organizations	\N	Security researchers described a long-running domain-spoofing campaign run by a Chinese-sponsored threat actor aimed at various organizations, with a special interest in Taiwan.	RedAlpha	Unknown	https://www.recordedfuture.com/redalpha-credential-theft-campaign-targeting-humanitarian-thinktank	CHN
784	APT-C-23	\N	Previously targeted Israeli soldiersÂ by pretending to be women looking for romantic partners.	Also known as AridViper andÂ Desert Falcon.	\N	https://www.bleepingcomputer.com/news/security/hacker-group-catfishes-israeli-soldiers-into-installing-mobile-rat/ | https://research.checkpoint.com/2020/hamas-android-malware-on-idf-soldiers-this-is-how-it-happened/ | https://malpedia.caad.fkie.fraunhofer.de/actor/aridviper	\N
785	Targeting of Russian aerospace and defense conglomerate	\N	Hackers targeted the Russian state-owned aerospace and defense conglomerate Rostec with a DDoS attack on its website. The website was taken down briefly before being returned to service. Rostec blamed the incident on Ukrainian "radicalsâ€ who are likely part of the IT Army.Â	Ukrainian IT Army	\N	https://www.bleepingcomputer.com/news/security/russian-defense-firm-rostec-shuts-down-website-after-ddos-attack/	UKR
786	Compromises of government embassies, telecommunications companies, and a Russian oil company	\N	A group has attacked 131 victims in thirty organizations since September 2018, including unidentified government embassies, telecommunications firms, and a Russian oil and gas company.	Believed to be the work of MuddyWater.	\N	https://www.symantec.com/blogs/threat-intelligence/seedworm-espionage-group | https://www.cyberscoop.com/middle-east-group-goes-hacking-spree-telecoms-embassies/	IRN
787	Trisis	\N	This threat actor targets the Triconex safety instrumented system (SIS) controllers produced by Schneider Electric, as well as a proprietary network communications protocol. SIS controllers maintain safe conditions in an industrial system should other failures occur. In 2017, the U.S. Department of Homeland Security released a malware analysis report on the tools used by this threat actor.	Also known as Triton and Xenotime	Confirmation   https://www.justice.gov/opa/pr/four-russian-government-employees-charged-two-historical-hacking-campaigns-targeting-critical	https://www.fireeye.com/blog/threat-research/2017/12/attackers-deploy-new-ics-attack-framework-triton.html | https://www.fireeye.com/blog/threat-research/2018/06/totally-tubular-treatise-on-triton-and-tristation.html | https://dragos.com/blog/trisis/TRISIS-01.pdf	RUS
788	Targeting of sporting and anti-doping organizations ahead of 2020 Tokyo Olympics	\N	Just prior to news reports suggesting that the World Anti-Doping Agency might ban Russian athletes from all international sporting events, APT 28 attacked a number of sporting and anti-doping organizations.	APT 28	\N	https://blogs.microsoft.com/on-the-issues/2019/10/28/cyberattacks-sporting-anti-doping/ | https://www.zdnet.com/article/microsoft-russian-hackers-are-targeting-sporting-organizations-ahead-of-tokyo-olympics/ | https://www.wired.com/story/fancy-bear-antidoping-olympics-hacks/	RUS
789	Targeting of South Korean individuals and organizations with fake Itaewon disaster documents	\N	APT 37 was detected using a zero day in the Internet Explorer application as part of a phishing campaign against South Korean users. APT 37 also used a lure document purporting to analyze the stampede that occurred at Itaewon, a neighborhood in Seoul, on October 29, 2022, to entice users to open the phishing document.\nÂ	APT 37	Unknown	https://blog.google/threat-analysis-group/internet-explorer-0-day-exploited-by-north-korean-actor-apt37/	PRK
790	Targeting of financial institutions in Taiwan	\N	The Chinese threat actor Antlion targeted financial institutions in Taiwan with a custom backdoor. The hackers stole data from the infected networks in what may have been a larger campaign to gain intelligence on the Taiwanese financial sector.Â	Antlion	\N	https://symantec-enterprise-blogs.security.com/blogs/threat-intelligence/china-apt-antlion-taiwan-financial-attacks	CHN
791	Targeting of U.S. diplomats in Uganda	\N	Uganda was accused of using the spyware Pegasus, which is sold by the Israeli NSO Group, to spy on journalists and U.S. diplomats based in the country. The incident was the first reported instance that NSO Group's tools have been used to surveil U.S. government personnel.Â	Believed to be the work of the Ugandan government.	\N	https://www.nytimes.com/2021/12/04/world/africa/uganda-hack-pegasus-spyware.html | https://www.washingtonpost.com/technology/2021/12/03/israel-nso-pegasus-hack-us-diplomats/	\N
792	Allanite	\N	This threat actor targets business and industrial control networks in the power-utility sector, for the purpose of espionage. In 2017, the U.S. Department of Homeland Security warned U.S. critical infrastructure operators about this threat actor and its capabilities.	Believed to be responsible for the targeting of employees of companies that operate U.S. power plants. Also believed to be linked to Crouching Yeti	\N	https://dragos.com/blog/20180510Allanite.html | https://www.us-cert.gov/ncas/alerts/TA17-293A	RUS
\.


--
-- Data for Name: incident_target; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.incident_target (target_id, incident_id, country_alpha3, type_id, category_id, victims) FROM stdin;
1	1	USA	1	2	U.S. Department of State, U.S. Department of Defense, U.S. Department of Energy, U.S. Department of Homeland Security, NASA, UK Ministry of Defense, UK House of Commons, UK Foreign Office
2	1	USA	1	1	U.S. Department of State, U.S. Department of Defense, U.S. Department of Energy, U.S. Department of Homeland Security, NASA, UK Ministry of Defense, UK House of Commons, UK Foreign Office
3	2	USA	1	1	U.S. Department of State
4	3	USA	1	2	U.S. Department of Defense
5	4	USA	1	2	Naval War College
6	5	USA	1	2	National Defense University
7	6	EST	4	2	Estonia
8	6	EST	4	1	Estonia
9	7	USA	1	2	U.S. Department of Defense
10	8	DEU	1	1	German Chancellery, Ministry of Foreign Affairs, Ministry for Economic Affairs and Energy, Ministry of Education and Research
11	9	FRA	1	2	French Defence Ministry
12	10	AUS	1	1	Australia, New Zealand
13	10	NZL	1	1	Australia, New Zealand
14	11	USA	1	2	U.S. Department of Homeland Security
15	12	SYR	4	2	Syrian Arab Air Force
16	13	CHN	4	1	China Aerospace Science & Industry Corporation, National Defense Research Institutes, Military Industrial Labs, Ministry of Foreign Affairs
17	13	CHN	4	2	China Aerospace Science & Industry Corporation, National Defense Research Institutes, Military Industrial Labs, Ministry of Foreign Affairs
18	14	USA	1	1	Oak Ridge National Laboratory, Los Alamos National Laboratory, Lawrence Livermore National Laboratory, U.S. Department of Energy, National Nuclear Security Administration
19	14	USA	1	3	Oak Ridge National Laboratory, Los Alamos National Laboratory, Lawrence Livermore National Laboratory, U.S. Department of Energy, National Nuclear Security Administration
20	15	CHN	1	4	Tibet Support Network, Human Rights in China, Students For a Free Tibet
21	16	IND	1	2	Ministry of External Affairs, India National Informatics Centre
22	16	IND	1	1	Ministry of External Affairs, India National Informatics Centre
23	17	GEO	4	1	Georgia
24	18	USA	1	4	Obama Campaign, McCain Campaign
25	19	USA	1	1	NASA
26	20	USA	1	1	NASA
27	21	USA	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
28	21	USA	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
29	21	RUS	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
30	21	RUS	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
31	21	ESP	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
32	21	ESP	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
33	21	ITA	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
34	21	ITA	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
35	21	KAZ	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
36	21	KAZ	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
37	21	DEU	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
38	21	DEU	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
39	21	POL	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
40	21	POL	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
41	21	LVA	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
42	21	LVA	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
43	21	LTU	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
44	21	LTU	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
45	21	GBR	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
46	21	GBR	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
47	21	UKR	1	2	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
48	21	UKR	1	3	United States, Russia, Spain, Italy, Kazakhstan, Germany, Poland, Latvia, Lithuania, United Kingdom, Ukraine
49	22	USA	1	1	Office of Senator Ben Nelson
50	23	IRN	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
51	23	IRN	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
52	23	BGD	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
53	23	BGD	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
54	23	IND	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
55	23	IND	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
56	23	KOR	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
109	38	USA	4	1	South Korea, U.S. Forces Korea
57	23	KOR	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
58	23	DEU	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
59	23	DEU	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
60	23	PAK	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
61	23	PAK	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
62	23	TWN	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
63	23	TWN	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
64	23	THA	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
65	23	THA	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
66	23	IDN	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
67	23	IDN	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
68	23	PHL	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
69	23	PHL	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
70	23	LVA	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
71	23	LVA	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
72	23	PRT	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
73	23	PRT	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
74	23	BRB	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
75	23	BRB	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
76	23	CHN	1	1	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
77	23	CHN	1	3	Iran, Bangladesh, India, South Korea, Germany, Pakistan, Taiwan, Thailand, Indonesia, Philippines, Latvia, Portugal, Barbados, China
78	24	USA	1	2	U.S. Department of Defense
79	25	KOR	4	1	South Korea, United States
80	25	KOR	4	3	South Korea, United States
81	25	USA	4	1	South Korea, United States
82	25	USA	4	3	South Korea, United States
83	26	CHN	6	3	Baidu
84	27	USA	1	3	Google, Adobe, Juniper Networks, Rackspace, Yahoo, Symantec, Northtrop Grumman, Morgan Stanley, Dow Chemical
85	28	IND	1	1	Prime Minister's Office
86	29	USA	1	3	Marathon Oil, ExxonMobil, ConocoPhillips
87	31	VNM	4	1	Vietnamese political activists
88	33	AUS	1	3	Rio Tinto, BHP Billiton, Fortescue Metals
89	34	IRN	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
90	34	IDN	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
91	34	IND	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
92	34	AZE	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
93	34	PAK	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
94	34	MYS	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
95	34	USA	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
96	34	UZB	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
97	34	RUS	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
98	34	GBR	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
99	34	KOR	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
100	34	TWN	3	2	Iran, Indonesia, India, Azerbaijan, Pakistan, Malaysia, United States, Uzbekistan, Russia, United Kingdom, South Korea, Taiwan
101	35	USA	\N	4	Syrian Dissidents, Humanitarian Groups, Western Media Outlets, Associated Press, U.S. government websites, Twitter, PayPal, eBay
102	35	USA	\N	3	Syrian Dissidents, Humanitarian Groups, Western Media Outlets, Associated Press, U.S. government websites, Twitter, PayPal, eBay
103	35	USA	\N	2	Syrian Dissidents, Humanitarian Groups, Western Media Outlets, Associated Press, U.S. government websites, Twitter, PayPal, eBay
104	35	USA	\N	1	Syrian Dissidents, Humanitarian Groups, Western Media Outlets, Associated Press, U.S. government websites, Twitter, PayPal, eBay
105	36	CAN	1	1	Treasury Board of Canada, Department of Finance, Defense Research and Development Canada
106	37	USA	1	3	RSA
107	38	KOR	4	1	South Korea, U.S. Forces Korea
108	38	KOR	4	2	South Korea, U.S. Forces Korea
110	38	USA	4	2	South Korea, U.S. Forces Korea
111	39	KOR	4	3	National Agricultural Cooperative Federation
112	40	USA	1	1	Oak Ridge National Laboratory
113	40	USA	1	3	Oak Ridge National Laboratory
114	41	USA	1	1	United States, Canada, South Korea, Taiwan, Japan, Switzerland, United Kingdom, Indonesia, Vietnam, Singapore, Hong Kong, Germany, India, United Nations, International Olympic Committee
115	41	USA	1	2	United States, Canada, South Korea, Taiwan, Japan, Switzerland, United Kingdom, Indonesia, Vietnam, Singapore, Hong Kong, Germany, India, United Nations, International Olympic Committee
116	42	TWN	1	1	Democratic Progressive Party
117	43	NLD	1	1	DigiNotar
118	43	NLD	1	3	DigiNotar
119	44	JPN	1	3	Mitsubishi Heavy Industries
120	45	IRN	1	2	Iran, Sudan
121	45	SDN	1	2	Iran, Sudan
122	46	USA	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
123	46	USA	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
124	46	BGD	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
125	46	BGD	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
126	46	GBR	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
127	46	GBR	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
128	46	ARG	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
129	46	ARG	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
130	46	SGP	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
131	46	SGP	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
132	46	CHN	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
133	46	CHN	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
134	46	TWN	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
135	46	TWN	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
136	46	DEU	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
137	46	DEU	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
138	46	CZE	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
139	46	CZE	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
140	46	CZE	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
141	46	CZE	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
142	46	IND	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
143	46	IND	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
144	46	NLD	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
145	46	NLD	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
146	46	FIN	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
147	46	FIN	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
148	46	KOR	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
149	46	KOR	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
150	46	FRA	1	1	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
151	46	FRA	1	3	United States, Bangladesh, United Kingdom, Argentina, Singapore, China, Taiwan, Germany, Czech Republic, Hong Kong, India, Netherlands, Finland, South Korea, France
152	47	USA	1	1	NASA
153	48	USA	1	1	NASA
154	49	USA	1	1	U.S. Chamber of Commerce
155	50	CAN	1	3	Nortel Networks
156	51	GBR	4	3	BBC Persian TV
157	52	IND	1	4	India, Japan
158	52	IND	1	3	India, Japan
159	52	JPN	1	4	India, Japan
160	52	JPN	1	3	India, Japan
161	53	IND	1	1	India, United States, United Kingdom, Spain, France
162	53	USA	1	1	India, United States, United Kingdom, Spain, France
163	53	GBR	1	1	India, United States, United Kingdom, Spain, France
164	53	ESP	1	1	India, United States, United Kingdom, Spain, France
165	53	FRA	1	1	India, United States, United Kingdom, Spain, France
166	54	IRN	5	2	Iran, Israel, Palestine, Sudan, Syria, Lebanon, Saudi Arabia, Egypt, Hungary, Austria, Russia, United Arab Emirates, France
167	54	IRN	5	3	Iran, Israel, Palestine, Sudan, Syria, Lebanon, Saudi Arabia, Egypt, Hungary, Austria, Russia, United Arab Emirates, France
168	55	IRN	1	1	Iran, Israel, United States, Pakistan
169	55	IRN	1	3	Iran, Israel, United States, Pakistan
170	55	ISR	1	1	Iran, Israel, United States, Pakistan
171	55	ISR	1	3	Iran, Israel, United States, Pakistan
172	55	USA	1	1	Iran, Israel, United States, Pakistan
173	55	USA	1	3	Iran, Israel, United States, Pakistan
174	55	PAK	1	1	Iran, Israel, United States, Pakistan
175	55	PAK	1	3	Iran, Israel, United States, Pakistan
176	56	LBN	1	3	Lebanon, Palestine, Israel, United States, Iran, United Arab Emirates, Qatar, Jordan, Germany , Egypt
177	57	SAU	5	3	Saudia Arabia Aramco Company
178	58	USA	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
179	58	USA	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
180	58	HKG	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
181	58	HKG	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
182	58	TWN	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
183	58	TWN	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
184	58	CAN	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
185	58	CAN	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
186	58	AUS	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
187	58	AUS	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
188	58	CHN	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
189	58	CHN	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
190	58	GBR	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
191	58	GBR	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
192	58	IND	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
193	58	IND	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
194	58	DNK	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
195	58	DNK	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
196	58	CHE	1	3	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
197	58	CHE	1	4	United States, Hong Kong, Taiwan, Canada, Australia, China, United Kingdom, India, Denmark, Switzerland
198	59	USA	4	3	Bank of America, Citigroup, Wells Fargo, US Bancorp, PNC, Capital One, Fifth Third Bank, BB&T, HSBC
199	60	USA	4	3	Bank of America, Citigroup, Wells Fargo, US Bancorp, PNC, Capital One, Fifth Third Bank, BB&T, HSBC
200	61	CHN	1	3	Coca-Cola
201	62	USA	1	3	United States
202	62	USA	1	2	United States
203	63	RUS	1	1	United States, Georgia, Brazil, China, Japan, Mexico, New Zealand, South Korea, Turkey, Ukraine, Belgium, Portugal, Romania, Kazakhstan, India
204	63	RUS	1	3	United States, Georgia, Brazil, China, Japan, Mexico, New Zealand, South Korea, Turkey, Ukraine, Belgium, Portugal, Romania, Kazakhstan, India
205	64	USA	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
206	64	USA	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
207	64	GBR	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
208	64	GBR	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
209	64	CHE	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
210	64	CHE	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
211	64	TWN	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
212	64	TWN	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
213	64	SGP	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
214	64	SGP	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
215	64	CAN	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
216	64	CAN	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
217	64	ISR	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
218	64	ISR	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
219	64	IND	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
220	64	IND	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
221	64	FRA	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
222	64	FRA	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
223	64	NOR	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
224	64	NOR	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
225	64	BEL	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
226	64	BEL	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
227	64	LUX	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
228	64	LUX	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
229	64	ARE	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
230	64	ARE	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
231	64	ZAF	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
232	64	ZAF	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
233	64	JPN	1	3	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
234	64	JPN	1	1	United States, United Kingdom, Switzerland, Taiwan, Singapore, Canada, Israel, India, France, Norway, Belgium, Luxembourg, United Arab Emirates, South Africa, Japan
235	65	DEU	1	3	European Aeronautic Defense and Space Company (EADS), ThyssenKrupp
236	66	IND	1	2	Indian Defense Research Organization, Defense Research and Development Lab
237	67	HUN	1	1	Hungary, Belarus
238	67	HUN	1	3	Hungary, Belarus
239	67	BLR	1	1	Hungary, Belarus
240	67	BLR	1	3	Hungary, Belarus
241	68	CHN	1	1	United States, Germany, Sweden, United Kingdom, Australia
242	68	CHN	1	2	United States, Germany, Sweden, United Kingdom, Australia
243	69	BGD	1	3	Bangladesh, Sri Lanka, Pakistan
244	69	BGD	1	2	Bangladesh, Sri Lanka, Pakistan
245	69	LKA	1	3	Bangladesh, Sri Lanka, Pakistan
246	69	LKA	1	2	Bangladesh, Sri Lanka, Pakistan
247	69	PAK	1	3	Bangladesh, Sri Lanka, Pakistan
248	69	PAK	1	2	Bangladesh, Sri Lanka, Pakistan
249	70	KOR	4	3	South Korea
250	71	AUS	1	1	Australian Security Intelligence Organization, Department of the Prime Minister and Cabinet, Department of Defense, Department of Foreign Affairs, and Trade
251	71	AUS	1	2	Australian Security Intelligence Organization, Department of the Prime Minister and Cabinet, Department of Defense, Department of Foreign Affairs, and Trade
252	72	MNG	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
253	72	MNG	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
254	72	IND	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
255	72	IND	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
256	72	RUS	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
257	72	RUS	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
258	72	KAZ	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
259	72	KAZ	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
312	80	FRA	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
260	72	KGZ	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
261	72	KGZ	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
262	72	CHN	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
263	72	CHN	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
264	72	TJK	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
265	72	TJK	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
266	72	KOR	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
267	72	KOR	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
268	72	ESP	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
269	72	ESP	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
270	72	DEU	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
271	72	DEU	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
272	72	USA	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
273	72	USA	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
274	72	CAN	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
275	72	CAN	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
276	72	GBR	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
277	72	GBR	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
278	72	CHL	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
279	72	CHL	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
280	72	MAR	1	1	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
281	72	MAR	1	2	Mongolia, India, Russia, Kazakhstan, Kyrgyzstan, China, Tajikstan, South Korea, Spain, Germany, United States, Canada, United Kingdom, Chile, Morocco
282	73	USA	1	3	United States, United Kingdom, Hong Kong
283	73	USA	1	2	United States, United Kingdom, Hong Kong
284	74	KOR	1	1	Ministry of Unification, Sejong Institute, Korea Institute for Defense Analyses, UN officials, including those affiliated with the UN Security Council
285	74	KOR	1	3	Ministry of Unification, Sejong Institute, Korea Institute for Defense Analyses, UN officials, including those affiliated with the UN Security Council
286	75	KOR	1	1	South Korea, Japan, China, United States, Germany
287	75	KOR	1	2	South Korea, Japan, China, United States, Germany
288	75	JPN	1	1	South Korea, Japan, China, United States, Germany
289	75	JPN	1	2	South Korea, Japan, China, United States, Germany
290	75	CHN	1	1	South Korea, Japan, China, United States, Germany
291	75	CHN	1	2	South Korea, Japan, China, United States, Germany
292	75	USA	1	1	South Korea, Japan, China, United States, Germany
293	75	USA	1	2	South Korea, Japan, China, United States, Germany
294	75	DEU	1	1	South Korea, Japan, China, United States, Germany
295	75	DEU	1	2	South Korea, Japan, China, United States, Germany
296	76	USA	1	2	U.S. Navy
297	77	HKG	1	1	Hong Kong, United States
298	77	HKG	1	3	Hong Kong, United States
299	77	HKG	1	4	Hong Kong, United States
300	77	USA	1	1	Hong Kong, United States
301	77	USA	1	3	Hong Kong, United States
302	77	USA	1	4	Hong Kong, United States
303	78	FIN	1	1	Ministry for Foreign Affairs
304	79	IND	1	1	European Union, India, United Kingdom
305	79	GBR	1	1	European Union, India, United Kingdom
306	80	MAR	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
307	80	MAR	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
308	80	BRA	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
309	80	BRA	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
310	80	GBR	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
311	80	GBR	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
624	136	NLD	1	1	Permanent Court of Arbitration
313	80	FRA	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
314	80	ESP	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
315	80	ESP	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
316	80	CHE	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
317	80	CHE	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
318	80	LBY	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
319	80	LBY	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
320	80	USA	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
321	80	USA	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
322	80	IRN	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
323	80	IRN	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
324	80	VEN	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
325	80	VEN	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
326	80	ZAF	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
327	80	ZAF	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
328	80	DEU	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
329	80	DEU	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
330	80	POL	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
331	80	POL	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
332	80	TUN	1	1	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
333	80	TUN	1	3	Morocco, Brazil, United Kingdom, France, Spain, Switzerland, Libya, United States, Iran, Venezuela, South Africa, Germany, Poland, Tunisia
334	81	FRA	1	1	Syria, Iran, Malaysia, United States, China, Turkey, Netherlands, Germany, United Kingdom, Russia, Algeria, Ivory Coast, Spain, Norway, Greece
335	81	FRA	1	3	Syria, Iran, Malaysia, United States, China, Turkey, Netherlands, Germany, United Kingdom, Russia, Algeria, Ivory Coast, Spain, Norway, Greece
336	82	USA	1	2	United States, Iranian internet activists
337	82	USA	1	4	United States, Iranian internet activists
338	83	USA	1	3	Westinghouse, Solar World, U.S. Steel, ATI, USW, Alcoa
339	84	USA	1	1	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
340	84	USA	1	2	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
341	84	ISR	1	1	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
342	84	ISR	1	2	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
343	84	GBR	1	1	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
344	84	GBR	1	2	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
345	84	SAU	1	1	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
346	84	SAU	1	2	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
347	84	IRQ	1	1	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
348	84	IRQ	1	2	U.S. government/defense sector websites, Israel, United Kingdom, Saudi Arabia, Iraq, Individuals associated with the U.S. government or 2020 presidential election
349	85	USA	1	3	U.S. satellite and aerospace sector
350	85	USA	1	1	U.S. satellite and aerospace sector
351	86	USA	1	3	United States
352	87	JPN	1	2	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
353	87	JPN	1	1	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
354	87	HKG	1	2	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
355	87	HKG	1	1	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
356	87	TWN	1	2	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
357	87	TWN	1	1	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
358	87	PHL	1	2	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
359	87	PHL	1	1	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
625	137	UGA	1	4	Uganda
360	87	IDN	1	2	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
361	87	IDN	1	1	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
362	87	VNM	1	2	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
363	87	VNM	1	1	Japan, Hong Kong, Taiwan, Philippines, Indonesia, Vietnam
364	88	CAN	1	1	National Research Council
365	89	USA	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
366	89	USA	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
367	89	ESP	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
368	89	ESP	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
369	89	JPN	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
370	89	JPN	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
371	89	DEU	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
372	89	DEU	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
373	89	FRA	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
374	89	FRA	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
375	89	ITA	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
376	89	ITA	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
377	89	TUR	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
378	89	TUR	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
379	89	IRL	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
380	89	IRL	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
381	89	POL	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
382	89	POL	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
383	89	CHN	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
384	89	CHN	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
385	89	RUS	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
386	89	RUS	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
387	89	UKR	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
388	89	UKR	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
389	89	GBR	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
390	89	GBR	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
391	89	GRC	1	3	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
392	89	GRC	1	1	United States, Spain, Japan, Germany, France, Italy, Turkey, Ireland, Poland, China, Russia, Ukraine, United Kingdom, Greece
393	90	USA	1	3	USIS
394	91	FRA	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
395	91	FRA	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
396	91	RUS	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
397	91	RUS	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
398	91	BLR	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
399	91	BLR	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
400	91	ROU	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
401	91	ROU	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
402	91	USA	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
403	91	USA	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
404	91	NLD	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
626	138	KOR	1	1	Members of the National Assembly
405	91	NLD	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
406	91	KAZ	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
407	91	KAZ	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
408	91	SAU	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
409	91	SAU	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
410	91	IRN	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
411	91	IRN	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
412	91	POL	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
413	91	POL	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
414	91	DEU	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
415	91	DEU	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
416	91	UZB	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
417	91	UZB	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
418	91	TJK	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
419	91	TJK	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
420	91	IND	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
421	91	IND	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
422	91	IRQ	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
423	91	IRQ	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
424	91	AUT	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
425	91	AUT	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
426	91	ARM	1	1	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
427	91	ARM	1	2	France, Russia, Belarus, Romania, United States, Netherlands, Kazakhstan, Saudi Arabia, Iran, Poland, Germany, Uzbekistan, Tajikistan, India, Iraq, Austria, Armenia
428	92	USA	1	2	Venezuela, Ecuador, Colombia, Russia, Brazil, Peru, Cuba, Spain, Sweden, China, Germany, United States, Belgium, France, Malaysia
429	92	USA	1	1	Venezuela, Ecuador, Colombia, Russia, Brazil, Peru, Cuba, Spain, Sweden, China, Germany, United States, Belgium, France, Malaysia
430	93	USA	1	1	United States
431	93	USA	1	3	United States
432	93	USA	1	4	United States
433	94	JPN	1	3	Japan, Taiwan
434	94	JPN	1	1	Japan, Taiwan
435	94	TWN	1	3	Japan, Taiwan
436	94	TWN	1	1	Japan, Taiwan
437	95	USA	1	3	Community Health Systems
438	95	CHN	1	3	Community Health Systems
439	96	JPN	1	3	Japan, Taiwan, Russia
440	96	TWN	1	3	Japan, Taiwan, Russia
441	96	RUS	1	3	Japan, Taiwan, Russia
442	97	USA	1	3	United States
443	98	USA	1	2	Contractors of U.S. Transportation Command
444	98	USA	1	3	Contractors of U.S. Transportation Command
445	99	HKG	1	3	Pro-democracy occupy central activists
446	100	USA	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
447	100	USA	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
448	100	GBR	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
449	100	GBR	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
450	100	DEU	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
451	100	DEU	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
452	100	NLD	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
453	100	NLD	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
454	100	BEL	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
455	100	BEL	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
456	100	CHE	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
457	100	CHE	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
458	100	ITA	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
459	100	ITA	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
460	100	RUS	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
461	100	RUS	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
462	100	CHN	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
463	100	CHN	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
464	100	JPN	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
465	100	JPN	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
466	100	IDN	1	1	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
467	100	IDN	1	3	United States, United Kingdom, Germany, Netherlands, Belgium, Switzerland, Italy, Russia, China, Japan, Indonesia
468	101	CHN	1	3	Apple iCloud in China
469	102	USA	1	1	U.S. Department of State
470	103	RUS	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
471	103	RUS	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
472	103	UKR	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
473	103	UKR	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
474	103	POL	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
475	103	POL	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
476	103	LTU	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
477	103	LTU	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
478	103	BLR	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
479	103	BLR	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
480	103	AZE	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
481	103	AZE	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
482	103	KGZ	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
483	103	KGZ	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
484	103	KAZ	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
485	103	KAZ	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
486	103	IRN	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
487	103	IRN	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
488	103	ISR	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
489	103	ISR	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
490	103	GEO	1	3	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
491	103	GEO	1	1	Russia, Ukraine, Poland, Lithuania, Belarus, Azerbaijan, Kyrgyzstan, Kazakhstan, Iran, Israel, Georgia
492	104	USA	1	1	U.S. Postal Service
493	105	USA	1	1	National Oceanic and Atmospheric Agency
494	106	DZA	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
495	106	DZA	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
496	106	AFG	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
497	106	AFG	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
498	106	BEL	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
499	106	BEL	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
500	106	BRA	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
501	106	BRA	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
502	106	FJI	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
503	106	FJI	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
504	106	DEU	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
505	106	DEU	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
506	106	IRN	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
507	106	IRN	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
508	106	IND	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
509	106	IND	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
510	106	IDN	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
511	106	IDN	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
512	106	KIR	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
513	106	KIR	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
514	106	MYS	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
515	106	MYS	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
516	106	PAK	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
517	106	PAK	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
518	106	SYR	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
519	106	SYR	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
520	106	RUS	1	1	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
521	106	RUS	1	3	Algeria, Afghanistan, Belgium, Brazil, Fiji, Germany, Iran, India, Indonesia, Kiribati, Malaysia, Pakistan, Syria, Russia
522	107	CAN	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
523	107	CAN	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
524	107	CHN	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
525	107	CHN	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
526	107	GBR	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
527	107	GBR	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
528	107	FRA	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
529	107	FRA	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
530	107	DEU	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
531	107	DEU	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
532	107	IND	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
533	107	IND	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
534	107	ISR	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
535	107	ISR	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
536	107	USA	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
537	107	USA	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
538	107	KWT	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
539	107	KWT	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
540	107	MEX	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
541	107	MEX	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
542	107	PAK	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
543	107	PAK	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
544	107	QAT	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
545	107	QAT	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
546	107	SAU	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
547	107	SAU	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
548	107	KOR	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
549	107	KOR	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
627	139	NLD	1	1	Dutch Safety Board
550	107	TUR	1	3	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
551	107	TUR	1	1	Canada, China, United Kingdom, France, Germany, India, Israel, United States, Kuwait, Mexico, Pakistan, Qatar, Saudi Arabia, South Korea, Turkey
552	108	USA	7	3	Sony Pictures Entertainment
553	108	PRK	7	3	Sony Pictures Entertainment
554	109	UKR	1	1	Ukraine
555	109	UKR	1	2	Ukraine
556	110	USA	5	3	Las Vegas Sands Corporation
557	111	DEU	3	3	Unnamed German steel mill
558	112	USA	1	3	Anthem
559	113	USA	1	1	Iran, Russia, Pakistan, Afghanistan, India, China, Syria, Mali, Lebanon, Yemen, Algeria, United Arab Emirates, Kenya, United Kingdom, Libya
560	113	USA	1	2	Iran, Russia, Pakistan, Afghanistan, India, China, Syria, Mali, Lebanon, Yemen, Algeria, United Arab Emirates, Kenya, United Kingdom, Libya
561	114	UKR	1	2	Ukraine
562	114	UKR	1	1	Ukraine
563	115	CHN	4	3	GitHub
564	116	USA	1	1	White House, U.S Department of State
565	117	FRA	6	3	TV5 Monde
566	117	RUS	6	3	TV5 Monde
567	117	GBR	6	3	TV5 Monde
568	118	CHN	1	1	India, Thailand, South Korea, Saudi Arabia, Malaysia, United States, Vietnam, Cambodia, Indonesia, Myanmar, China, Laos, Singapore, Phillipines
569	118	CHN	1	3	India, Thailand, South Korea, Saudi Arabia, Malaysia, United States, Vietnam, Cambodia, Indonesia, Myanmar, China, Laos, Singapore, Phillipines
570	119	MYS	1	1	Malaysia, Philippines, India, Indonesia, United States
571	119	PHL	1	1	Malaysia, Philippines, India, Indonesia, United States
572	119	IND	1	1	Malaysia, Philippines, India, Indonesia, United States
573	119	IDN	1	1	Malaysia, Philippines, India, Indonesia, United States
574	119	USA	1	1	Malaysia, Philippines, India, Indonesia, United States
575	120	UKR	1	1	Ukraine
576	121	USA	1	1	United States
577	121	USA	1	3	United States
578	121	USA	1	4	United States
579	122	SAU	1	1	Ministry of Foreign Affairs, Ministry of the Interior, Ministry of Defense
580	122	SAU	1	2	Ministry of Foreign Affairs, Ministry of the Interior, Ministry of Defense
581	123	DEU	1	1	Bundestag
582	124	CHN	1	1	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
583	124	CHN	1	3	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
584	124	CHN	1	4	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
585	124	USA	1	1	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
586	124	USA	1	3	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
587	124	USA	1	4	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
588	124	PHL	1	1	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
589	124	PHL	1	3	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
590	124	PHL	1	4	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
591	124	DEU	1	1	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
592	124	DEU	1	3	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
593	124	DEU	1	4	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
594	124	VNM	1	1	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
595	124	VNM	1	3	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
596	124	VNM	1	4	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
597	124	KHM	1	1	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
598	124	KHM	1	3	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
599	124	KHM	1	4	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
600	124	LAO	1	1	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
601	124	LAO	1	3	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
602	124	LAO	1	4	China, United States, Philippines, Germany, Vietnam, Association of Southeast Asian Nations, Cambodia, Laos
603	125	JPN	1	1	Japan Pension Service
604	126	VNM	\N	1	Vietnam
605	126	VNM	\N	3	Vietnam
606	127	USA	1	2	Pentagon
607	128	IRN	1	1	Iran
608	128	IRN	1	3	Iran
609	129	USA	1	3	United States, United Kingdom, Hong Kong
610	129	GBR	1	3	United States, United Kingdom, Hong Kong
611	129	HKG	1	3	United States, United Kingdom, Hong Kong
612	130	USA	1	1	Office of Personnel Management
613	131	USA	1	2	Joint Chiefs of Staff
614	132	USA	1	3	United Airlines
615	133	USA	1	1	United States, United Kingdom, France
616	133	USA	1	3	United States, United Kingdom, France
617	133	GBR	1	1	United States, United Kingdom, France
618	133	GBR	1	3	United States, United Kingdom, France
619	133	FRA	1	1	United States, United Kingdom, France
620	133	FRA	1	3	United States, United Kingdom, France
621	134	JPN	1	1	Japan
622	134	JPN	1	3	Japan
623	135	KOR	1	1	Seoul Subway System
628	140	ISR	1	1	Saudi Arabia, Israel, Yemen, Venezuela, Iraq, United Kingdom, Afghanistan, Kuwait, Egypt, United Arab Emirates, Turkey, Syria, Iran, Canada, Jordan
629	140	ISR	1	2	Saudi Arabia, Israel, Yemen, Venezuela, Iraq, United Kingdom, Afghanistan, Kuwait, Egypt, United Arab Emirates, Turkey, Syria, Iran, Canada, Jordan
630	141	THA	1	1	Thailand
631	142	USA	1	1	U.S. Department of State
632	143	AUS	1	1	Bureau of Meteorology
633	144	SAU	1	3	Saudi Arabia, United Arab Emirates, Israel, Jordan, Turkey
634	144	ARE	1	3	Saudi Arabia, United Arab Emirates, Israel, Jordan, Turkey
635	144	ISR	1	3	Saudi Arabia, United Arab Emirates, Israel, Jordan, Turkey
636	144	JOR	1	3	Saudi Arabia, United Arab Emirates, Israel, Jordan, Turkey
637	144	TUR	1	3	Saudi Arabia, United Arab Emirates, Israel, Jordan, Turkey
638	145	UKR	3	3	Prikarpattiaoblenergo Electric Company
639	146	IRN	1	1	Israel, Turkey, Qatar, Kuwait, Saudi Arabia, Lebanon, United States
640	146	IRN	1	3	Israel, Turkey, Qatar, Kuwait, Saudi Arabia, Lebanon, United States
641	146	IRN	1	4	Israel, Turkey, Qatar, Kuwait, Saudi Arabia, Lebanon, United States
642	147	MMR	1	1	Myanmar
643	147	MMR	1	4	Myanmar
644	148	AUS	1	4	Australia
645	149	KOR	1	1	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
646	149	KOR	1	3	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
647	149	USA	1	1	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
648	149	USA	1	3	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
649	149	BGD	1	1	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
650	149	BGD	1	3	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
651	149	ISR	1	1	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
652	149	ISR	1	3	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
653	149	USA	1	1	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
654	149	USA	1	3	South Korea, Sony Pictures Entertainment , United States, Bangladesh Bank, Defense companies in Israel and the Middle East, Global banks, U.S. defense contractors
655	150	USA	3	4	The Islamic State Group
656	151	SWE	4	3	Sweden
657	152	CHN	1	4	China, Hong Kong, Taiwan, Myanmar
658	152	CHN	1	1	China, Hong Kong, Taiwan, Myanmar
659	152	HKG	1	4	China, Hong Kong, Taiwan, Myanmar
660	152	HKG	1	1	China, Hong Kong, Taiwan, Myanmar
661	152	TWN	1	4	China, Hong Kong, Taiwan, Myanmar
662	152	TWN	1	1	China, Hong Kong, Taiwan, Myanmar
663	152	MMR	1	4	China, Hong Kong, Taiwan, Myanmar
664	152	MMR	1	1	China, Hong Kong, Taiwan, Myanmar
665	153	ISR	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
666	153	ISR	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
667	153	USA	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
668	153	USA	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
669	153	DNK	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
670	153	DNK	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
671	153	IRN	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
672	153	IRN	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
673	153	GBR	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
674	153	GBR	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
675	153	CAN	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
676	153	CAN	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
677	153	FRA	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
678	153	FRA	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
679	153	DEU	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
680	153	DEU	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
681	153	RUS	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
682	153	RUS	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
683	153	CHN	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
684	153	CHN	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
685	153	SYR	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
686	153	SYR	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
687	153	SAU	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
688	153	SAU	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
689	153	SWE	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
690	153	SWE	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
691	153	ITA	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
692	153	ITA	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
693	153	BHR	1	1	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
694	153	BHR	1	3	Israel, United States, Denmark, Iran, United Kingdom, Canada, France, Germany, Russia, China, Syria, Saudi Arabia, Sweden, Italy, Bahrain
695	154	KOR	1	1	South Korea
696	154	KOR	1	3	South Korea
697	155	CHE	1	3	Switzerland
698	156	BGD	2	1	Bangladesh Central Bank, Tien Phong Bank, Banco Del Austro, Poland
699	156	VNM	2	1	Bangladesh Central Bank, Tien Phong Bank, Banco Del Austro, Poland
700	156	ECU	2	1	Bangladesh Central Bank, Tien Phong Bank, Banco Del Austro, Poland
701	156	POL	2	1	Bangladesh Central Bank, Tien Phong Bank, Banco Del Austro, Poland
702	157	ARE	1	4	United Arab Emirates, United Kingdom
703	158	USA	1	4	Democratic National Committee, Democratic Congressional Campaign Committee
704	158	FRA	1	4	Democratic National Committee, Democratic Congressional Campaign Committee
705	158	DEU	1	4	Democratic National Committee, Democratic Congressional Campaign Committee
706	158	GBR	1	4	Democratic National Committee, Democratic Congressional Campaign Committee
707	159	MMR	1	1	Myanmar, Canada, United States, Germany, India, South Korea, Singapore
708	159	MMR	1	3	Myanmar, Canada, United States, Germany, India, South Korea, Singapore
709	160	USA	1	1	United States, European Union
710	160	USA	1	3	United States, European Union
711	160	USA	1	4	United States, European Union
712	161	IRN	1	1	Ministry of Foreign Affairs, Iran,
713	162	RUS	1	1	Russia, Belgium, Sweden, Iran, China, Rwanda
714	162	RUS	1	2	Russia, Belgium, Sweden, Iran, China, Rwanda
715	162	BEL	1	1	Russia, Belgium, Sweden, Iran, China, Rwanda
716	162	BEL	1	2	Russia, Belgium, Sweden, Iran, China, Rwanda
717	162	SWE	1	1	Russia, Belgium, Sweden, Iran, China, Rwanda
718	162	SWE	1	2	Russia, Belgium, Sweden, Iran, China, Rwanda
719	162	IRN	1	1	Russia, Belgium, Sweden, Iran, China, Rwanda
720	162	IRN	1	2	Russia, Belgium, Sweden, Iran, China, Rwanda
721	162	CHN	1	1	Russia, Belgium, Sweden, Iran, China, Rwanda
722	162	CHN	1	2	Russia, Belgium, Sweden, Iran, China, Rwanda
723	162	RWA	1	1	Russia, Belgium, Sweden, Iran, China, Rwanda
724	162	RWA	1	2	Russia, Belgium, Sweden, Iran, China, Rwanda
725	163	PHL	1	1	Philippines
726	163	PHL	1	3	Philippines
727	164	EGY	1	1	Egypt, Israel
728	164	EGY	1	2	Egypt, Israel
729	164	ISR	1	1	Egypt, Israel
730	164	ISR	1	2	Egypt, Israel
731	165	KOR	1	1	South Korea
732	166	KAZ	1	4	Kazakh dissidents
733	167	AUS	1	4	World Anti-Doping Agency
734	167	CAN	1	4	World Anti-Doping Agency
735	167	NZL	1	4	World Anti-Doping Agency
736	167	GBR	1	4	World Anti-Doping Agency
737	167	USA	1	4	World Anti-Doping Agency
738	168	USA	1	3	Yahoo
739	169	CHN	1	3	China, Taiwan, South Korea, United States, Russia
740	169	TWN	1	3	China, Taiwan, South Korea, United States, Russia
741	169	KOR	1	3	China, Taiwan, South Korea, United States, Russia
742	169	USA	1	3	China, Taiwan, South Korea, United States, Russia
743	169	RUS	1	3	China, Taiwan, South Korea, United States, Russia
744	170	USA	1	4	Council on Foreign Relations, Brookings Institution
745	171	SAU	5	1	General Authority of Civil Aviation of Saudi Arabia
746	172	RUS	5	3	Russia
747	173	KOR	1	2	South Korea
748	174	UKR	5	3	Ukraine
749	175	USA	1	3	Yahoo
750	176	JPN	1	3	Japan, Taiwan
751	176	TWN	1	3	Japan, Taiwan
752	177	UKR	3	3	Ukrenergo
753	178	UKR	1	2	Ukraine Armed Forces
754	179	IRN	\N	\N	South Asian telecommunication providers, Middle Eastern government, aviation, education, and investment organizations
755	180	CZE	1	1	Czech Republic
756	181	NOR	1	1	Norway
757	181	NOR	1	2	Norway
758	182	ITA	1	1	Italy
759	183	SAU	1	1	Saudi Arabia
760	183	SAU	1	3	Saudi Arabia
761	184	ISR	1	2	Israel Defense Force
762	185	MNE	4	1	Montenegro
763	186	UKR	1	3	Ukraine, Russia, Saudi Arabia, Austria
764	187	SGP	1	2	Ministry of Defense
765	188	PRK	3	2	North Korea
766	189	GBR	1	3	Islam Channel
767	190	USA	1	4	The 2016 presidential campaign of Marco Rubio
768	191	USA	1	4	International Association of Athletics Federations
769	192	JPN	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
770	192	JPN	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
771	192	USA	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
772	192	USA	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
773	192	GBR	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
774	192	GBR	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
775	192	IND	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
776	192	IND	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
777	192	CAN	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
778	192	CAN	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
779	192	BRA	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
780	192	BRA	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
781	192	ZAF	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
782	192	ZAF	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
783	192	AUS	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
784	192	AUS	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
785	192	THA	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
786	192	THA	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
787	192	KOR	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
788	192	KOR	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
789	192	FRA	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
790	192	FRA	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
791	192	CHE	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
792	192	CHE	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
793	192	SWE	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
794	192	SWE	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
795	192	FIN	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
796	192	FIN	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
797	192	NOR	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
798	192	NOR	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
799	192	NZL	1	3	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
800	192	NZL	1	1	Japan, United States, United Kingdom, India, Canada, Brazil, South Africa, Australia, Thailand, South Korea, France, Switzerland, Sweden, Finland, Norway, New Zealand
801	194	DNK	1	2	Denmark
802	194	DNK	1	1	Denmark
803	195	FRA	1	4	Emmanuel Macron's 2017 presidential election campaign
804	196	MNE	1	1	Montenegro
1281	378	IND	1	4	\N
805	197	GBR	5	3	FedEx, UK National Health Service, Telefonica, Deutsche Bahn, PetroChina, Hitachi, Renault, Nissan, Sberbank
806	197	GBR	5	1	FedEx, UK National Health Service, Telefonica, Deutsche Bahn, PetroChina, Hitachi, Renault, Nissan, Sberbank
807	198	MEX	1	4	Aristegui Noticias, Carlos Loret de Mola, Mexicans against Corruption and Impunity, Centro PRODH, Mexican Institute for Competitiveness
808	199	PAN	1	4	Panama
809	199	PAN	1	3	Panama
810	200	GBR	1	1	UK Parliament
811	201	USA	1	3	United States
812	202	UKR	5	1	Rosneft, WPP Plc., Maersk, Cie de Saint-Gobain, SNCF, Merck, Mondelez, Port of Rosario, Kyivenergo, The government of Ukraine
813	202	UKR	5	3	Rosneft, WPP Plc., Maersk, Cie de Saint-Gobain, SNCF, Merck, Mondelez, Port of Rosario, Kyivenergo, The government of Ukraine
814	203	USA	1	4	United States
815	204	QAT	6	1	Qatar News Agency
816	205	ISR	1	1	Israel, Saudi Arabia, United States, Jordan, Germany
817	205	ISR	1	3	Israel, Saudi Arabia, United States, Jordan, Germany
818	205	ISR	1	4	Israel, Saudi Arabia, United States, Jordan, Germany
819	205	SAU	1	1	Israel, Saudi Arabia, United States, Jordan, Germany
820	205	SAU	1	3	Israel, Saudi Arabia, United States, Jordan, Germany
821	205	SAU	1	4	Israel, Saudi Arabia, United States, Jordan, Germany
822	205	USA	1	1	Israel, Saudi Arabia, United States, Jordan, Germany
823	205	USA	1	3	Israel, Saudi Arabia, United States, Jordan, Germany
824	205	USA	1	4	Israel, Saudi Arabia, United States, Jordan, Germany
825	205	JOR	1	1	Israel, Saudi Arabia, United States, Jordan, Germany
826	205	JOR	1	3	Israel, Saudi Arabia, United States, Jordan, Germany
827	205	JOR	1	4	Israel, Saudi Arabia, United States, Jordan, Germany
828	205	DEU	1	1	Israel, Saudi Arabia, United States, Jordan, Germany
829	205	DEU	1	3	Israel, Saudi Arabia, United States, Jordan, Germany
830	205	DEU	1	4	Israel, Saudi Arabia, United States, Jordan, Germany
831	206	USA	1	1	United States, United Kingdom, Uzbekistan, South Korea
832	206	USA	1	3	United States, United Kingdom, Uzbekistan, South Korea
833	206	GBR	1	1	United States, United Kingdom, Uzbekistan, South Korea
834	206	GBR	1	3	United States, United Kingdom, Uzbekistan, South Korea
835	206	UZB	1	1	United States, United Kingdom, Uzbekistan, South Korea
836	206	UZB	1	3	United States, United Kingdom, Uzbekistan, South Korea
837	206	KOR	1	1	United States, United Kingdom, Uzbekistan, South Korea
838	206	KOR	1	3	United States, United Kingdom, Uzbekistan, South Korea
839	207	KOR	2	3	Cryptocurrency exchanges in South Korea
840	208	CHE	1	1	Switzerland
841	209	USA	1	3	United States, Saudi Arabia, South Korea
842	209	SAU	1	3	United States, Saudi Arabia, South Korea
843	209	KOR	1	3	United States, Saudi Arabia, South Korea
844	210	BLR	1	1	Belarus
845	211	PRK	4	1	North Korea
846	212	TWN	2	3	Far Eastern International Bank
847	212	KHM	2	3	Far Eastern International Bank
848	212	LKA	2	3	Far Eastern International Bank
849	212	USA	2	3	Far Eastern International Bank
850	213	RUS	1	3	Kaspersky Labs
851	213	USA	1	3	Kaspersky Labs
852	213	ISR	1	3	Kaspersky Labs
853	214	USA	1	\N	United States
854	215	JPN	1	3	Japan, Korea (Republic of), Russian Federation, China, Mitsubishi Group
855	215	KOR	1	3	Japan, Korea (Republic of), Russian Federation, China, Mitsubishi Group
856	215	RUS	1	3	Japan, Korea (Republic of), Russian Federation, China, Mitsubishi Group
857	215	CHN	1	3	Japan, Korea (Republic of), Russian Federation, China, Mitsubishi Group
858	216	MYS	1	1	United States, The Philippines, Asia Pacific Economic Cooperation, Hong Kong, Malaysia
859	216	MYS	1	3	United States, The Philippines, Asia Pacific Economic Cooperation, Hong Kong, Malaysia
860	216	PHL	1	1	United States, The Philippines, Asia Pacific Economic Cooperation, Hong Kong, Malaysia
861	216	PHL	1	3	United States, The Philippines, Asia Pacific Economic Cooperation, Hong Kong, Malaysia
862	216	USA	1	1	United States, The Philippines, Asia Pacific Economic Cooperation, Hong Kong, Malaysia
863	216	USA	1	3	United States, The Philippines, Asia Pacific Economic Cooperation, Hong Kong, Malaysia
864	217	CHN	1	4	Ethnic minorities in China
865	218	UKR	3	1	Ukraine, Japan, Russia, Bulgaria, Turkey
866	218	JPN	3	1	Ukraine, Japan, Russia, Bulgaria, Turkey
867	218	RUS	3	1	Ukraine, Japan, Russia, Bulgaria, Turkey
868	218	BGR	3	1	Ukraine, Japan, Russia, Bulgaria, Turkey
869	218	TUR	3	1	Ukraine, Japan, Russia, Bulgaria, Turkey
870	219	NLD	1	4	Bellingcat
871	220	USA	1	1	Argentina, Brazil, Peru, Ecuador, Brunei, Malaysia
872	221	SAU	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
873	221	IRQ	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
874	221	ARE	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
875	221	GEO	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
876	221	ISR	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
877	221	PAK	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
878	221	TUR	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
879	221	IND	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
880	221	USA	1	1	Saudi Arabia, Iraq, United Arab Emirates, Georgia, Israel, Pakistan, Turkey, India, United States
881	222	CHN	1	3	Moody's Analytics, Siemens, Trimble
882	222	USA	1	3	Moody's Analytics, Siemens, Trimble
883	223	ETH	1	4	Ethiopian dissidents
884	225	USA	1	1	United States
885	225	USA	1	3	United States
886	227	KOR	1	4	European Ice Hockey Federation, International Ski Federation, International Biathlon Union, International Bobsleigh and Skeleton Federation, International Luge Federation
887	228	LBN	1	2	United States, Canada, Germany, Lebanon, France
888	228	LBN	1	4	United States, Canada, Germany, Lebanon, France
889	229	RUS	1	1	Russian Federation
890	230	USA	1	1	United States, Canada, Australia, Japan, China, Republic of Korea, Taiwan, Thailand, Russia, India, Israel, Iran
891	230	USA	1	3	United States, Canada, Australia, Japan, China, Republic of Korea, Taiwan, Thailand, Russia, India, Israel, Iran
892	231	KOR	3	4	Republic of Korea
893	233	KOR	\N	1	Republic of Korea, Japan, Vietnam
894	233	KOR	\N	3	Republic of Korea, Japan, Vietnam
895	234	DEU	1	1	Germany
896	235	USA	1	1	\N
897	236	CHN	1	4	Uighurs
898	237	USA	1	3	United States
899	237	USA	1	1	United States
900	239	DEU	1	1	Germany
901	240	AUS	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
902	240	AUS	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
903	240	AUS	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
904	240	CAN	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
905	240	CAN	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
906	240	CAN	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
907	240	CHN	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
908	240	CHN	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
909	240	CHN	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
910	240	DNK	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
911	240	DNK	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
912	240	DNK	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
913	240	DEU	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
914	240	DEU	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
915	240	DEU	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
916	240	IRL	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
917	240	IRL	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
918	240	IRL	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
919	240	ISR	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
920	240	ISR	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
921	240	ISR	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
1282	378	MNG	1	1	\N
922	240	ITA	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
923	240	ITA	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
924	240	ITA	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
925	240	JPN	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
926	240	JPN	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
927	240	JPN	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
928	240	MYS	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
929	240	MYS	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
930	240	MYS	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
931	240	NLD	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
932	240	NLD	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
933	240	NLD	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
934	240	NOR	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
935	240	NOR	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
936	240	NOR	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
937	240	POL	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
938	240	POL	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
939	240	POL	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
940	240	SGP	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
941	240	SGP	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
942	240	SGP	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
943	240	ESP	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
944	240	ESP	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
945	240	ESP	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
946	240	SWE	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
947	240	SWE	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
948	240	SWE	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
1036	247	AFG	1	4	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1037	247	AUS	1	1	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
949	240	CHE	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
950	240	CHE	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
951	240	CHE	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
952	240	TUR	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
953	240	TUR	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
954	240	TUR	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
955	240	GBR	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
956	240	GBR	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
957	240	GBR	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
958	240	USA	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
959	240	USA	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
960	240	USA	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
961	240	IRN	1	1	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
962	240	IRN	1	4	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
963	240	IRN	1	3	United States, United Nations, UNICEF, Australia, Canada, China, Denmark, Germany, Ireland, Israel, Italy, Japan, Malaysia, Netherlands, Norway, Poland, Singapore, Republic of Korea, Spain, Sweden, Switzerland, Turkey, United Kingdom
964	241	GBR	3	4	Islamic State Group
965	242	AFG	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
966	242	AFG	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
967	242	CAN	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
968	242	CAN	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
969	242	CHL	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
970	242	CHL	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
971	242	DNK	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
972	242	DNK	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
973	242	DJI	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
974	242	DJI	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
975	242	EGY	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1038	247	AUS	1	4	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1283	378	MNG	1	4	\N
976	242	EGY	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
977	242	DEU	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
978	242	DEU	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
979	242	IND	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
980	242	IND	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
981	242	IRN	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
982	242	IRN	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
983	242	IRQ	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
984	242	IRQ	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
985	242	ISR	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
986	242	ISR	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
987	242	JOR	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
988	242	JOR	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
989	242	KWT	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
990	242	KWT	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
991	242	MAR	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
992	242	MAR	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
993	242	OMN	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
994	242	OMN	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
995	242	QAT	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
996	242	QAT	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
997	242	RUS	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
998	242	RUS	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
999	242	SAU	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1000	242	SAU	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1039	247	DEU	1	1	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1284	379	BHR	1	3	Bapco
1285	379	IRN	1	3	Bapco
1001	242	SRB	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1002	242	SRB	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1003	242	SOM	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1004	242	SOM	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1005	242	KOR	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1006	242	KOR	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1007	242	SYR	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1008	242	SYR	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1009	242	ARE	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1010	242	ARE	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1011	242	GBR	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1012	242	GBR	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1013	242	USA	1	1	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1014	242	USA	1	4	Palestine, Egypt, Jordan, United Arab Emirates, Saudi Arabia, Djibouti, Qatar, Chile, Lebonon, Somalia, Iraq, Morocco, Syria, India, Iran, Canada, United States, United Kingdom, Germany, Israel, Afghanistan, Serbia, Russia, Oman, Kuwait, South Korea, Denmark
1015	243	RUS	3	3	Worldwide, United States, United Kingdom, Ukraine
1016	244	JPN	1	3	Japan
1017	245	AUS	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1018	245	BGD	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1019	245	BRA	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1020	245	CAN	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1021	245	CHN	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1022	245	FRA	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1023	245	DEU	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1024	245	GTM	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1025	245	IND	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1026	245	JPN	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1027	245	THA	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1028	245	GBR	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1029	245	USA	1	3	United States, United Kingdom, India, Thailand, Guatemala, Germany, France, Canada, Brazil, China, Bangladesh, Thailand, Hong Kong, Japan, Australia,
1030	246	CHN	1	3	United States, United Kingdom, Japan, South Korea, China, Hong Kong, Universities in Hong Kong
1031	246	JPN	1	3	United States, United Kingdom, Japan, South Korea, China, Hong Kong, Universities in Hong Kong
1032	246	KOR	1	3	United States, United Kingdom, Japan, South Korea, China, Hong Kong, Universities in Hong Kong
1033	246	GBR	1	3	United States, United Kingdom, Japan, South Korea, China, Hong Kong, Universities in Hong Kong
1034	246	USA	1	3	United States, United Kingdom, Japan, South Korea, China, Hong Kong, Universities in Hong Kong
1035	247	AFG	1	1	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1040	247	DEU	1	4	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1041	247	IND	1	1	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1042	247	IND	1	4	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1043	247	IRQ	1	1	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1044	247	IRQ	1	4	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1045	247	PAK	1	1	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1046	247	PAK	1	4	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1047	247	ARE	1	1	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1048	247	ARE	1	4	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1049	247	USA	1	1	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1050	247	USA	1	4	Pakistan, Afghanistan, India, Iraq, United Arab Emirates, United States, Australia, Germany
1051	248	KOR	1	4	South Korea
1052	249	IRQ	1	3	Iraq, Pakistan, Israel, United Kingdom
1053	249	ISR	1	3	Iraq, Pakistan, Israel, United Kingdom
1054	249	PAK	1	3	Iraq, Pakistan, Israel, United Kingdom
1055	249	GBR	1	3	Iraq, Pakistan, Israel, United Kingdom
1056	250	IND	1	1	India
1057	250	IND	1	3	India
1058	251	USA	1	3	United States
1059	252	KOR	1	1	South Korea
1060	253	JPN	\N	1	South Korea, Japan
1061	253	JPN	\N	3	South Korea, Japan
1062	253	JPN	\N	4	South Korea, Japan
1063	253	KOR	\N	1	South Korea, Japan
1064	253	KOR	\N	3	South Korea, Japan
1065	253	KOR	\N	4	South Korea, Japan
1066	254	DEU	1	3	Germany
1067	255	QAT	1	1	Qatar
1068	256	USA	1	3	United States
1069	257	MNG	1	1	Mongolia
1070	258	TUR	1	3	Turkey,
1071	259	USA	1	4	United States
1072	260	FRA	1	3	Russia, France, The Netherlands, Switzerland, Germany, Ukraine
1073	260	DEU	1	3	Russia, France, The Netherlands, Switzerland, Germany, Ukraine
1074	260	NLD	1	3	Russia, France, The Netherlands, Switzerland, Germany, Ukraine
1075	260	RUS	1	3	Russia, France, The Netherlands, Switzerland, Germany, Ukraine
1076	260	CHE	1	3	Russia, France, The Netherlands, Switzerland, Germany, Ukraine
1077	260	UKR	1	3	Russia, France, The Netherlands, Switzerland, Germany, Ukraine
1078	261	USA	1	3	United States
1079	262	IND	1	4	India
1080	263	KHM	1	1	Singapore, Cambodia
1081	263	KHM	1	4	Singapore, Cambodia
1082	263	SGP	1	1	Singapore, Cambodia
1083	263	SGP	1	4	Singapore, Cambodia
1084	264	AUS	1	4	Australia
1085	265	KHM	1	1	Cambodia
1086	265	KHM	1	3	Cambodia
1087	266	UKR	3	3	Ukraine
1088	267	DEU	1	3	Germany
1089	268	USA	1	1	Candidates for the U.S. Congress
1090	269	SGP	1	3	SingHealth
1091	270	USA	3	3	United States
1092	271	USA	1	1	United States
1093	272	SAU	1	4	Yahya Assiri
1094	273	USA	1	3	United States
1095	274	USA	1	1	United States, Spain, Russian Federation, United Kingdom
1096	275	CHN	1	1	United States, Kenya, Mongolia, Brazil
1097	275	CHN	1	3	United States, Kenya, Mongolia, Brazil
1098	276	AUS	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1099	276	CAN	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1100	276	CHN	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1101	276	ISR	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1102	276	JPN	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1103	276	CHE	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1104	276	TUR	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1105	276	GBR	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1106	276	USA	1	4	Australia, Canada, China, Israel, Japan, Switzerland, Turkey, United Kingdom, United States
1107	277	USA	1	3	AMC Theatres
1108	278	GBR	1	3	Mammoth Screen
1109	278	PRK	1	3	Mammoth Screen
1110	279	USA	1	3	United States
1111	280	USA	1	1	United States
1112	281	CHN	1	1	China
1113	281	CHN	1	3	China
1114	282	CAN	1	4	Omar Abdulaziz
1115	282	SAU	1	4	Omar Abdulaziz
1116	283	PRK	2	3	United States, Mexico, Chile, Brazil, Uruguay, Poland, Turkey, Bangladesh, Malaysia, Vietnam, Russia, Phillipines, Taiwan
1117	284	CAN	7	4	Canadian Centre for Ethics in Sport
1118	285	CHE	7	4	Court of Arbitration for Sport
1119	285	USA	7	4	Court of Arbitration for Sport
1120	286	CHE	1	4	Federation Internationale de Football Association (FIFA)
1121	286	USA	1	4	Federation Internationale de Football Association (FIFA)
1122	287	NLD	1	1	Organization for the Prohibition of Chemical Weapons
1123	287	AUS	1	1	Organization for the Prohibition of Chemical Weapons
1124	287	CAN	1	1	Organization for the Prohibition of Chemical Weapons
1125	287	NZL	1	1	Organization for the Prohibition of Chemical Weapons
1126	287	RUS	1	1	Organization for the Prohibition of Chemical Weapons
1127	287	USA	1	1	Organization for the Prohibition of Chemical Weapons
1128	287	GBR	1	1	Organization for the Prohibition of Chemical Weapons
1129	288	USA	7	4	U.S. Anti-Doping Agency
1130	289	USA	1	3	Westinghouse Electric Company
1131	290	USA	1	3	Aerospace companies based in Arizona, Massachusetts, and Oregon
1132	291	AUS	\N	3	Austal Ltd
1133	292	CHN	1	3	\N
1134	292	USA	1	3	\N
1135	293	UKR	1	1	Ukraine
1136	294	MEX	1	4	Mexican journalists
1137	295	DEU	7	1	Germany
1138	295	DEU	7	4	Germany
1139	296	USA	1	3	Marriott International Inc
1140	296	CHN	1	3	Marriott International Inc
1141	297	UKR	1	1	Ukraine
1142	298	AUS	\N	1	Australia
1143	299	AUS	\N	1	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1144	299	AUS	\N	3	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1145	299	EGY	\N	1	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1146	299	EGY	\N	3	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1147	299	IRQ	\N	1	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1148	299	IRQ	\N	3	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1149	299	NOR	\N	1	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1150	299	NOR	\N	3	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1151	299	SAU	\N	1	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1152	299	SAU	\N	3	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1153	299	KOR	\N	1	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1154	299	KOR	\N	3	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1155	299	ESP	\N	1	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1156	299	ESP	\N	3	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1157	299	TUR	\N	1	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1158	299	TUR	\N	3	Saudi Arabia, Egypt, Turkey, Iraq, Spain, Norway, Australia, South Korea
1159	300	USA	1	1	United States
1160	301	USA	1	1	European Union, United Nations, American Federation of Labor and Congress of Industrial Organizations
1161	302	USA	1	3	Networks and clients of Hewlett Packard Enterprise, IBM, Fujitsu, Tata Consultancy Services, NTT Data, Dimension Data, Computer Sciences Corporation, and DXC Technology
1162	303	ITA	1	3	Saipem
1163	304	KOR	7	1	South Korea
1164	304	KOR	7	4	South Korea
1165	305	IRN	1	3	United States, South Korea, Canada, Lebanon , United Arab Emirates
1166	306	USA	1	4	Democratic National Committee
1167	307	ARE	1	1	Qatar, Turkey, Yemen
1168	307	ARE	1	4	Qatar, Turkey, Yemen
1169	308	DEU	1	3	Center for Strategic and International Studies, German Council on Foreign Relations, The Aspen Institutes in Europe, The German Marshall Fund
1170	309	NOR	1	3	Visma
1171	310	USA	1	3	\N
1172	311	RUS	3	3	Russia
1173	312	RUS	4	1	Russia
1174	313	CAN	1	4	University of Hawaii, University of Washington, Massachusetts Institute of Technology , Pennsylvania State University, Duke University
1175	313	CAN	1	3	University of Hawaii, University of Washington, Massachusetts Institute of Technology , Pennsylvania State University, Duke University
1176	313	USA	1	4	University of Hawaii, University of Washington, Massachusetts Institute of Technology , Pennsylvania State University, Duke University
1177	313	USA	1	3	University of Hawaii, University of Washington, Massachusetts Institute of Technology , Pennsylvania State University, Duke University
1178	314	RUS	\N	1	Singapore, Russia, United Kingdom
1179	314	RUS	\N	3	Singapore, Russia, United Kingdom
1180	314	SGP	\N	1	Singapore, Russia, United Kingdom
1181	314	SGP	\N	3	Singapore, Russia, United Kingdom
1182	314	GBR	\N	1	Singapore, Russia, United Kingdom
1183	314	GBR	\N	3	Singapore, Russia, United Kingdom
1184	315	IDN	1	1	Indonesia
1185	316	GBR	1	1	British Post Office and local government networks
1186	317	DEU	5	3	Bayer Pharmaceuticals
1187	318	HKG	1	4	Amnesty International Hong Kong
1188	319	USA	1	3	Belgium, Luxembourg, The Philippines, and Vietnam
1189	320	HKG	1	4	Hong Kong
1190	321	IRN	3	2	Iranian rocket and missile launch systems
1191	322	USA	5	3	U.S. private sector
1192	324	RUS	1	3	Yandex
1193	325	DEU	1	3	Germany
1194	326	RUS	1	3	\N
1195	327	USA	1	3	United States
1196	328	USA	\N	3	\N
1197	329	BHR	3	1	Bahrain
1198	329	BHR	3	3	Bahrain
1199	330	CHN	1	1	United States, France, Japan, Singapore, United Kingdom, Hong Kong
1200	330	CHN	1	3	United States, France, Japan, Singapore, United Kingdom, Hong Kong
1201	331	AUS	1	\N	\N
1202	333	FRA	\N	1	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1203	333	FRA	\N	3	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1204	333	ZAF	\N	1	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1205	333	ZAF	\N	3	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1206	333	PRK	\N	1	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1207	333	PRK	\N	3	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1208	333	GBR	\N	1	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1209	333	GBR	\N	3	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1210	333	USA	\N	1	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1211	333	USA	\N	3	French Ministry for Europe and European Affairs, Ministry of Foreign and European Affairs of the Slovak Republic, Stanford University, Sina, Foreign ministry of the South African government
1212	334	CZE	1	1	Foreign Ministry of the Czech Republic
1213	335	CHN	1	4	China
1214	336	USA	\N	3	\N
1215	337	CHN	1	4	\N
1216	338	AUS	1	4	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1217	338	AUS	1	3	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1218	338	CAN	1	4	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1219	338	CAN	1	3	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1220	338	CHE	1	4	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1221	338	CHE	1	3	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1222	338	GBR	1	4	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1223	338	GBR	1	3	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1224	338	USA	1	4	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1225	338	USA	1	3	United States, United Kingdom, Australia, Canada, Hong Kong, Switzerland
1226	339	USA	\N	3	Unnamed U.S.-based entities
1227	340	CHN	1	4	Tibet
1228	340	CHN	1	1	Tibet
1229	341	CHN	1	4	Tibetans , Uighurs
1230	341	CHN	1	1	Tibetans , Uighurs
1231	342	FRA	1	3	Airbus
1232	343	JPN	1	3	Japanese organizations
1233	344	EGY	1	4	Egyptian journalists, academics, lawyers, opposition politicians, and human rights activists
1234	345	CHN	\N	\N	\N
1235	346	CHN	1	\N	\N
1236	347	USA	1	4	A U.S. presidential campaign, government officials, journalists, and prominent expatriate Iranians
1237	347	USA	1	1	A U.S. presidential campaign, government officials, journalists, and prominent expatriate Iranians
1238	348	USA	1	1	An unnamed U.S. presidential campaign
1239	349	MAR	1	4	Maati Monjib, an academic and activist, and Abdessadak El Bouchattaoui, a human rights lawyer
1240	350	RUS	1	1	Russian speakers, as well as diplomatic and government institutions in Eastern Europe
1241	351	SAU	\N	\N	Saudi Arabian dissidents, , Foreign journalists
1242	352	USA	1	3	\N
1243	353	IRN	5	1	Iran
1244	354	USA	1	1	Ministries of foreign affairs of three European countries and an EU country embassy in the United States
1245	355	CHN	1	3	Avast
1246	356	IRN	1	2	Military, government, scientific organizations, and universities in the Middle East and across the world
1247	356	IRN	1	1	Military, government, scientific organizations, and universities in the Middle East and across the world
1248	356	IRN	1	4	Military, government, scientific organizations, and universities in the Middle East and across the world
1249	357	GEO	3	1	Georgian government, courts, nongovernmental organizations, media, and businesses
1250	357	GEO	3	3	Georgian government, courts, nongovernmental organizations, media, and businesses
1251	357	GEO	3	4	Georgian government, courts, nongovernmental organizations, media, and businesses
1252	358	UZB	1	4	Uzbek activists and dissidents
1253	358	DEU	1	4	Uzbek activists and dissidents
1254	359	RUS	\N	3	\N
1255	359	RUS	\N	2	\N
1256	360	IND	1	1	Indian Space Research Organization
1257	361	IND	1	1	Noncritical devices in an Indian nuclear power plant
1258	362	USA	1	4	National Association of Manufacturers
1259	363	USA	1	1	U.S. government,
1260	363	USA	1	3	U.S. government,
1261	364	KOR	1	\N	South Korean macOS users
1262	365	IRN	1	3	Industrial control systems manufacturers, suppliers, and maintainers
1263	366	CHN	1	1	Numerous Kazakh government officials and private individuals and some Chinese individuals
1264	367	CHN	\N	\N	\N
1265	368	UKR	1	1	Ukrainian government entities
1266	369	CHN	1	3	Japanese organizations with subsidiaries in China
1267	369	JPN	1	3	Japanese organizations with subsidiaries in China
1268	370	HKG	4	4	Hong Kong protesters
1269	370	HKG	4	3	Hong Kong protesters
1270	371	IRN	5	3	Oil companies in the Middle East
1271	372	VNM	1	3	BMW and Hyundai
1272	373	KHM	1	1	Cambodian government
1273	374	CHN	1	3	Telecom companies in Africa, Europe, and Southeast Asia
1274	375	CHN	\N	\N	\N
1275	376	CHN	1	1	Governments and managed service providers in the U.S., Brazil, China, France, Germany, Italy, Mexico, Portugal, Spain, and the United Kingdom
1276	376	CHN	1	3	Governments and managed service providers in the U.S., Brazil, China, France, Germany, Italy, Mexico, Portugal, Spain, and the United Kingdom
1277	377	ARE	1	4	Millions of individuals in the UAE and globally
1278	378	CHN	1	1	\N
1279	378	CHN	1	4	\N
1280	378	IND	1	1	\N
1286	380	PRK	2	3	Cryptocurrency exchanges
1287	381	USA	1	3	The U.S. electrical grid
1288	382	UKR	1	3	Burisma
1289	383	CHN	1	3	Mitsubishi Electric employees
1290	383	JPN	1	3	Mitsubishi Electric employees
1291	384	SAU	1	3	Jeff Bezos
1292	384	SAU	1	4	Jeff Bezos
1293	385	USA	1	1	Employees of the U.S. government
1294	386	USA	\N	\N	\N
1295	387	IRQ	1	1	Government organizations and companies across the Middle East and Europe
1296	387	IRQ	1	3	Government organizations and companies across the Middle East and Europe
1297	387	IRQ	1	4	Government organizations and companies across the Middle East and Europe
1298	387	TUR	1	1	Government organizations and companies across the Middle East and Europe
1299	387	TUR	1	3	Government organizations and companies across the Middle East and Europe
1300	387	TUR	1	4	Government organizations and companies across the Middle East and Europe
1301	388	SAU	1	4	Ben Hubbard
1302	389	IRN	1	4	Academics, researchers, and dissidents in the United States, Israel, Saudi Arabia, Europe, the UK, and possibly elsewhere.
1303	389	IRN	1	1	Academics, researchers, and dissidents in the United States, Israel, Saudi Arabia, Europe, the UK, and possibly elsewhere.
1304	390	USA	1	1	U.S. government employees and possibly Westat employees
1305	390	USA	1	3	U.S. government employees and possibly Westat employees
1306	391	HKG	1	4	Universities in Hong Kong
1307	392	UKR	3	1	Ukrainian national security targets
1308	393	JPN	1	3	Japanese defense contractors
1309	394	MYS	1	1	Malaysian government officials
1310	395	AUT	1	1	Austrian Foreign Ministry
1311	396	ISR	1	2	Israeli Defense Forces (IDF) soldiers
1312	397	ISR	1	3	Private companies in numerous countries
1313	397	SAU	1	3	Private companies in numerous countries
1314	397	USA	1	3	Private companies in numerous countries
1315	397	IRN	1	3	Private companies in numerous countries
1316	398	USA	1	1	U.S. government agencies, U.S. companies
1317	398	USA	1	3	U.S. government agencies, U.S. companies
1318	399	JPN	\N	\N	Japan, Russian Federation, Republic of Korea
1319	399	RUS	\N	\N	Japan, Russian Federation, Republic of Korea
1320	399	KOR	\N	\N	Japan, Russian Federation, Republic of Korea
1321	400	JPN	1	4	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1322	400	JPN	1	3	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1323	400	JPN	1	1	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1324	400	RUS	1	4	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1325	400	RUS	1	3	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1326	400	RUS	1	1	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1327	400	KOR	1	4	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1328	400	KOR	1	3	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1329	400	KOR	1	1	Japanese, Russian, and South Korean civil society, private sector, and government entities.
1330	401	MNG	1	1	Government of Mongolia
1331	402	RUS	1	1	Likely Armenian government officials
1332	402	RUS	1	4	Likely Armenian government officials
1333	403	MNG	\N	\N	Mongolia
1334	404	UKR	1	4	Ukrainian citizens
1335	405	IND	\N	\N	India
1336	406	IND	1	\N	Likely Indian government or civil society targets based on past targeting.
1337	407	ARE	1	3	Targets across sectors and throughout the world, but especially defense sector and the United Arab Emirates.
1338	407	ARE	1	1	Targets across sectors and throughout the world, but especially defense sector and the United Arab Emirates.
1339	407	ARE	1	4	Targets across sectors and throughout the world, but especially defense sector and the United Arab Emirates.
1340	407	ARE	1	2	Targets across sectors and throughout the world, but especially defense sector and the United Arab Emirates.
1341	408	KOR	1	4	World Health Organization
1342	409	HKG	1	4	Hong Kong citizens with iPhones
1343	409	HKG	1	3	Hong Kong citizens with iPhones
1344	410	CHN	1	1	Multiple entities across the world.
1345	410	CHN	1	3	Multiple entities across the world.
1346	410	CHN	1	4	Multiple entities across the world.
1347	411	PRK	1	1	North Koreans and North Koreanâ€“focused professionals
1348	412	USA	1	3	Saudi Arabian citizens in the Untied States
1349	413	CHN	\N	\N	Tibetans
1350	414	CHN	\N	\N	\N
1351	415	CHE	1	\N	World Health Organization (WHO)
1352	416	AUS	5	3	Infrastructure used by foreign-based cybercriminals
1353	417	AUS	5	3	\N
1354	418	SYR	1	4	Arabic speakers in Syria and surrounding region
1355	419	CHN	1	1	Wuhan government, Chinese Ministry of Emergency Management
1356	420	POL	6	1	Polandâ€™s War Studies University
1357	420	POL	6	2	Polandâ€™s War Studies University
1358	421	VNM	1	\N	Google Play Store
1359	422	VNM	\N	\N	Vietnamese government officials
1360	423	VNM	1	1	Vietnamese government officials
1361	424	TWN	3	3	CPC Corporation
1362	425	ISR	3	3	Israeli water utilities
1363	426	AUS	1	1	\N
1364	426	AUS	1	3	\N
1365	427	KAZ	2	3	Global financial institutions
1366	427	UZB	2	3	Global financial institutions
1367	427	KGZ	2	3	Global financial institutions
1368	428	CHN	1	3	COVID-19 Research Organizations
1369	428	CHN	1	1	COVID-19 Research Organizations
1370	429	IND	1	3	Central Asian Businesses
1371	429	IND	1	1	Central Asian Businesses
1372	429	PAK	1	3	Central Asian Businesses
1373	429	PAK	1	1	Central Asian Businesses
1374	429	BGD	1	3	Central Asian Businesses
1375	429	BGD	1	1	Central Asian Businesses
1376	430	IRN	3	3	Shahid Rajaee Port in Iran
1377	431	IND	1	3	Telecommunication providers in South Asia
1378	431	PAK	1	3	Telecommunication providers in South Asia
1379	431	BGD	1	3	Telecommunication providers in South Asia
1380	431	LKA	1	3	Telecommunication providers in South Asia
1381	431	NPL	1	3	Telecommunication providers in South Asia
1382	432	TWN	1	3	Video game companies in Asia, including Taiwan and South Korea
1383	432	KOR	1	3	Video game companies in Asia, including Taiwan and South Korea
1384	433	KWT	\N	3	Air transportation and government agencies in Kuwait and Saudi Arabia
1385	433	KWT	\N	1	Air transportation and government agencies in Kuwait and Saudi Arabia
1386	433	SAU	\N	3	Air transportation and government agencies in Kuwait and Saudi Arabia
1387	433	SAU	\N	1	Air transportation and government agencies in Kuwait and Saudi Arabia
1388	434	POL	1	1	Central Asian and Eastern European ministries of foreign affairs and parliament
1389	434	CZE	1	1	Central Asian and Eastern European ministries of foreign affairs and parliament
1390	434	SVK	1	1	Central Asian and Eastern European ministries of foreign affairs and parliament
1391	434	KAZ	1	1	Central Asian and Eastern European ministries of foreign affairs and parliament
1392	435	DEU	1	3	German critical infrastructure
1393	436	USA	1	3	Exim mail server users
1394	436	USA	1	1	Exim mail server users
1395	436	USA	1	2	Exim mail server users
1396	436	USA	1	4	Exim mail server users
1397	436	FRA	1	3	Exim mail server users
1398	436	FRA	1	1	Exim mail server users
1399	436	FRA	1	2	Exim mail server users
1400	436	FRA	1	4	Exim mail server users
1401	436	DEU	1	3	Exim mail server users
1402	436	DEU	1	1	Exim mail server users
1403	436	DEU	1	2	Exim mail server users
1404	436	DEU	1	4	Exim mail server users
1405	436	GBR	1	3	Exim mail server users
1406	436	GBR	1	1	Exim mail server users
1407	436	GBR	1	2	Exim mail server users
1408	436	GBR	1	4	Exim mail server users
1409	436	NLD	1	3	Exim mail server users
1410	436	NLD	1	1	Exim mail server users
1411	436	NLD	1	2	Exim mail server users
1412	436	NLD	1	4	Exim mail server users
1413	437	UKR	1	1	Ukrainian government officials
1414	438	CZE	1	3	European aerospace and defense firms
1415	438	POL	1	3	European aerospace and defense firms
1416	438	DEU	1	3	European aerospace and defense firms
1417	439	AUS	1	1	Australian government agencies and private companies
1418	439	AUS	1	3	Australian government agencies and private companies
1419	439	AUS	1	4	Australian government agencies and private companies
1420	440	ISR	3	1	Israel
1421	441	USA	1	3	Private Companies, Governments, Nongovernmental Organizations, Individual Dissidents, Clergy, Democratic and Human Rights Activists
1422	441	USA	1	1	Private Companies, Governments, Nongovernmental Organizations, Individual Dissidents, Clergy, Democratic and Human Rights Activists
1423	441	USA	1	4	Private Companies, Governments, Nongovernmental Organizations, Individual Dissidents, Clergy, Democratic and Human Rights Activists
1424	442	VAT	\N	1	Vatican City, Pontifical Institute for Foreign Missions, Hong Kong Study Mission to China
1425	442	VAT	\N	4	Vatican City, Pontifical Institute for Foreign Missions, Hong Kong Study Mission to China
1426	443	LVA	6	3	Latvia, Lithuania, Poland
1427	443	LTU	6	3	Latvia, Lithuania, Poland
1428	443	POL	6	3	Latvia, Lithuania, Poland
1429	444	POL	\N	1	Websites and NATO-affiliated officials
1430	444	POL	\N	3	Websites and NATO-affiliated officials
1431	444	LTU	\N	1	Websites and NATO-affiliated officials
1432	444	LTU	\N	3	Websites and NATO-affiliated officials
1433	444	LVA	\N	1	Websites and NATO-affiliated officials
1434	444	LVA	\N	3	Websites and NATO-affiliated officials
1435	444	UKR	\N	1	Websites and NATO-affiliated officials
1436	444	UKR	\N	3	Websites and NATO-affiliated officials
1437	445	GBR	1	1	UK Trade Minister
1438	446	TWN	1	1	Government agencies, Private sector companies, Think tanks
1439	446	TWN	1	3	Government agencies, Private sector companies, Think tanks
1440	446	TWN	1	4	Government agencies, Private sector companies, Think tanks
1441	447	USA	1	1	U.S. government agencies, U.S. companies
1442	447	USA	1	3	U.S. government agencies, U.S. companies
1443	448	RUS	3	1	Russia
1444	449	ISR	1	1	Defense companies
1445	449	ISR	1	3	Defense companies
1446	450	TWN	1	1	Taiwanese government agencies and email accounts
1447	451	TWN	1	1	Taiwanese government agencies and officialsâ€™ email accounts
1448	279	USA	1	1	U.S. defense contractors
1449	452	ARG	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1493	454	USA	1	1	Iranian expats and dissidents, North American and Israeli organizations
1494	454	ISR	1	4	Iranian expats and dissidents, North American and Israeli organizations
1495	454	ISR	1	3	Iranian expats and dissidents, North American and Israeli organizations
1450	452	BRA	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1451	452	BGD	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1452	452	BIH	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1453	452	BGR	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1454	452	CHL	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1455	452	CRI	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1456	452	ECU	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1457	452	GHA	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1458	452	IND	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1459	452	IDN	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1460	452	JPN	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1461	452	JOR	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1462	452	KEN	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1463	452	KWT	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1464	452	MYS	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1465	452	MLT	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1466	452	MEX	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1467	452	MOZ	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1468	452	NPL	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1496	454	ISR	1	1	Iranian expats and dissidents, North American and Israeli organizations
1497	455	TGO	1	4	Togolese opposition politicians, Togolese religious leaders
1498	456	USA	1	1	Individuals associated with the U.S. election
1469	452	NIC	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1470	452	NGA	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1471	452	PAK	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1472	452	PAN	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1473	452	PER	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1474	452	PHL	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1475	452	SGP	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1476	452	ZAF	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1477	452	KOR	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1478	452	ESP	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1479	452	TWN	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1480	452	TZA	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1481	452	TGO	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1482	452	TUR	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1483	452	UGA	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1484	452	URY	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1485	452	VNM	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1486	452	ZMB	2	3	Argentina, Brazil, Bangladesh, Bosnia and Herzegovina, Bulgaria, Chile, Costa Rica, Ecuador, Ghana, India, Indonesia, Japan, Jordan, Kenya, Kuwait, Malaysia, Malta, Mexico, Mozambique, Nepal, Nicaragua, Nigeria, Parkistan, Panama, Peru, Philippines, Singapore, South Africa, South Korea, Spain, Taiwan, Tanzania, Togo, Turkey, Uganda, Uruguay, Vietnam, Zambia
1487	453	PRK	1	1	UN officials, including those affiliated with the UN Security Council
1488	454	IRN	1	4	Iranian expats and dissidents, North American and Israeli organizations
1489	454	IRN	1	3	Iranian expats and dissidents, North American and Israeli organizations
1490	454	IRN	1	1	Iranian expats and dissidents, North American and Israeli organizations
1491	454	USA	1	4	Iranian expats and dissidents, North American and Israeli organizations
1492	454	USA	1	3	Iranian expats and dissidents, North American and Israeli organizations
1499	456	USA	1	4	Individuals associated with the U.S. election
1500	457	USA	1	1	Individuals associated with the U.S. election
1501	457	USA	1	4	Individuals associated with the U.S. election
1502	458	USA	1	1	Individuals associated with the U.S. government or upcoming election
1503	458	USA	1	4	Individuals associated with the U.S. government or upcoming election
1504	459	USA	1	1	Organizations and individuals associated with U.S. politics
1505	459	USA	1	4	Organizations and individuals associated with U.S. politics
1506	460	USA	\N	1	U.S. government and private companies
1507	460	USA	\N	3	U.S. government and private companies
1508	461	IRN	1	4	Iranian expats and dissidents
1509	462	AZE	1	1	Azerbaijani government networks
1510	463	USA	1	1	U.S. government
1511	464	CHN	1	\N	Entities in India, Kazakhstan, Kyrgyzstan, Malaysia, Russia, and Ukraine
1512	465	IRN	1	4	Network technology providers and organizations working with refugees in the Middle East
1513	465	IRN	1	3	Network technology providers and organizations working with refugees in the Middle East
1514	466	DEU	1	4	Dissidents, human rights workers, journalists, and private companies in Germany
1515	466	DEU	1	3	Dissidents, human rights workers, journalists, and private companies in Germany
1516	467	RUS	3	4	Computers on the TrickBot network, which is controlled by Russian hackers
1517	468	NOR	1	1	Norwegian politicians and parliament employees
1518	469	IRN	1	3	Universities in the United States, Denmark, the Netherlands, Singapore, Sweden, and the United Kingdom
1519	470	USA	1	1	Individuals connected to the 2020 U.S. elections
1520	470	USA	1	4	Individuals connected to the 2020 U.S. elections
1521	471	ISR	1	3	Israeli organizations
1522	472	JPN	1	3	Japanese companies involved in COVID-19 vaccine development
1523	473	RUS	1	3	Russian aerospace and defense companies
1524	474	RUS	1	3	Tokyo Olympics organizers, logistics services, and sponsors
1525	475	USA	1	1	U.S. military and defense computer networks
1526	475	USA	1	2	U.S. military and defense computer networks
1527	476	USA	1	1	U.S. computer networks
1528	477	USA	1	3	Experts and think tanks in the United States, Japan, and South Korea
1529	477	USA	1	4	Experts and think tanks in the United States, Japan, and South Korea
1530	477	JPN	1	3	Experts and think tanks in the United States, Japan, and South Korea
1531	477	JPN	1	4	Experts and think tanks in the United States, Japan, and South Korea
1532	477	KOR	1	3	Experts and think tanks in the United States, Japan, and South Korea
1533	477	KOR	1	4	Experts and think tanks in the United States, Japan, and South Korea
1534	478	IRN	1	4	Think20 Summit and Munich Security Conference attendees
1535	479	MMR	\N	4	Nongovernmental organizations in Myanmar
1536	480	MMR	1	4	Nongovernmental organizations in Myanmar
1537	481	VNM	1	4	Internet users in Vietnam and Southeast Asia
1538	482	PRK	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1539	483	RUS	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1540	484	USA	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1541	484	CAN	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1542	484	FRA	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1543	484	IND	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1544	484	KOR	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1545	485	USA	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1546	485	CAN	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1547	485	FRA	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1548	485	IND	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1549	485	KOR	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1550	486	PRK	1	3	Pharmaceutical companies and vaccine researchers in the United States, Canada, France, India, and South Korea
1551	487	USA	1	1	U.S. government networks
1552	488	KOR	1	3	South Korean visitors to government and banking websites
1553	489	JPN	1	3	Japan-linked companies and managed service providers abroad
1554	490	VNM	1	3	Apple MacOS users, likely foreign but working in Vietnam
1555	490	VNM	1	4	Apple MacOS users, likely foreign but working in Vietnam
1556	491	PRK	1	3	Companies involved in vaccine development including Johnson & Johnson and Novavax in the United States; AstraZeneca in the United Kingdom; and Genexine, Shin Poong Pharmaceutical Co., and Celltrion in South Korea
1557	492	VNM	2	3	French and Vietnamese companies and government agencies
1558	492	VNM	2	1	French and Vietnamese companies and government agencies
1559	493	RUS	1	1	\N
1560	494	CHN	1	1	Mongolian government agencies and a national data center
1561	495	USA	1	1	More than eighteen thousand SolarWinds customers
1562	495	USA	1	3	More than eighteen thousand SolarWinds customers
1563	495	USA	1	2	More than eighteen thousand SolarWinds customers
1564	495	CAN	1	1	More than eighteen thousand SolarWinds customers
1565	495	CAN	1	3	More than eighteen thousand SolarWinds customers
1566	495	CAN	1	2	More than eighteen thousand SolarWinds customers
1567	495	GBR	1	1	More than eighteen thousand SolarWinds customers
1568	495	GBR	1	3	More than eighteen thousand SolarWinds customers
1569	495	GBR	1	2	More than eighteen thousand SolarWinds customers
1570	495	DEU	1	1	More than eighteen thousand SolarWinds customers
1571	495	DEU	1	3	More than eighteen thousand SolarWinds customers
1572	495	DEU	1	2	More than eighteen thousand SolarWinds customers
1573	496	CHN	1	3	African Union
1574	496	CHN	1	1	African Union
1575	497	UAE	1	3	Al Jazeera employees
1576	498	CHN	1	3	Online gambling firms
1577	499	USA	1	3	Malwarebytesâ€™ employees,
1578	500	PRK	1	3	Cybersecurity research community
1579	500	PRK	1	4	Cybersecurity research community
1580	501	CAN	3	4	Cybercriminals behind NetWalker ransomware
1581	502	POL	3	4	EMOTET cybercriminal group
1582	502	DEU	3	4	EMOTET cybercriminal group
1583	502	NLD	3	4	EMOTET cybercriminal group
1584	502	FRA	3	4	EMOTET cybercriminal group
1585	502	LTU	3	4	EMOTET cybercriminal group
1586	502	UKR	3	4	EMOTET cybercriminal group
1587	502	GBR	3	4	EMOTET cybercriminal group
1588	502	USA	3	4	EMOTET cybercriminal group
1589	503	ISR	1	4	South Sudanese citizens
1590	504	USA	1	1	U.S. Department of Agricultureâ€™s National Finance Center
1591	505	QAT	1	1	Devices belonging to Qatarâ€™s royal family
1592	506	IRN	1	4	Internal dissidents, opposition forces, self-proclaimed Islamic State advocates, and Kurds, among others
1593	507	IRN	1	4	Internal dissidents, opposition forces, self-proclaimed Islamic State advocates, and Kurds, among others
1594	508	ARE	1	1	United Arab Emirates government agencies and likely the broader Middle East
1595	509	PAK	1	1	Electoral officials in Kashmir and authorities linked to Pakistanâ€™s nuclear agencies and military
1596	509	PAK	1	2	Electoral officials in Kashmir and authorities linked to Pakistanâ€™s nuclear agencies and military
1597	510	PAK	1	1	Electoral officials in Kashmir and authorities linked to Pakistanâ€™s nuclear agencies and military
1598	510	PAK	1	2	Electoral officials in Kashmir and authorities linked to Pakistanâ€™s nuclear agencies and military
1599	511	FRA	1	3	Fifteen entities, including Franceâ€™s Ministry of Justice, that used Centreonâ€™s outdated, open-source services
1600	512	USA	1	3	Pfizer
1601	513	PRK	2	3	Cryptocurrency trading firms, various individuals, and financial services institutions
1602	513	PRK	2	4	Cryptocurrency trading firms, various individuals, and financial services institutions
1603	514	NLD	1	4	Iranian political dissidents in the Netherlands, Germany, India, and Sweden
1604	515	UKR	4	1	Security Service of Ukraine and other government websites
1605	516	UKR	1	1	Ukrainian governmentâ€™s document management system
1606	517	VNM	1	4	Vietnamese human rights activists
1607	518	PRK	1	3	Defense firms in more than a dozen countries
1608	519	CHN	1	4	Tibetan organizations and the Tibetan diaspora
1609	520	IND	3	1	Ten distinct Indian power-sector organizations
1610	521	IND	1	3	Indian vaccine makers Bharat Biotech and the Serum Institute of India
1611	522	CHN	1	4	Various industry sectors, including state and local governments, universities, defense contractors, law firms, medical researchers, think tanks, and others
1612	522	CHN	1	3	Various industry sectors, including state and local governments, universities, defense contractors, law firms, medical researchers, think tanks, and others
1613	522	CHN	1	1	Various industry sectors, including state and local governments, universities, defense contractors, law firms, medical researchers, think tanks, and others
1614	523	USA	1	4	Various industry sectors, including state and local governments, universities, defense contractors, law firms, medical researchers, think tanks, and others
1615	523	USA	1	3	Various industry sectors, including state and local governments, universities, defense contractors, law firms, medical researchers, think tanks, and others
1616	523	USA	1	1	Various industry sectors, including state and local governments, universities, defense contractors, law firms, medical researchers, think tanks, and others
1617	524	AUS	1	1	Western Australiaâ€™s parliamentary email network
1618	525	AZE	1	4	Organizations in Azerbaijan, Israel, Saudi Arabia, and the United Arab Emirates
1619	526	CHN	1	3	Linux servers and endpoints
1620	527	UKR	1	1	â€œThe highest institutions of state power in Ukraineâ€
1621	528	USA	1	3	People working in telecommunications companies in Southeast Asia, Europe, and the United States
1622	529	USA	1	4	Uyghur activists, journalists, and dissidents living in the United States, Australia, Canada, Kazakhstan, Syria, Turkey, and other countries
1623	529	AUS	1	4	Uyghur activists, journalists, and dissidents living in the United States, Australia, Canada, Kazakhstan, Syria, Turkey, and other countries
1624	529	CAN	1	4	Uyghur activists, journalists, and dissidents living in the United States, Australia, Canada, Kazakhstan, Syria, Turkey, and other countries
1625	529	KAZ	1	4	Uyghur activists, journalists, and dissidents living in the United States, Australia, Canada, Kazakhstan, Syria, Turkey, and other countries
1626	529	SYR	1	4	Uyghur activists, journalists, and dissidents living in the United States, Australia, Canada, Kazakhstan, Syria, Turkey, and other countries
1627	529	TUR	1	4	Uyghur activists, journalists, and dissidents living in the United States, Australia, Canada, Kazakhstan, Syria, Turkey, and other countries
1628	530	USA	1	4	Less than twenty-five senior medical professionals at a variety of institutions in the United States and Israel
1629	530	ISR	1	4	Less than twenty-five senior medical professionals at a variety of institutions in the United States and Israel
1630	531	VNM	1	1	Vietnamese government, military, and civil society institutions along with comparable institutions in Thailand
1631	531	VNM	1	2	Vietnamese government, military, and civil society institutions along with comparable institutions in Thailand
1632	531	VNM	1	4	Vietnamese government, military, and civil society institutions along with comparable institutions in Thailand
1633	532	LBN	1	4	Job seekers in Lebanon
1634	533	ZAF	1	3	South African shipping companies
1635	534	JPN	1	3	Over two hundred Japanese businesses and research institutes
1636	534	JPN	1	4	Over two hundred Japanese businesses and research institutes
1637	535	UKR	1	1	Ukrainian officials
1638	536	USA	1	1	U.S. government agencies and contractors
1639	536	USA	1	3	U.S. government agencies and contractors
1640	537	POL	1	1	The communications systems of east European governments
1641	537	LTU	1	1	The communications systems of east European governments
1642	537	LVA	1	1	The communications systems of east European governments
1643	537	UKR	1	1	The communications systems of east European governments
1644	537	BLR	1	1	The communications systems of east European governments
1645	538	RUS	1	2	Russian nuclear submarine engineering group
1646	539	IND	1	2	Indian military service members
1647	540	USA	1	1	U.S. Agency for International Development (USAID)
1648	540	USA	1	4	U.S. Agency for International Development (USAID)
1649	541	CHN	1	4	Uyghurs living in Pakistan and China
1650	542	KOR	1	1	South Korean Ministry of Trade, Industry, and Energy; South Korean Ministry of Foreign Affairs; Consulate of South Korea in Hong Kong; and the Embassy of Sri Lanka in Seoul
1651	543	MMR	1	1	Visitors to Myanmar's presidential webpage
1652	543	MMR	1	4	Visitors to Myanmar's presidential webpage
1653	544	CHN	1	1	A South Asian foreign ministry
1654	545	RUS	1	3	Cloud and enterprise computing companies and government agencies that use their services
1655	546	UKR	1	1	Ukrainian secret service and other government agencies
1656	547	RUS	1	1	Russian government officials
1657	548	NLD	1	1	The Netherlands' National Police Corps
1658	549	KOR	1	3	South Korean corporations
1659	550	AFG	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1660	550	AFG	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1661	550	AFG	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1662	550	IND	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1663	550	IND	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1664	550	IND	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1665	550	KAZ	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1666	550	KAZ	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1667	550	KAZ	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1668	550	KGZ	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1669	550	KGZ	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1670	550	KGZ	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1671	550	PAK	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1672	550	PAK	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1673	550	PAK	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1674	550	TJK	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1675	550	TJK	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1676	550	TJK	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1677	550	UZB	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1678	550	UZB	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1679	550	UZB	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1680	551	AFG	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1730	568	RUS	1	4	Government agencies in the United States, Belarus, Canada, Mongolia, and Russia
1681	551	AFG	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1682	551	AFG	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1683	551	IND	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1684	551	IND	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1685	551	IND	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1686	551	KAZ	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1687	551	KAZ	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1688	551	KAZ	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1689	551	KGZ	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1690	551	KGZ	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1691	551	KGZ	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1692	551	PAK	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1693	551	PAK	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1694	551	PAK	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1695	551	TJK	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1696	551	TJK	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1697	551	TJK	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1698	551	UZB	1	3	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1699	551	UZB	1	1	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1700	551	UZB	1	2	Aerospace, mining, research, telecommunications, government, and military organizations in Afghanistan, India, Kazakhstan, Kyrgyzstan, Pakistan, Tajikistan, and Uzbekistan.
1701	552	KOR	1	4	Korean Atomic Energy Research Institute (KAERI)
1702	553	POL	1	1	Polish members of parliament
1703	554	NOR	1	1	Norwegian government and its IT system
1704	555	IND	1	1	Indian government agencies and energy providers
1705	555	IND	1	3	Indian government agencies and energy providers
1706	556	AFG	1	1	Afghan National Security Council
1707	557	AFG	1	1	Organizations in Afghanistan, Krygzstan, and Uzbekistan.
1708	557	KGZ	1	1	Organizations in Afghanistan, Krygzstan, and Uzbekistan.
1709	557	UZB	1	1	Organizations in Afghanistan, Krygzstan, and Uzbekistan.
1710	558	PHL	4	4	Two Philippine opposition news outlets, Bulatlat and Altermidya
1711	559	USA	1	4	Engineers in the United States and Europe
1712	560	USA	1	4	Republican National Committee
1713	561	NPL	1	1	Governments, academics, and research and development institutions across Nepal, the Philippines, Taiwan, and Hong Kong
1714	561	NPL	1	4	Governments, academics, and research and development institutions across Nepal, the Philippines, Taiwan, and Hong Kong
1715	561	PHL	1	1	Governments, academics, and research and development institutions across Nepal, the Philippines, Taiwan, and Hong Kong
1716	561	PHL	1	4	Governments, academics, and research and development institutions across Nepal, the Philippines, Taiwan, and Hong Kong
1717	561	PHL	1	1	Governments, academics, and research and development institutions across Nepal, the Philippines, Taiwan, and Hong Kong
1718	561	PHL	1	4	Governments, academics, and research and development institutions across Nepal, the Philippines, Taiwan, and Hong Kong
1719	561	HKG	1	1	Governments, academics, and research and development institutions across Nepal, the Philippines, Taiwan, and Hong Kong
1720	561	HKG	1	4	Governments, academics, and research and development institutions across Nepal, the Philippines, Taiwan, and Hong Kong
1721	562	UKR	6	2	Ukrainian government websites and emails
1722	563	GBR	1	4	Researchers in the United Kingdom focused on the Middle East
1723	563	GBR	1	3	Researchers in the United Kingdom focused on the Middle East
1724	564	MMR	1	1	Government agencies in Myanmar, Nepal, and the Philippines
1725	564	NPL	1	1	Government agencies in Myanmar, Nepal, and the Philippines
1726	564	PHL	1	1	Government agencies in Myanmar, Nepal, and the Philippines
1727	565	USA	1	2	Individuals in the defense industry in the United States and United Kingdom
1728	566	USA	1	3	U.S. oil and gas companies
1729	567	FRA	1	4	Home router systems in France
1794	598	IRN	1	3	An unidentified Asian airline
1731	568	RUS	1	3	Government agencies in the United States, Belarus, Canada, Mongolia, and Russia
1732	568	RUS	1	1	Government agencies in the United States, Belarus, Canada, Mongolia, and Russia
1733	569	CHN	1	3	Southeast Asian telecommunication companies and their customers
1734	569	CHN	1	4	Southeast Asian telecommunication companies and their customers
1735	569	CHN	1	1	Southeast Asian telecommunication companies and their customers
1736	569	CHN	1	4	Southeast Asian telecommunication companies and their customers.
1737	569	CHN	1	3	Southeast Asian telecommunication companies and their customers.
1738	569	CHN	1	1	Southeast Asian telecommunication companies and their customers.
1739	570	IRN	1	4	Reformist politicians in Iran
1740	571	ISR	1	1	Israeli government agencies
1741	572	IND	1	3	Air India
1742	573	TWN	1	3	Manufacturing companies in Taiwan and South Korea.
1743	573	KOR	1	3	Manufacturing companies in Taiwan and South Korea.
1744	574	SVK	1	1	Slovakian diplomats
1745	575	ISR	1	3	Israeli software companies
1746	576	ISR	1	3	Israeli software companies
1747	577	PRK	1	4	Visitors to the Daily NK website
1748	578	USA	1	3	An unidentified U.S. computer retailer
1749	579	USA	1	3	U.S. universities and media companies
1750	579	USA	1	4	U.S. universities and media companies
1751	580	IDN	1	2	Indonesian intelligence agencies
1752	581	IND	1	4	Indian media organizations
1753	582	AFG	1	3	Roshan and other major Afghan telecommunication companies
1754	582	AFG	1	3	Roshan, a major Afghan telecommunication company
1755	583	BRA	1	3	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1756	583	BRA	1	1	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1757	583	IDN	1	3	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1758	583	IDN	1	1	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1759	583	RUS	1	3	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1760	583	RUS	1	1	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1761	583	THA	1	3	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1762	583	THA	1	1	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1763	583	TUR	1	3	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1764	583	TUR	1	1	Roshan, a major Afghan telecommunication company, as well asgovernment agencies in Brazil, Indonesia, Russia, Thailand, and Turkey
1765	584	IRN	\N	3	Aerospace and telecommunication companies across the United States, Russia, Europe, and the Middle East.
1766	585	USA	1	3	Aerospace and telecommunication companies across the United States, Russia, the Middle East, and Europe
1767	585	RUS	1	3	Aerospace and telecommunication companies across the United States, Russia, the Middle East, and Europe
1768	586	USA	1	4	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1769	586	USA	1	1	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1770	586	GBR	1	4	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1771	586	GBR	1	1	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1772	586	IND	1	4	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1773	586	IND	1	1	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1774	586	DEU	1	4	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1775	586	DEU	1	1	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1776	586	JPN	1	4	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1777	586	JPN	1	1	More than fourteen thousand Gmail users who work as activists, journalists, or national security professionals.
1778	587	USA	1	3	IT companies, diplomatic missions, and defense contractors in the United States.
1779	588	USA	5	4	REvil, DarkSide ransomware operators and affiliates.
1780	589	KOR	1	4	A Latvian technology company and a South Korean think tank
1781	590	USA	2	3	Critical infrastructure across the United States and Australia.
1782	590	USA	2	4	Critical infrastructure across the United States and Australia.
1783	590	AUS	2	3	Critical infrastructure across the United States and Australia.
1784	590	AUS	2	4	Critical infrastructure across the United States and Australia.
1785	591	USA	1	4	A U.S. newspaper owned by Lee Enterprises.
1786	592	USA	1	4	Organizations related to the U.S. electoral process and news outlets.
1787	592	USA	1	1	Organizations related to the U.S. electoral process and news outlets.
1788	593	CHN	1	2	Chinese hacking groups
1789	594	KOR	1	4	South Korean journalists and North Korean defectors
1790	594	PRK	1	4	South Korean journalists and North Korean defectors
1791	595	KOR	1	3	Engineers were targeted in the hopes that Lazarus Group would access the systems of South Korean engineering and defense companies.
1792	596	FRA	1	4	French civil society organizations with significant foreign ties.
1793	597	IRN	1	\N	Telecommunication companies in Asia and the Middle East
1795	599	ISR	1	3	Israeli companies and government agencies
1796	599	ISR	1	1	Israeli companies and government agencies
1797	600	YEM	1	4	Kamel Jendoubi
1798	601	ARE	1	4	Hanan Elatr
1799	601	SAU	1	4	Hanan Elatr
1800	602	AFG	1	1	Afghan government and military officials
1801	602	AFG	1	2	Afghan government and military officials
1802	603	POL	1	4	Ewa Wrzosek, Krzysztof Brezja, and Roman Giertych
1803	604	JPN	1	3	Japanese defense, media, and telecommunication companies
1804	605	RUS	1	1	Russian diplomats in Asia
1805	606	PAK	1	2	Pakistan's Ministry of Defense, the National Defense University of Islamabad, the University of Veterinary and Anmial Sciencesâ€™ Faculty of Bio-Science, the Karachi HEJ Research institute, and Salim Habib University.
1806	606	PAK	1	4	Pakistan's Ministry of Defense, the National Defense University of Islamabad, the University of Veterinary and Anmial Sciencesâ€™ Faculty of Bio-Science, the Karachi HEJ Research institute, and Salim Habib University.
1807	607	SLV	1	\N	Journalists and nongovernmental organizations in El Salvador
1808	608	PRK	2	3	Cryptocurrency start-ups and exchanges
1809	609	UKR	5	1	Ukrainian government and IT sector systems
1810	610	UKR	6	1	Over seventy Ukrainian government websites
1811	611	CHN	1	1	Academic institutions, government research organizations, religious groups, cryptocurrency exchanges, and other financial and civil society organizations.
1812	611	CHN	1	4	Academic institutions, government research organizations, religious groups, cryptocurrency exchanges, and other financial and civil society organizations.
1813	611	CHN	1	3	Academic institutions, government research organizations, religious groups, cryptocurrency exchanges, and other financial and civil society organizations.
1814	612	CHN	1	3	A transportation company, as well as other targets
1815	613	ISR	1	4	An activist in Israel
1816	614	ISR	1	1	Government institutions in the Middle East
1817	615	GHA	1	4	Political dissidents and opposition leaders in Ghana
1818	616	ISR	1	1	Mayors and other local officials in Israel.
1819	617	DEU	1	3	German companies
1820	618	DEU	1	3	Pharmaceutical and technology companies in Germany
1821	619	UKR	1	1	Government, military, nongovernment organizations, judiciary, law enforcement, and nonprofit groups in Ukraine
1822	619	UKR	1	4	Government, military, nongovernment organizations, judiciary, law enforcement, and nonprofit groups in Ukraine
1823	620	TUR	1	1	Turkish government entities
1824	621	TWN	1	3	Financial departments of Taiwanese private sector companies
1825	622	PSE	1	4	\N
1826	623	GBR	1	3	The email accounts of several journalists working for News Corp headquarters, News Technology Services, Dow Jones, News UK, and the New York Post
1827	623	GBR	1	4	The email accounts of several journalists working for News Corp headquarters, News Technology Services, Dow Jones, News UK, and the New York Post
1828	625	KOR	1	1	The International Atomic Energy Agency and Korea Aerospace Industries, a South Korean defense contractor
1829	626	IND	1	4	Indian human rights activists, human rights defenders, academics, and lawyers
1830	627	AUS	1	4	Australian media outlet
1831	628	USA	1	1	American defense contractors
1832	628	USA	1	3	American defense contractors
1833	629	UKR	4	1	Ukrainian banks and defense ministry
1834	629	UKR	4	3	Ukrainian banks and defense ministry
1835	630	BHR	1	4	Bahraini activists, including a lawyer, an online journalist, and a mental health counselor
1836	631	IRN	1	3	VMware Horizon servers
1837	632	TWN	1	3	Taiwanâ€™s financial sector
1838	633	UKR	5	1	Latvian, Lithuanian, and Ukrainian computer systems owned by banks and government contractors, as well as systems used by the defense, aviation, and IT sectors
1839	633	UKR	5	4	Latvian, Lithuanian, and Ukrainian computer systems owned by banks and government contractors, as well as systems used by the defense, aviation, and IT sectors
1840	610	UKR	4	1	The websites of the Ukrainian parliament, Ministry of Foreign Affairs, Council of Ministers, and the Security Service of Ukraine
1841	634	UKR	5	1	Ukrainian, Latvian, and Lithuanian computer systems owned by banks and government contractors, as well as systems used by the defense, aviation, and IT sectors.
1842	634	UKR	5	3	Ukrainian, Latvian, and Lithuanian computer systems owned by banks and government contractors, as well as systems used by the defense, aviation, and IT sectors.
1843	635	POL	1	2	Ukrainian and Polish military personnel
1844	635	UKR	1	2	Ukrainian and Polish military personnel
1845	636	UKR	4	3	Moscow Stock Exchange and Sberbank websites
1846	637	RUS	4	1	Russian infrastructure and financial services
1847	637	RUS	4	3	Russian infrastructure and financial services
1848	638	UKR	3	1	Users of Viasat's satellite broadband service in Eastern and Central Europe
1849	638	UKR	3	3	Users of Viasat's satellite broadband service in Eastern and Central Europe
1850	638	UKR	3	2	Users of Viasat's satellite broadband service in Eastern and Central Europe
1851	639	UKR	1	1	Search entities, internet service providers (ISPs), and European diplomatic missions mostly located in East and Southeast Asia.
1852	639	UKR	1	3	Search entities, internet service providers (ISPs), and European diplomatic missions mostly located in East and Southeast Asia.
1853	640	UKR	1	1	Ukrainian state entities
1854	641	USA	1	1	The networks of at least six U.S. state governments
1855	642	TUR	1	1	Entities in Turkey and the Arabian Peninsula
1856	643	UKR	3	1	Ukrainian critical infrastructure and government systems
1857	644	CAN	1	3	Asus Routers in countries including the United States, Canada, India, Italy, and Russia
1858	644	IND	1	3	Asus Routers in countries including the United States, Canada, India, Italy, and Russia
1859	644	ITA	1	3	Asus Routers in countries including the United States, Canada, India, Italy, and Russia
1860	644	RUS	1	3	Asus Routers in countries including the United States, Canada, India, Italy, and Russia
1861	644	USA	1	3	Asus Routers in countries including the United States, Canada, India, Italy, and Russia
1862	645	UKR	1	1	Ukrainian state bodies
1863	646	USA	1	3	Over 250 individuals working for 10 different news media, domain registrars, web hosting providers, and software vendors
1864	646	USA	1	4	Over 250 individuals working for 10 different news media, domain registrars, web hosting providers, and software vendors
1865	647	UKR	1	1	Ukrainian government officials
1866	648	UKR	4	3	Ukrainian internet service provider Ukrtelecom
1867	649	HUN	1	1	Hungarian Foreign Ministry
1868	650	HUN	1	1	Hungary's foreign ministry networks
1869	651	IND	1	1	Indian government and military officials
1870	651	IND	1	2	Indian government and military officials
1871	652	JOR	1	4	Four Jordanian human rights defenders, lawyers, and journalists
1872	653	RUS	1	1	Government agencies of EU member states
1873	653	UKR	1	1	Government agencies of EU member states
1874	654	USA	1	1	Government, legal, religious, and nongovernmental organizations in Asia, Europe, and North America
1875	654	USA	1	4	Government, legal, religious, and nongovernmental organizations in Asia, Europe, and North America
1876	655	UKR	1	1	Ukrainian government and civil society organizations
1877	655	UKR	1	4	Ukrainian government and civil society organizations
1878	656	IND	1	1	Indian power-grid assets, a national emergency response system, and the Indian subsidiary of a multinational logistics company
1879	656	IND	1	3	Indian power-grid assets, a national emergency response system, and the Indian subsidiary of a multinational logistics company
1880	657	ISR	1	1	Israeli individuals including a group of high-profile targets working for defense, law enforcement, and emergency services organizations
1881	658	USA	1	1	Ukrainian institutions including media organizations and government institutions and think tanks in the United States and the European Union involved in foreign policy
1882	658	USA	1	4	Ukrainian institutions including media organizations and government institutions and think tanks in the United States and the European Union involved in foreign policy
1883	658	UKR	1	1	Ukrainian institutions including media organizations and government institutions and think tanks in the United States and the European Union involved in foreign policy
1884	658	UKR	1	4	Ukrainian institutions including media organizations and government institutions and think tanks in the United States and the European Union involved in foreign policy
1885	659	UKR	3	3	High-voltage electrical substations in Ukraine
1886	660	CHN	1	3	Telecommunication companies, internet service providers, and the data services sector
1887	661	KOR	1	3	South Korean chemical sector organizations
1888	662	PRK	2	3	Users of decentralized finance platform Ronin Network
1889	662	USA	2	3	Users of decentralized finance platform Ronin Network
1890	663	ESP	1	1	The identified victims include the president of the Catalan government, members of the European Parliament, Catalan legislators, and activists
1891	663	ESP	1	4	The identified victims include the president of the Catalan government, members of the European Parliament, Catalan legislators, and activists
1892	664	GBR	1	1	UK government officials, including the office of Prime Minister Boris Johnson
1893	665	PRK	2	3	Cryptocurrency company employees
1894	666	KOR	1	4	Journalists and the former director of South Koreaâ€™s National Intelligence Service
1895	667	UKR	5	3	A Ukrainian transportation and logistics provider
1896	668	UKR	3	1	Government network in Vinnytsia
1897	669	UKR	3	4	Major Ukrainian broadcasting company
1898	670	RUS	1	1	Russian officialsâ€™ computer systems
1899	670	RUS	1	2	Russian officialsâ€™ computer systems
1900	671	PRK	2	3	Specialized engineering companies with customers in the military and energy sectors
1901	672	UKR	5	3	Ukrainian agricultural firm
1902	673	RUS	1	1	Diplomatic organizations in the Americas, Asia, and Europe
1903	674	RUS	1	3	A defense and cybersecurity organization in the Baltics
1904	675	UKR	1	4	Ukrainian users of Chrome, Edge and Firefox browsers
1905	676	RUS	4	1	Russian and Belarusian websites were targeted, including those belonging to government, military, media, finance, energy, retail, mining, manufacturing, chemicals, production, technology, advertisements, agriculture, transportation, and political parties.
1906	676	RUS	4	3	Russian and Belarusian websites were targeted, including those belonging to government, military, media, finance, energy, retail, mining, manufacturing, chemicals, production, technology, advertisements, agriculture, transportation, and political parties.
1907	676	RUS	4	4	Russian and Belarusian websites were targeted, including those belonging to government, military, media, finance, energy, retail, mining, manufacturing, chemicals, production, technology, advertisements, agriculture, transportation, and political parties.
1908	677	USA	1	3	Technology and manufacturing companies in Asia, Europe, and North America.
1909	678	UKR	1	1	Ukrainian organizations
1910	679	USA	1	1	Telecommunications providers, government systems, postal and logistic system, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1911	679	USA	1	3	Telecommunications providers, government systems, postal and logistic system, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1912	679	USA	1	4	Telecommunications providers, government systems, postal and logistic system, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1913	680	IND	1	1	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1914	680	IND	1	3	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
2015	730	JPN	2	3	Japanese cryptocurrency businesses
1915	680	IND	1	4	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1916	680	MMR	1	1	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1917	680	MMR	1	3	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1918	680	MMR	1	4	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1919	680	KOR	1	1	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1920	680	KOR	1	3	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1921	680	KOR	1	4	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1922	680	TUR	1	1	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1923	680	TUR	1	3	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1924	680	TUR	1	4	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1925	680	USA	1	1	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1926	680	USA	1	3	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1927	680	USA	1	4	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1928	680	VNM	1	1	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1929	680	VNM	1	3	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1930	680	VNM	1	4	Telecommunications providers, government systems, postal and logistic systems, and others in the United States, Hong Kong, India, Myanmar, South Korea, Turkey, and Vietnam
1931	681	JOR	1	1	Government officials at Jordanâ€™s foreign ministry
1932	682	RUS	1	1	Two research institutes run by Rostec
1933	683	IRN	2	3	Boston Children's Hospital
1934	684	CHN	1	4	Tibetan organizations and Tibetans living abroad
1935	685	AUS	1	4	Australian telecommunications networks and a group of Palauan users
1936	686	USA	1	3	Public and private telecommunications providers and network service providers in the United States.
1937	687	AUS	1	1	Government, education, and telecommunication organizations in Southeast Asia and Australia
1938	687	AUS	1	3	Government, education, and telecommunication organizations in Southeast Asia and Australia
1939	688	UKR	1	3	Ukrainian media stations
1940	689	CHN	1	3	Telecommunications companies, financial institutions, and governments operating in Asia, Europe, and Southeast Asia
1941	689	CHN	1	1	Telecommunications companies, financial institutions, and governments operating in Asia, Europe, and Southeast Asia
1942	690	IRN	1	1	Government officials and Middle Eastern energy and telecommunications organizations
1943	690	IRN	1	4	Government officials and Middle Eastern energy and telecommunications organizations
1944	691	IND	3	4	Human rights activists in Pune, India
1945	692	UKR	3	4	The computer systems of the St. Petersburg Economic Forum
1946	694	CAN	1	4	Individual suspects within Canadian police investigations.
1947	695	LBN	1	4	UN peacekeeping force in Lebanon
1948	695	LBN	1	2	UN peacekeeping force in Lebanon
1949	696	USA	2	3	Various industries, but primarily public health organizations in the United States
1950	697	PAK	1	1	The government, military, and energy sectors in Pakistan
1951	698	USA	1	4	U.S. political reporters and White House correspondents
1952	699	THA	1	4	Pro-democracy organizations and activists in Thailand
1953	700	BEL	1	2	Belgian Defense Ministry
1954	701	BEL	1	1	Belgian Federal Public Service Interior
1955	702	BEL	1	1	Belgian Federal Public Service Interior
1956	704	UKR	1	1	Ukrainian Azov Regiment and their supporters
1957	704	UKR	1	4	Ukrainian Azov Regiment and their supporters
1958	705	PRK	1	1	Czech Republic, Poland, and other EU countries
1959	706	KOR	1	1	South Korean defense, education, medical, and energy companies and government agencies
1960	706	KOR	1	4	South Korean defense, education, medical, and energy companies and government agencies
1961	706	KOR	1	3	South Korean defense, education, medical, and energy companies and government agencies
1962	707	ALB	5	1	Albanian government networks
1963	707	IRN	5	1	Albanian government networks
1964	707	USA	5	1	Albanian government networks
1965	708	PAK	1	1	Military personnel, government officials, employees of human rights and other nonprofit organizations, and students in Afghanistan, India, Pakistan, Saudi Arabia, and the UAE
1966	708	PAK	1	4	Military personnel, government officials, employees of human rights and other nonprofit organizations, and students in Afghanistan, India, Pakistan, Saudi Arabia, and the UAE
1967	709	AFG	1	1	Manufacturers of military products and military contractors in Afghanistan and Eastern Europe
1968	709	AFG	1	2	Manufacturers of military products and military contractors in Afghanistan and Eastern Europe
1969	710	AFG	1	1	Industrial plants, design bureaus, research institutes, and government organizations in Afghanistan, Belarus, Russia, and Ukraine.
1970	710	AFG	1	3	Industrial plants, design bureaus, research institutes, and government organizations in Afghanistan, Belarus, Russia, and Ukraine.
1971	710	BLR	1	1	Industrial plants, design bureaus, research institutes, and government organizations in Afghanistan, Belarus, Russia, and Ukraine.
1972	710	BLR	1	3	Industrial plants, design bureaus, research institutes, and government organizations in Afghanistan, Belarus, Russia, and Ukraine.
1973	710	RUS	1	1	Industrial plants, design bureaus, research institutes, and government organizations in Afghanistan, Belarus, Russia, and Ukraine.
1974	710	RUS	1	3	Industrial plants, design bureaus, research institutes, and government organizations in Afghanistan, Belarus, Russia, and Ukraine.
1975	710	UKR	1	1	Industrial plants, design bureaus, research institutes, and government organizations in Afghanistan, Belarus, Russia, and Ukraine.
1976	710	UKR	1	3	Industrial plants, design bureaus, research institutes, and government organizations in Afghanistan, Belarus, Russia, and Ukraine.
1977	711	UKR	1	1	Ukrainian government agencies
1978	712	MNE	5	1	Montenegrin government systems, including immigration systems
1979	712	USA	5	1	Montenegrin government systems, including immigration systems
1980	713	ISR	1	3	Organizations in Israel running the SysAid IT management system
1981	714	KOR	1	1	Six professors at different universities in South Korea, three think tank researchers, the former South Korean ambassador to the UN, a prominent diplomat in the South Korean government, and a representative on the Research Council for North Korea
1982	714	KOR	1	4	Six professors at different universities in South Korea, three think tank researchers, the former South Korean ambassador to the UN, a prominent diplomat in the South Korean government, and a representative on the Research Council for North Korea
1983	715	DEU	1	1	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1984	715	DEU	1	3	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1985	715	JPN	1	1	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1986	715	JPN	1	3	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1987	715	TWN	1	1	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1988	715	TWN	1	3	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1989	715	CAN	1	1	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1990	715	CAN	1	3	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1991	715	AUS	1	1	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1992	715	AUS	1	3	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1993	715	CHN	1	1	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1994	715	CHN	1	3	Australian, Canadian, German, Japanese, Norwegian, Swedish, and Taiwanese organizations involved in wind turbine maintenance and production, as well as Malaysian oil and gas refineries.
1995	716	CHN	1	4	Northwestern Polytechnical University
1996	716	USA	1	4	Northwestern Polytechnical University
1997	717	USA	2	3	Organizations in the United States and Europe
1998	718	IRN	1	4	Think tanks, Western government officials, journalists, pharmaceutical companies, researchers, former Iranian government officials, Iranians living abroad, and countries such as the United States, Australia, Bulgaria, Iran, Israel, Italy, Malaysia, Norway
1999	718	IRN	1	3	Think tanks, Western government officials, journalists, pharmaceutical companies, researchers, former Iranian government officials, Iranians living abroad, and countries such as the United States, Australia, Bulgaria, Iran, Israel, Italy, Malaysia, Norway
2000	718	IRN	1	1	Think tanks, Western government officials, journalists, pharmaceutical companies, researchers, former Iranian government officials, Iranians living abroad, and countries such as the United States, Australia, Bulgaria, Iran, Israel, Italy, Malaysia, Norway
2001	719	USA	1	1	Government organizations in Europe, the Middle East, and South America
2002	720	IRN	1	4	A nuclear security researcher
2003	721	CHN	1	3	A multinational IT organization, and corporations and organizations in Georgia, Mongolia, and Russia
2004	721	CHN	1	1	A multinational IT organization, and corporations and organizations in Georgia, Mongolia, and Russia
2005	722	CHN	1	3	An IT provider operating in multiple Asian countries.
2006	723	UKR	1	1	Ukrainian government agencies
2007	724	UKR	1	3	Ukrainian telecommunications infrastructure and other firms
2008	724	UKR	1	1	Ukrainian telecommunications infrastructure and other firms
2009	726	MEX	1	4	Mexican journalists and human rights advocates
2010	727	ISR	1	4	Individual in the medical profession
2011	727	USA	1	4	Individual in the medical profession
2012	727	IRN	1	4	Individual in the medical profession
2013	728	MMR	1	1	Myanmar government agencies
2014	729	CHN	1	1	Sri Lankan government entities
2016	731	HKG	1	3	Technology and manufacturing companies in Hong Kong
2017	732	IRN	1	4	Iranian citizens
2018	733	CHN	1	4	Members of the Uyghur ethnic group
2019	734	UKR	1	3	Ukrainian and Polish transportation companies
2020	734	POL	1	3	Ukrainian and Polish transportation companies
2021	735	CHN	1	4	Uyghurs both within and outside China
2022	736	CHN	1	1	Asian government agencies and one certificate authority
2023	737	CHN	1	1	Asian government agenciesâ€” including Japan, Myanmar, the Philippines, and Taiwanâ€” and the Australian government
2024	738	USA	1	1	U.S. Merit Systems Protections Board
2025	739	PAK	1	1	Pakistani government agencies
2026	740	UKR	5	1	Local government entities throughout Ukraine
2027	741	CHN	1	1	Chinese organizations and surveillance companies
2028	741	CHN	1	4	Chinese organizations and surveillance companies
2029	742	PRK	2	3	Cryptocurrency applications
2030	743	CAN	1	4	Amnesty International Canada
2031	744	MMR	1	1	Burmese government agencies, and individuals who traveled to and within Myanmar
2032	744	MMR	1	4	Burmese government agencies, and individuals who traveled to and within Myanmar
2033	745	IRN	1	4	Human rights activists and journalists
2034	746	USA	2	1	The U.S.Small Business Administration
2035	747	USA	1	3	Users of Citrix Systems' application delivery controller and Gateway endpoint
2036	14	RUS	1	1	Scientists at the Brookhaven National Laboratory
2037	748	USA	1	4	Six private companies in the United States and Eastern Europe and four nongovernmental organizations
2038	748	USA	1	3	Six private companies in the United States and Eastern Europe and four nongovernmental organizations
2039	749	USA	1	3	A U.S. satellite communications company
2040	750	CHN	1	1	European government departments focused on trade and migration policy
2041	752	UKR	1	3	Ukrainian organizations
2042	753	RUS	1	3	Politicians and organizations in the United States, United Kingdom, and Europe.
2043	753	RUS	1	4	Politicians and organizations in the United States, United Kingdom, and Europe.
2044	753	RUS	1	1	Politicians and organizations in the United States, United Kingdom, and Europe.
2045	754	KOR	1	3	Users of the Kakao chat application in South Korea
2046	755	IRN	1	1	The Iranian government
2047	757	USA	5	3	Hive ransomware group
2048	758	UKR	5	1	Ukrinform
2049	759	UKR	1	1	Ukrainian government organizations and critical infrastructure facilities, as well as defense, security, and law enforcement agencies
2050	760	IND	1	3	An Indian medical research organization, technology manufacturer, and university
2051	760	IND	1	4	An Indian medical research organization, technology manufacturer, and university
2052	761	GEO	5	1	Organizations in Georgia, Kyrgyzstan, and Ukraine
2053	761	GEO	5	3	Organizations in Georgia, Kyrgyzstan, and Ukraine
2054	761	KGZ	5	1	Organizations in Georgia, Kyrgyzstan, and Ukraine
2055	761	KGZ	5	3	Organizations in Georgia, Kyrgyzstan, and Ukraine
2056	761	UKR	5	1	Organizations in Georgia, Kyrgyzstan, and Ukraine
2057	761	UKR	5	3	Organizations in Georgia, Kyrgyzstan, and Ukraine
2058	762	RUS	7	1	Stewart McDonald, a Scottish National Party MP and staff member
2059	763	VNM	1	3	Vietnamese organizations in the information technology, media, and telecommunications sectors
2060	764	IND	1	1	Kavach, a two-factor authentication system used by Indian government agencies
2061	765	UKR	6	1	Ukrainian government websites
2062	766	CHN	1	3	An unidentified Asian conglomerate in the materials sector
2063	767	BEL	1	1	Samuel Cogolati, Belgian MP
2064	768	ISR	2	4	Technion, Israeli Institute of Technology
2065	769	MEX	1	\N	Three journalists and Raymundo Ramos, a human rights advocate in Mexico
2066	770	IDN	1	1	Infrastructure projects in Indonesia, Thailand, and Vietnam
2067	770	THA	1	1	Infrastructure projects in Indonesia, Thailand, and Vietnam
2068	770	VNM	1	1	Infrastructure projects in Indonesia, Thailand, and Vietnam
2069	771	UKR	1	1	European diplomatic entities and information systems
2070	772	CHN	1	3	Two customers of an East Asian data-loss prevention company
2071	773	USA	1	1	U.S. federal agency
2072	774	GRC	1	3	Artemis Seaford, a Meta employee
2073	775	IND	1	1	Indiaâ€™s Defense Research and Development Organization
2074	776	CHN	1	3	Middle Eastern telecommunications companies
2075	777	USA	1	2	American defense industry
2076	777	USA	1	3	American defense industry
2077	778	CHN	1	1	ASEAN members
2078	779	BEL	1	1	Belgian Federal Public Service Interior
2079	780	EGY	\N	3	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2080	780	EGY	\N	1	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2081	780	ISR	\N	3	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2082	780	ISR	\N	1	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2083	780	SAU	\N	3	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2084	780	SAU	\N	1	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2085	780	ARE	\N	3	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2086	780	ARE	\N	1	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2087	780	BHR	\N	3	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2088	780	BHR	\N	1	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2089	780	IRN	\N	3	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2090	780	IRN	\N	1	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2091	780	AZE	\N	3	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2092	780	AZE	\N	1	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2093	780	AFG	\N	3	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2094	780	AFG	\N	1	Egypt, Israel, Saudi Arabia, United Arab Emirates, Bahrain, Iran, Azerbaijan, Afghanistan
2095	781	USA	\N	1	France, Slovakia, Stanford University, U.S. Think Tanks, UK Think Tanks
2096	781	USA	\N	3	France, Slovakia, Stanford University, U.S. Think Tanks, UK Think Tanks
2097	782	RUS	\N	1	Georgia, NATO, OSCE, France, Ukraine, United Kingdom, Jordan, Belgium, Germany, United States, Pakistan, Poland, Hungary, Asia Pacific Economic Cooperation, European Commission, World Anti-Doping Agency, International Association of Athletics Federations,
2098	782	RUS	\N	2	Georgia, NATO, OSCE, France, Ukraine, United Kingdom, Jordan, Belgium, Germany, United States, Pakistan, Poland, Hungary, Asia Pacific Economic Cooperation, European Commission, World Anti-Doping Agency, International Association of Athletics Federations,
2099	782	RUS	\N	3	Georgia, NATO, OSCE, France, Ukraine, United Kingdom, Jordan, Belgium, Germany, United States, Pakistan, Poland, Hungary, Asia Pacific Economic Cooperation, European Commission, World Anti-Doping Agency, International Association of Athletics Federations,
2100	783	TWN	1	1	Government organizations, think tanks, and humanitarian organizations reporting on several issues, including Taiwan, Tibet, and Uyghur repression.
2101	783	TWN	1	4	Government organizations, think tanks, and humanitarian organizations reporting on several issues, including Taiwan, Tibet, and Uyghur repression.
2102	784	ISR	\N	\N	Israel Defense Forces
2103	785	RUS	4	2	Russian aerospace and defense conglomerate Rostec
2104	786	RUS	1	1	Russian Federation, Pakistan, Saudi Arabia, Turkey, North America
2105	786	RUS	1	3	Russian Federation, Pakistan, Saudi Arabia, Turkey, North America
2106	787	SAU	3	3	Saudi Arabia
2107	788	RUS	1	4	Sixteen national and international sporting and anti-doping organizations across three continents
2108	788	RUS	1	1	Sixteen national and international sporting and anti-doping organizations across three continents
2109	789	KOR	1	3	South Korean organizations and individuals
2110	789	KOR	1	4	South Korean organizations and individuals
2111	790	TWN	1	3	Taiwanese financial institutions
2112	791	USA	1	1	U.S. diplomats and Ugandan journalists
2113	791	USA	1	4	U.S. diplomats and Ugandan journalists
2114	791	UGA	1	1	U.S. diplomats and Ugandan journalists
2115	791	UGA	1	4	U.S. diplomats and Ugandan journalists
2116	791	ISR	1	1	U.S. diplomats and Ugandan journalists
2117	791	ISR	1	4	U.S. diplomats and Ugandan journalists
2118	792	USA	1	3	United States, United Kingdom
\.


--
-- Data for Name: type; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.type (type_id, type_name) FROM stdin;
1	Espionage
2	Financial Theft
3	Sabotage
4	Denial of service
5	Data destruction
6	Defacement
7	Doxing
\.


--
-- Name: category_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.category_category_id_seq', 4, true);


--
-- Name: incident_incident_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.incident_incident_id_seq', 792, true);


--
-- Name: incident_target_target_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.incident_target_target_id_seq', 2118, true);


--
-- Name: type_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.type_type_id_seq', 7, true);


--
-- Name: category category_category_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_category_name_key UNIQUE (category_name);


--
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (category_id);


--
-- Name: country country_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_pkey PRIMARY KEY (country_alpha3);


--
-- Name: incident incident_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident
    ADD CONSTRAINT incident_pkey PRIMARY KEY (incident_id);


--
-- Name: incident_target incident_target_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_target
    ADD CONSTRAINT incident_target_pkey PRIMARY KEY (target_id);


--
-- Name: type type_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.type
    ADD CONSTRAINT type_pkey PRIMARY KEY (type_id);


--
-- Name: type type_type_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.type
    ADD CONSTRAINT type_type_name_key UNIQUE (type_name);


--
-- Name: idx_incident_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_incident_date ON public.incident USING btree (incident_date);


--
-- Name: idx_incident_sponsor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_incident_sponsor ON public.incident USING btree (sponsor_country);


--
-- Name: idx_target_country; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_target_country ON public.incident_target USING btree (country_alpha3);


--
-- Name: idx_target_incident; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_target_incident ON public.incident_target USING btree (incident_id);


--
-- Name: incident incident_sponsor_country_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident
    ADD CONSTRAINT incident_sponsor_country_fkey FOREIGN KEY (sponsor_country) REFERENCES public.country(country_alpha3) ON DELETE SET NULL;


--
-- Name: incident_target incident_target_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_target
    ADD CONSTRAINT incident_target_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.category(category_id);


--
-- Name: incident_target incident_target_country_alpha3_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_target
    ADD CONSTRAINT incident_target_country_alpha3_fkey FOREIGN KEY (country_alpha3) REFERENCES public.country(country_alpha3);


--
-- Name: incident_target incident_target_incident_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_target
    ADD CONSTRAINT incident_target_incident_id_fkey FOREIGN KEY (incident_id) REFERENCES public.incident(incident_id) ON DELETE CASCADE;


--
-- Name: incident_target incident_target_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.incident_target
    ADD CONSTRAINT incident_target_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.type(type_id);


--
-- PostgreSQL database dump complete
--

\unrestrict svebeKpNapWoREF7cVb3SAth7aXLOtCkz9c9IsDHiA9wDWzqhYJfeKKDThgChBj

