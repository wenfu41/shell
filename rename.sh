for name in * ; do
    if [-f "$name"]; then
        new_name="${name//【130首国风DJ】无人扶我青云志，我自踏雪至山巅！若是命中无此运，亦可孤身登昆仑。_/}"
        if["$name" != "$new_name"]; then
            mv -v "$name"  "$new_name"
        fi
    fi
done

