import json
from pathlib import Path
from itertools import batched
from nbtlib import Byte, ByteArray
import uuid
input_file: list[list[list[int]]] = json.loads(Path('punch_card_data.json').read_text())

def make_slots(card_group):
    cards = []
    for slot, card in enumerate(card_group):
        cards.append({
            "Slot": Byte(slot),
            "id": "powergrid:punch_card",
            "count": 1,
            "components": {"minecraft:custom_data": {"Data": ByteArray(card), "buster": str(uuid.uuid4())}}
        })
    return cards

def make_all_cards():
    for channel_number, channel in enumerate(input_file):
        for index,barrel_cards in enumerate(batched(channel, 54)):
            first_half = make_slots(barrel_cards[:27])
            second_half = make_slots(barrel_cards[27:])

            z = channel_number + 2
            chest_y = index * 2
            hopper_y = chest_y + 1
            above_y = chest_y + 2

            setblock ~ ~above_y ~z air
            setblock ~ ~chest_y ~z air
            setblock ~1 ~chest_y ~z air
            setblock ~ ~hopper_y ~z air



            setblock ~1 ~chest_y ~z minecraft:chest[facing=north,type=right]{Items:first_half}
            setblock ~ ~chest_y ~z minecraft:chest[facing=north,type=left]{Items:second_half}
            setblock ~ ~hopper_y ~z minecraft:hopper
            
make_all_cards() 