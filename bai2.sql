select sum(total_spent)
from (
	select student_id, sum(amount) as total_spent
    from payments
    group by student_id
    having sum(amount) > 10000000
)  as vip_students