SQL
#Подсчитываю количество пользователей в каждой воронке, через distinct избавляюсь от дубликатов, группирую через event_name
SELECT 
event_name, count(distinct user_id) as users from events
group by event_name;

#Сегментирую по платформе 
Select platform, event_name, count (distinct user_id) as users FROM events
group by platform, event_name;

# Сегментирую по версии
Select app_version, event_name, count(distinct_user) as users
from events 
group by app_version, event_name;
