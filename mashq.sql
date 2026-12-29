SELECT nom, narx FROM mahsulotlar
WHERE narx > ( SELECT AVG ( narx) FROM mahsulotlar );
SELECT nom FROM mahsulotlar 
WHERE id IN (SELECT mahsulot_id FROM sotuvlar);
SELECT nom FROM mahsulotlar
WHERE id NOT IN ( SELECT mahsulot_id FROM sotuvlar);
SELECT ism FROM mijozlar m
WHERE EXISTS (SELECT 1 FROM sotuvlar s WHERE s.mijoz_id=m.id);
WITH mijoz_jami AS (
    SELECT s.mijoz_id, SUM(p.narx*s.miqdor) AS jami
    FROM sotuvlar s
    JOIN mahsulotlar p ON s.mahsulot_id=p.id
    GROUP BY s.mijoz_id
    )
SELECT m.ism, mj.jami
FROM mijoz_jami mj
JOIN mijozlar m ON m.id=mj.mijoz_id
ORDER BY mj.jami DESC;    

SELECT nom,narx,
   CASE 
     WHEN narx<5000 THEN 'arzon'
     WHEN narx<15000 THEN 'o''rta'
     ELSE'qimmat'
   END AS daraja
FROM mahsulotlar;    

SELECT 
  SUM(CASE WHEN soni=0 THEN 1 ELSE 0 END) AS tugagan,
  SUM(CASE WHEN soni>0 THEN 1 ELSE 0 END) AS bor 
FROM mahsulotlar;  

SELECT nom, COALESCE(kategoriya,'nomalum')FROM mahsulotlar;

SELECT nom FROM mahsulotlar WHERE narx>2000
UNION
SELECT nom FROM mahsulotlar WHERE soni>40;

SELECT ism FROM mijozlar
UNION ALL
SELECT nom FROM mahsulotlar;

SELECT mahsulot_id FROM sotuvlar WHERE mijoz_id=1
INTERSECT 
SELECT mahsulot_id FROM sotuvlar WHERE mijoz_id=2;
SELECT UPPER(nom),LOWER(nom),LENGTH(nom)FROM mahsulotlar;
SELECT ism || '('|| telefon || ')'FROM mijozlar;
SELECT SUBSTR(telefon,1,2) FROM mijozlar;
SELECT REPLACE(nom,'o','o'), TRIM('salom') FROM mahsulotlar;
SELECT DATE('now'),DATETIME('now'),DATE('now','localtime');
SELECT DATE('now','+7days'),DATE('now','-1 month');
SELECT * FROM sotuvlar WHERE sana >= DATE('now','-7 days');


