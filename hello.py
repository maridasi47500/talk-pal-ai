__import__("pysqlite3")
import sys
sys.modules["sqlite3"] = sys.modules.pop("pysqlite3")
import chromadb


client = chromadb.PersistentClient(path="./chroma_db")
collection = client.get_or_create_collection(name="docs")

collection.add(
    ids=["1", "2"],
    documents=[
        "ChromaDB est une base vectorielle open source.",
        "Le RAG permet d'enrichir un LLM avec des données externes.",
    ],
    metadatas=[{"source": "intro"}, {"source": "rag"}],
)

results = collection.query(

    query_texts=["mozart a écrit combien de concertos pour violon ?", "beethoven a écrit combien de symphonies ?", "Comment fonctionne le RAG ?"],
    n_results=1,
)
print(results)

