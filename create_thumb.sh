SOURCE=images
DEST=thumb

#Create directories
rm -rf $DEST
mkdir -p $DEST
find images -type d | sort | uniq | while read i
do
	mkdir -p $DEST/$i
done
find images -type f -name "*.png" | sort | uniq | while read i
do
	convert $i -resize 400 $DEST/$i
done
