BAC_VERSION="1.17.2"
BAC_FILE=tmp/datapack_$BAC_VERSION.zip

if ! [ -f $BAC_FILE ]; then
	mkdir -p tmp
	VERSION_JSON=$(curl --fail-with-body https://api.modrinth.com/v2/project/blazeandcaves-advancements-pack/version/$BAC_VERSION)
	VERSION_URL=$(echo $VERSION_JSON | jq -r .files[0].url)
	echo $VERSION_URL
	wget $VERSION_URL -O $BAC_FILE
fi

for file in $(zipinfo -1 tmp/datapack_1.17.2.zip | grep advancement | grep json | grep -v root.json | grep -v data/minecraft); do
	IFS='/' read -ra file_arr <<< "$file"
	file_path=${file_arr[*]:3}
	file_path=${file_path// //}
	file_path=${file_path//.json/}
	echo ${file_arr[1]}:$file_path
done
