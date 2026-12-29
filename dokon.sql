
DROP  TABLE IF EXISTS mahsulotlar;
CREATE TABLE mahsulotlar(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    narx INTEGER NOT NULL DEFAULT 0,
    soni INTEGER DEFAULT 0,
    kategoriya TEXT
);

INSERT INTO mahsulotlar (nom, narx,soni,kategoriya)
VALUES ('non',4000,50,'oziq ovqat'),
('sut',3000,20,'ichimlik'),
('tuxum',5000,29,'oziq ovqat'),
('sovun',6000,3,'uy rozgor');

SELECT * FROM mahsulotlar;
SELECT nom, narx FROM mahsulotlar;
SELECT  nom AS mahsulotlar,narx AS "narxi(so'm)"FROM mahsulotlar;
SELECT nom,narx* soni AS jami FROM mahsulotlar;
SELECT DISTINCT kategoriya FROM mahsulotlar;
SELECT * FROM mahsulotlar WHERE kategoriya='ichimlik';
SELECT * FROM mahsulotlar WHERE narx>3000;
SELECT * FROM mahsulotlar WHERE kategoriya='ichimlik'OR narx <5000;
SELECT * FROM mahsulotlar WHERE NOT kategoriya ='ichimlik'; 
SELECT * FROM mahsulotlar WHERE narx BETWEEN  5000 AND 15000;
SELECT * FROM mahsulotlar WHERE nom IN ('non','sut','tuxum');
SELECT * FROM mahsulotlar WHERE nom LIKE 's%';
SELECT * FROM mahsulotlar WHERE nom LIKE '%a';
SELECT * FROM mahsulotlar WHERE nom LIKE '%o';

SELECT * FROM mahsulotlar WHERE kategoriya IS NULL;
SELECT * FROM mahsulotlar WHERE kategoriya IS NOT NULL;
SELECT * FROM mahsulotlar ORDER BY narx DESC;
SELECT *FROM mahsulotlar ORDER BY kategoriya,narx DESC;
SELECT * FROM mahsulotlar ORDER BY narx DESC LIMIT 2;
SELECT * FROM mahsulotlar LIMIT 3 OFFSET 1;


UPDATE mahsulotlar SET narx=5000 WHERE nom='non';
UPDATE mahsulotlar SET narx= 15000,soni=100 WHERE nom ='tuxum';
UPDATE mahsulotlar SET narx=narx*1.10;

SELECT COUNT(*) FROM mahsulotlar;
SELECT SUM(soni) FROM mahsulotlar;
SELECT AVG(narx) FROM mahsulotlar;
SELECT MIN(narx),MAX(narx) FROM mahsulotlar;
SELECT SUM (narx*soni) AS umumiy_qiymat FROM mahsulotlar;
SELECT ROUND(AVG(narx), 2)FROM mahsulotlar;


SELECT kategoriya,COUNT(*) AS soni 
FROM mahsulotlar
GROUP BY kategoriya;
SELECT kategoriya, AVG(narx) FROM mahsulotlar GROUP BY kategoriya;
SELECT kategoriya, COUNT(*) AS soni
FROM mahsulotlar
GROUP BY kategoriya
HAVING COUNT(*)>1;

DROP TABLE IF EXISTS sotuvlar;

CREATE TABLE  mijozlar(
    id INTEGER PRIMARY KEY  AUTOINCREMENT,
    ism TEXT NOT NULL,
    telefon TEXT UNIQUE
    );
CREATE TABLE sotuvlar (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    mijoz_id INTEGER,
    mahsulot_id INTEGER,
    miqdor INTEGER,
    sana TEXT,
    FOREIGN KEY (mijoz_id) REFERENCES mijozlar(id),
    FOREIGN KEY (mahsulot_id)REFERENCES mahsulotlar(id));

INSERT INTO mijozlar (ism,telefon)VALUES
('Jaloliddin','919191919'),('ali','900990990'),('gulnora','998088888');

INSERT INTO sotuvlar (mijoz_id,mahsulot_id,miqdor,sana) 
VALUES (1,2,3,'2026-11-12'),
(2,3,5,'2026-12-02'),
(2,3,7,'2025-02-24');



