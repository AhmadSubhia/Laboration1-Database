Laboration 1 – Databaser
Del A – Miljö och arkitektur
1. Starta MySQL med Docker
   Jag använde följande kommandon i PowerShell. Ersätt <MYSQL_ROOT_PASSWORD> lokalt med ditt eget lösenord och publicera aldrig lösenordet i GitHub:
   docker run --name mysql-lab -e MYSQL_ROOT_PASSWORD=<MYSQL_ROOT_PASSWORD> -p 3307:3306 -d mysql:8.0

docker cp "C:\Users\sbhii\Downloads\Laboration1 (1).sql" mysql-lab:/tmp/Laboration1.sql

docker exec mysql-lab mysql -uroot -p<MYSQL_ROOT_PASSWORD> -e "source /tmp/Laboration1.sql"

docker exec mysql-lab mysql -uroot -p<MYSQL_ROOT_PASSWORD> -e "SHOW DATABASES;"
Databasen laboration1 skapades och importerades framgångsrikt i MySQL-container.
2. Visa tabeller och primärnycklar
   Jag använde kommandot SHOW TABLES och fick två tabeller:
- account
- moon_mission
  Tabellen account:

Tabellen innehåller följande kolumner: user_id, name, password, first_name, last_name och ssn.

Primärnyckeln är user_id. Den är av typen SMALLINT och har AUTO_INCREMENT.

Tabellen moon_mission:

Tabellen innehåller följande kolumner: mission_id, spacecraft, launch_date, carrier_rocket, operator, mission_type och outcome.

Primärnyckeln är mission_id. Den är av typen SMALLINT och har AUTO_INCREMENT.
3. MySQL-arkitektur
   MySQL-servern körs i en Docker-container på min dator.

Jag använder IntelliJ IDEA som klient för att skicka SQL-frågor till MySQL-servern.

Klienten och servern kommunicerar via TCP/IP. Jag använder port 3307 på min dator, som är kopplad till port 3306 inne i Docker-containern.

Klienten skickar SQL-frågor till servern och servern skickar tillbaka resultaten.
Del C – SQL eller NoSQL?
15. Banköverföringar mellan konton
    Jag väljer SQL eftersom banköverföringar kräver hög säkerhet och dataintegritet. Med ACID-transaktioner säkerställs att pengarna dras från ett konto och sätts in på ett annat konto korrekt. Om något går fel kan hela transaktionen återställas.
16. Inloggningssessioner i en webbshop
    Jag väljer NoSQL eftersom inloggningssessioner kan lagras som Key-Value-data. NoSQL-databaser kan stödja automatisk borttagning av data efter en viss tid med hjälp av TTL (Time To Live).
17. Produktkatalog med olika attribut
    Jag väljer NoSQL eftersom olika produkttyper kan ha helt olika attribut. En dokumentdatabas är flexibel och gör det möjligt att lagra olika egenskaper för varje produkt utan att alla produkter behöver ha samma struktur.
    Del D – Reflektion
18. AI-reflektion
    Prompt:
    "Hur skriver jag en SQL-fråga som visar alla rymduppdrag där operator är NASA?"

AI:ns svar:
SELECT *
FROM moon_mission
WHERE operator = 'NASA';
Vad behövde jag kontrollera eller ändra?

Jag behövde kontrollera värdena i databasen eftersom SQL-frågan inte gav några resultat. Jag upptäckte att vissa värden i kolumnen operator var felstavade eller innehöll mellanslag, till exempel "N ASA". Därför var det viktigt att kontrollera datan och inte bara SQL-koden.

Jämförelse mellan prompten och SQL:

Prompten är skriven med vanligt språk och beskriver vad jag vill få fram. SQL-koden är det exakta kommandot som databasen använder för att utföra sökningen.
19. Varför är account-tabellen dålig design för lösenord?
    Account-tabellen har dålig design eftersom lösenord kan lagras som vanlig text. Om databasen blir hackad kan obehöriga personer läsa användarnas lösenord. Lösenord ska därför aldrig lagras i klartext, utan som säkra hashvärden med salt. Det ökar säkerheten för användarnas konton.
9. Hämta konton med efternamn
   Jag använde SELECT för att hämta alla konton
   med efternamnet Åström eller Fransson.

Jag använde OR för att kombinera villkoren
och ORDER BY first_name ASC för att sortera
resultatet efter förnamn.

Resultatet blev 6 rader.