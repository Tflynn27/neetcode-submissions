-- Write your query below
select left_operand, operator, right_operand, 
case
when operator  = '=' and v.value = vv.value then 'true'
when operator = '>' and v.value > vv.value then 'true' 
when operator = '<' and v.value < vv.value then 'true'
else 'false'
end as Value
from variables v join expressions e on v.name = e.left_operand 
join variables vv on vv.name = e.right_operand ;