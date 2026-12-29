from fastapi import FastAPI,HTTPException
from pydantic import BaseModel

app=FastAPI()

class Mahsulot(BaseModel):
    nomi:str
    narxi:int
mahsulotlar={1:{"nomi":"non","narxi":5000}}    
keyingi_id=2

@app.get("/mahsulotlar")
def hammasi():
    return mahsulotlar
@app.post("/mahsulotlar",status_code=201)
def qoshish(m:Mahsulot):
    global keyingi_id
    mahsulotlar[keyingi_id]=m
    keyingi_id+=1
    return m
@app.put("/mahsulotlar/{id}")
def ozgartirish(id:int,m: Mahsulot):
    if id not in mahsulotlar:
        raise HTTPException(status_code=404,detail="Topilmadi")
    mahsulotlar[id]=m
    return m
@app.delete("/mahsulotlar/{id}")
def ochirish (id:int):
    if id not in mahsulotlar:
        raise HTTPException(status_code=404,detail="Topilmadi")
    del mahsulotlar [id]
    return {"xabar":"Ochirlidi"}