SELECT
    e.left_operand,e.operator,e.right_operand,
    case
    when e.operator = '>' then v1.value > v2.value
    when e.operator = '<' then v1.value < v2.value
    when e.operator = '=' then v1.value = v2.value
    end as value
FROM expressions e
JOIN variables v1 ON e.left_operand = v1.name
JOIN variables v2 ON e.right_operand = v2.name;;
