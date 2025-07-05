TIERLIST_FILE=data/bingo-blazeandcaves/yet-another-minecraft-bingo/tierlists/blazeandcaves.tierlist.json

advancements=""
advancements+=$(cat $TIERLIST_FILE | jq -r '.S[]')
advancements+=" "
advancements+=$(cat $TIERLIST_FILE | jq -r '.A[]')
advancements+=" "
advancements+=$(cat $TIERLIST_FILE | jq -r '.B[]')
advancements+=" "
advancements+=$(cat $TIERLIST_FILE | jq -r '.C[]')
advancements+=" "
advancements+=$(cat $TIERLIST_FILE | jq -r '.D[]')
advancements+=" "
advancements+=$(cat data/bingo-blazeandcaves/yet-another-minecraft-bingo/tags/unobtainable.json | jq -r '.values[]')

for advancement in $(bash scripts/read-advancements.sh); do
	advancement_ref="advancement!$advancement"
	if ! [[ " ${advancements[*]} " == *"$advancement_ref"* ]]; then
		if ! [[ " ${advancements[*]} " == *"$advancement"* ]]; then
			echo "MISSING: ${advancement_ref}"
		fi
	fi
done
