Для простоты проверки предлагаю воспользоваться скриптом, который поможет быстро воспроизвести сценарий загрузки данных за день

Скрипт запуска загрузки за день (run_daily.sh)

```bash
#!/bin/bash  

cd "$(dirname "$0")"    
if [ -z "$1" ]; then    
echo "Укажите дату: ./run_daily.sh ГГГГ-ММ-ДД"     
exit 1    
fi  
sed "s/LOAD_DATE/$1/g" 03_daily_load.sql > /tmp/daily_load.sql  
docker cp /tmp/daily_load.sql trino:/tmp/daily_load.sql  
docker exec trino trino --file /tmp/daily_load.sql  
```
