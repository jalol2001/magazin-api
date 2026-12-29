
DROP TABLE IF EXISTS sotuvlar;
DROP TABLE IF EXISTS mijozlar;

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
SELECT mijozlar.ism,mahsulotlar.nom,sotuvlar.miqdor,sotuvlar.sana
FROM sotuvlar
JOIN mijozlar ON sotuvlar.mijoz_id=mijozlar.id
JOIN mahsulotlar ON sotuvlar.mahsulot_id=mahsulotlar.id;

SELECT m.ism,p.nom,s.miqdor,p.narx*s.miqdor AS summa
FROM sotuvlar s
JOIN mijozlar m ON s.mijoz_id=m.id
JOIN mahsulotlar p ON s.mahsulot_id=p.id;

SELECT m.ism,s.miqdor
FROM mijozlar m
LEFT JOIN sotuvlar s ON s.mijoz_id=m.id;

SELECT m.ism,SUM (p.narx * s.miqdor) AS jami
FROM sotuvlar s
JOIN mijozlar m ON s.mijoz_id=m.id 
JOIN mahsulotlar p ON s.mahsulot_id=p.id
GROUP BY m.id
ORDER BY jami DESC;


