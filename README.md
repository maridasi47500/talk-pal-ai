# README


* Ruby version : python version : 3.9

* System dependencies : chromadb, numpy 1.26, 
- python3.9 -m pip install "numpy<2"



* Database creation
- attention à la base de donnée dans chromadb
- rake db:seed:dump FILE=db/seeds_users.rb
- fais  vi ~/path/to/venv/lib/python3.9/site-packages/chromadb/__init__.py
- ajoute
__import__("pysqlite3")

import sys

sys.modules["sqlite3"] = sys.modules.pop("pysqlite3")

# Re-export types from chromadb.types




* ...
# talk-pal-ai
