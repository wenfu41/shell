#!/bin/bash
# 批量缩短国风DJ文件名：移除长前缀
# 前缀定义（基于您的示例）
prefix="【130首国风DJ】无人扶我青云志，我自踏雪至山巅！若是命中无此运，亦可孤身登昆仑。_"
echo "开始扫描当前目录的 .wav 文件..."
count=0

for name in *.wav; do
    if [-f "$name"]; then #确认是文件
        new_name="${name#"$prefix"}" #移除前缀 （使用# 参数扩展，从开头匹配）
        if ["$name" != "$new_name" ]; then #只在有变化时重命名
            mv -v "$name"  "new_name"  #-v 显示详情
            echo "已缩短：$name--$new_name"
            count=$((count + 1))
        else
            echo "跳过（无前缀）：$name"
        fi
    fi
done

echo "完成!共处理$count" 个文件"
