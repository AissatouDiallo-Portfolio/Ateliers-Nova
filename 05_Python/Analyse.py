# Aissatou Diallo / Ateliers Nova
"""Ateliers Nova. Vérification locale sans dépendance, Python 3.9 ou plus récent."""
from pathlib import Path
from collections import Counter
import sqlite3, csv, sys
ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT/'07_Data'

def preparer(sortie=None):
    """Contrôler les clés et charger la table de faits dans une base neuve."""
    with (DATA/'Production.csv').open(encoding='utf-8-sig',newline='') as src:
        raw = list(csv.DictReader(src))
    rows = [tuple(r[k] if k in ('Mois','Site') else int(r[k]) for k in r) for r in raw]
    attendu = {(s, k) for s in ('Lille','Lyon','Nantes') for k in range(1,13)}
    assert len(rows)==36 and {(r[2],r[1]) for r in rows}==attendu, 'Clé site-mois'
    assert all(r[0]=='Jan Fév Mar Avr Mai Juin Juil Aoû Sep Oct Nov Déc'.split()[r[1]-1] for r in rows)
    assert all(min(r[3:5])>0 and min(r[5:])>=0 and r[5]<=r[4] and r[5]==sum(r[8:]) for r in rows)
    if sortie and Path(sortie).exists():
        raise FileExistsError('Choisir un nouveau chemin pour protéger la base de référence.')
    db = sqlite3.connect(sortie or ':memory:')
    db.execute('''CREATE TABLE production (
       Mois TEXT NOT NULL, OrdreMois INTEGER CHECK(OrdreMois BETWEEN 1 AND 12), Site TEXT NOT NULL,
       Prévues INTEGER CHECK(Prévues>0), Produites INTEGER CHECK(Produites>0),
       Rebuts INTEGER CHECK(Rebuts BETWEEN 0 AND Produites), Budget INTEGER,
       Coût INTEGER, Dimension INTEGER, Surface INTEGER, Assemblage INTEGER,
       PRIMARY KEY(Site,OrdreMois), CHECK(Dimension+Surface+Assemblage=Rebuts))''')
    db.executemany('INSERT INTO production VALUES(?,?,?,?,?,?,?,?,?,?,?)',rows)
    db.executescript((ROOT/'04_SQL'/'Budget.sql').read_text(encoding='utf8'))
    db.commit()
    return db

def synthese(db, site=None, mois=None, cible=300):
    """La cible est exprimée en points de base. 300 signifie 3 %."""
    if cible not in (200,250,300,350,400):raise ValueError('Cible non prise en charge')
    v=db.execute('''SELECT SUM(Prévues),SUM(Produites),SUM(Rebuts),SUM(Budget),SUM(Coût),
          SUM(effet_volume),SUM(effet_cout) FROM v_ecarts
          WHERE (? IS NULL OR Site=?) AND (? IS NULL OR OrdreMois=?)''',(site,site,mois,mois)).fetchone()
    plan,u,r,b,c,vol,prix=v
    if not u:raise ValueError('Périmètre vide')
    assert round(c-b-vol-prix,2)==0
    return dict(prevues=plan,produites=u,rebuts=r,conformes=u-r,taux_pct=round(100*r/u,4),
                budget=b,cout=c,ecart=c-b,effet_volume=round(vol,2),effet_cout=round(prix,2),
                effort=max(0,r-u*cible//10000))

if __name__=='__main__':
    db=preparer(sys.argv[1] if len(sys.argv)>1 else None)
    print('Groupe',synthese(db))
    for site in ['Lille','Lyon','Nantes']:print(site,synthese(db,site))
    print('Lyon en août',synthese(db,'Lyon',8))
    assert synthese(db)['effort']==2199 and synthese(db,'Lyon',8)['effort']==293
    assert db.execute('SELECT SUM(quantite) FROM v_motifs').fetchone()==(16158,)
    for q in [200,250,300,350,400]:
        print(q/100,'%',synthese(db,cible=q)['effort'],'au groupe et',
              sum(synthese(db,t,cible=q)['effort'] for t in ['Lille','Lyon','Nantes']),'par atelier')
    db.close()
