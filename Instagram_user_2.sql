## A) Marketing Analysis

# 1.Loyal User Award(5 Oldest User)
Select * from users
order by created_at 
Limit 5;

# 2.Inactive User Engagement(Never posted a single photo)
select u.username 
from users u
left join photos p 
on u.id = p.user_id 
where p.id is null;

# 3.Contest Winner Declaration(User with the most likes on a single photo)
select 
u.username, p.id, p.image_url, count(l.user_id) as Total
from photos p 
inner join likes l 
on l.photo_id= p.id 
inner join users u
on p.user_id = u.id
group by p.id 
order by Total desc 
limit 1;

# 4. Hashtag Research(5 most popular hashtag)
select 
t.tag_name,
count(*) as total 
from photo_tags pt 
join tags t 
on pt.tag_id = t.id 
group by t.id 
order by total desc
limit 5;

#5. Ad Campaign Launch(Best day of the week to launch Ad)
select 
dayname(created_at) as day , count(*) as total
from users 
group by day 
order by total desc 
limit 2;

### B) Investor Metrices 


# 1.User Engagement(Average no of posts per user on Instagram, Total number of photos on instagram divided by total number of users)
select 
(select count(*) from photos) / (select count(*) from users) as avg;

# 2.Bots and False Accounts(Those who have liked every single photo)
select user_id, count(*) as num_likes 
from likes 
group by user_id 
having num_likes = (select count(*) from photos);













