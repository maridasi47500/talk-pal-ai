import spacy

#nlp = spacy.load("en_core_web_sm")  # or fr_core_news_sm for French text
nlp = spacy.load("fr_core_news_sm")  # or fr_core_news_sm for French text
#text = "We took the train from Paris to Mont Blanc before flying to Lyon."
with open("chat.txt", "r", encoding="utf-8") as file:
    text = file.read()
    print(text)


    doc = nlp(text)
    place_labels = {"GPE", "LOC", "FAC"}  # FAC adds buildings, airports, and landmarks
    places = [(ent.text, ent.label_) for ent in doc.ents if ent.label_ in place_labels]

print(places)
