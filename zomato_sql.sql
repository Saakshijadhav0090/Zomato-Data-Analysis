select * from dbo.[Cleaned-zomato-dataset]
select top 5 name
from dbo.[Cleaned-zomato-dataset]
where votes >= 2000
order by name
SELECT TOP 5
    name,
    rating_out_of_5,
    votes
FROM dbo.[Cleaned-zomato-dataset]
WHERE rating_out_of_5 > 4
ORDER BY votes DESC;

-- what is average of each category

select listed_in_type,
Round(AVG(rating_out_of_5), 2) as avg_rating
from dbo.[Cleaned-zomato-dataset]
group by listed_in_type