#__import__("pysqlite3")
#import sys
#sys.modules["sqlite3"] = sys.modules.pop("pysqlite3")
import chromadb


client = chromadb.PersistentClient(path="./chroma_db")
collection = client.get_or_create_collection(name="docs1")

#collection.add(
#    ids=["op27-2", "op13"],
#    documents=["Sonate au clair de lune, adagio sostenuto...", "Sonate Pathétique, grave..."],
#    metadatas=[{"opus": "27/2", "url": "..."}, {"opus": "13", "url": "..."}],
#)
#
#collection.query(query_texts=["mouvement lent mélancolique"], n_results=3)

collection.add(
    ids=["1", "2", "3"],
    documents=[
        "ce document est à propos de beethoven", 
        "ce document est une symphonie de beethoven",
        "ce document est une partition de beethoven"
    ],
    metadatas=[{"source": "intro"}, {"source": "symphonie"}, {"source": "partition"}],
)

results = collection.query(

    query_texts=["ce document est une symphonie de beethoven"],
    n_results=3,
)
print(results)

