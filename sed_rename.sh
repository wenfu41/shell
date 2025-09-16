#!/bin/bash
for file in *.wav :do 
    song_name=$(echo "$file" | sed -E "s/.*P[0-9]+_[0-9]+\.\s*(.*?)\s*-.*_音频\.wav/\1/")
    echo "$song_name"
done
