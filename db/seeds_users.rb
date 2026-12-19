Character.create!([
  {name: "Mozart", pic: "mozart pic"}
])
Masterpiece.create!([
  {character_id: 1, title: "Violin Concerto No. 3", pic: "score pic", url: "", piece_type: "score_pic"},
  {character_id: 1, title: "film sur mozart", pic: nil, url: "", piece_type: "film"}
])
