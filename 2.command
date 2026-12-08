cd ~/Projects/Roles && set -a && source .env && set +a
echo "user=[$GH_USER] token length=${#GH_TOKEN}"
curl -s -H "Authorization: Bearer $GH_TOKEN" https://api.github.com/user | grep -E '"login"|"message"'