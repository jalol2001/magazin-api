import sqlite3
from fastapi import FastAPI
from pydantic import BaseModel

app= FastAPI()

def sorov(sql,qiymatlar=()):
    ulanish= sqlite3.connect("yangi.db")
    natija=ulanish.execute(sql,qiymatlar).fetchall()
    ulanish.commit()
    ulanish.close()
    return natija
sorov ("CREATE TABLE IF NOT EXISTS mahsulot (id  INTEGER PRIMARY KEY,nomi TEXT,narxi INTEGER)")

class Mahsulot(BaseModel):
    nomi:str
    narxi:int
@app.get("/mahsulotlar")
def hammasi():
    return sorov("SELECT*FROM mahsulot")
@app.post("/mahsulotlar",status_code=201)
def qoshish( m:Mahsulot):
    sorov("INSERT INTO mahsulot (nomi,narxi)VALUES(?,?)",(m.nomi,m.narxi))
    return m
@app.put ("/mahsulotlar/{id}")
def ozgartirish(id: int ,m:Mahsulot):
    sorov ("UPDATE mahsulot SET  nomi=?,narxi=? WHERE id=?",(m.nomi,m.narxi,id))
    return m
@app.delete("/mahsulotlar/{id}")
def ochirish(id:int):
    sorov("DELETE FROM mahsulot WHERE id=?",(id,))
    return {"xabar":"Ochirish"}
@app.get("/mahsulotlar/{id}")
def bittasi(id:int):
    return sorov("SELECT*FROM mahsulot WHERE id=?",(id,))
 