#!/bin/bash
set -e
cat > s.txt <<'END_OF_FILE'
ok so this one has been eating my brain for like three days and i finally killed it. no idea if i'm proud or just relieved lol

so basically my shop system was giving players the wrong item every time they bought something. you'd hit "buy" on the sword and get... a pair of sunglasses. the sunglasses were not in the shop. i had no idea where the sunglasses came from. my dog was staring at me the whole time like "bro what are you doing"

first thing i did was blame datastores bc that's what everyone blames. spent like two hours printing stuff in the output window. everything looked fine?? the purchase went through, the right id was getting fired, the money was coming out right. but the item that got added was just wrong

turns out i was using the wrong variable name in one spot. i had `itemIndex` in one place and `itemId` in another and they were looking at different tables. one was 1-based, one was 0-based, and i was too cooked to notice. so the index was off by one, which means every purchase just grabbed the item *next* to the one you clicked. that's why the sunglasses showed up. they were sitting at slot 13 next to the sword.

the fix was like four lines. the debugging was three days. that's the gamedev deal i guess

lesson i'm supposed to learn: print the actual values, not what you think they are. also, if the item is always "one over," stop looking at the network code and check your indices

anyway the shop works now. the sword costs what it says. nobody's getting free sunglasses anymore. back to making the tutorial, which is also broken, but that's a problem for future me 💀
END_OF_FILE
