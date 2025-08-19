pip install -q -r requirements.txt
echo "依赖安装完成"

files=("ACL")
years=("2025")
fields=("gemini" "overall")

for file in "${files[@]}"; do
    for year in "${years[@]}"; do
        for field in "${fields[@]}"; do
            echo "Processing ${file}.${year} with field ${field}"
            python get_overview.py --file "${file}.${year}" --update "${field}"
        done
    done
done
