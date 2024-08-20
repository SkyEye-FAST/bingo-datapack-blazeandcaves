TIERLIST_FILE=data/bingo-blazeandcaves/yet-another-minecraft-bingo/tierlists/blazeandcaves.tierlist.json

advancements=()
advancements+=$(cat $TIERLIST_FILE | jq -r '.S[]')
advancements+=$(cat $TIERLIST_FILE | jq -r '.A[]')
advancements+=$(cat $TIERLIST_FILE | jq -r '.B[]')
advancements+=$(cat $TIERLIST_FILE | jq -r '.C[]')
advancements+=$(cat $TIERLIST_FILE | jq -r '.D[]')

for advancement in $(bash scripts/read-advancements.sh); do
	advancement_ref="advancement!$advancement"
	if ! [[ " ${advancements[*]} " =~ [[:space:]]${advancement_ref}[[:space:]] ]]; then
		echo "MISSING: $advancement"
	fi
done
