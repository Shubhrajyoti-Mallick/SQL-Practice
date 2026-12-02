--Question 1 of 20 — Medium: Display each employee’s email username (the part before @) in uppercase. Use LEFT, CHARINDEX, and UPPER.

select upper(left(email,charindex('@',email)-1)) from employees;

--Question 2 of 20 — Medium: Display each employee’s email domain (the part after @) in lowercase. Use SUBSTRING, CHARINDEX, and LEN.
select lower(substring(email,charindex('@',email)+1,len(email))) from  employees;

--Question 3 of 20 — Medium: Display each first name with its first and last characters swapped, keeping the middle characters in place. For example, divya becomes aivyd. Use LEFT, RIGHT, SUBSTRING, and LEN.
select right(firstname,1)+substring(firstname,2,len(firstname)-2)+left(firstname,1) from employees;

--Question 4 of 20 — Medium: Display each employee’s first name with all spaces removed, then convert it to uppercase. Use REPLACE and UPPER
select upper(replace(firstname,' ','')) from employees;

--Question 5 of 20 — Medium: Display each email with its username in lowercase and its domain in uppercase, keeping @ between them. For example: shubhra@GMAIL.COM. Use LEFT, RIGHT, CHARINDEX, LEN, LOWER, and UPPER.
select lower(left(email,charindex('@',email)-1))+'@'+upper(right(email,len(email)-charindex('@',email))) from employees;

--Question 6 of 20 — Medium: Display each first name reversed and then convert it to uppercase. Use REVERSE and UPPER.
select upper(reverse(firstname)) from employees;

--Question 7 of 20 — Medium: Display each email as username | domain, with spaces around the vertical bar. Use LEFT, RIGHT, CHARINDEX, and LEN. For example: shubhra | gmail.com.
select left(email,charindex('@',email)-1)+' '+'|'+' '+right(email,len(email)-charindex('@',email)) from employees;

--Question 8 of 20 — Medium: Display each first name with its first character repeated three times, followed by the rest of the name. For example, divya becomes dddivya. Use REPLICATE, LEFT, SUBSTRING, and LEN.
select replicate(left(firstname,1),3)+substring(firstname,2,len(firstname)-1) from employees;

--Question 9 of 20 — Medium: Display each last name with its first and last characters removed. Use SUBSTRING and LEN.
select substring(lastname,2,len(lastname)-2) from employees;

--Question 10 of 20 — Medium: Display each email with its username reversed, followed by @ and the original domain. Use REVERSE, LEFT, RIGHT, CHARINDEX, and LEN.
select reverse(left(email,charindex('@',email)-1))+'@'+right(email,len(email)-charindex('@',email)) from employees;

--Question 11 of 20 — Medium to hard: Display each first name with its first character in lowercase and all remaining characters in uppercase. Use LOWER, UPPER, LEFT, SUBSTRING, and LEN.
select  lower(left(firstname,1))+upper(substring(firstname,2,len(firstname)-1)) from employees;

--Question 12 of 20 — Medium to hard: Display each employee’s initials in uppercase, separated by a period. For example, shubhra jyoti becomes S.J.. Use LEFT, UPPER, and CONCAT.
select upper(left(firstname,1))+'.'+ upper(left(lastname,1))+'.' from employees;

--For Question 13, work with Email: put the part after @ first, then @, then the part before @. Try the query.
select right(email,len(email)-charindex('@',email))+'@'+left(email,charindex('@',email)-1) from employees;

--Question 14 of 20 — Medium to hard: Display each email username padded on the left with * so the username portion is 15 characters long. Use REPLICATE, LEFT, CHARINDEX, and LEN.
SELECT REPLICATE('*', 15 - LEN(LEFT(Email, CHARINDEX('@', Email) - 1)))
       + LEFT(Email, CHARINDEX('@', Email) - 1)
FROM Employees;

--Question 15 of 20 — Medium to hard: Display each email with all lowercase a characters replaced by @, then reverse the result. Use REPLACE and REVERSE.
select reverse(lower(replace(email,'a','@'))) from employees;

--Question 16: In each FirstName, translate lowercase vowels using this mapping: a → 1, e → 2, i → 3, o → 4, u → 5. it to uppercase. 
select upper(translate(firstname,'aeiou','12345')) from employees 
--Question 17 of 20 — Medium to hard: Extract each email domain, remove its first and last characters, then convert any remaining periods to hyphens and uppercase the result. Use SUBSTRING, CHARINDEX, LEN, REPLACE, and UPPER.
select  upper(replace(substring(right(email,len(email)-charindex('@',email)),2,len(right(email,len(email)-charindex('@',email)))-2),'.','-')) from employees;

--Question 18 of 20 — Medium to hard: For each employee, show the number of lowercase a characters in FirstName. Use LEN and REPLACE to calculate the count. (Hint: compare the name’s length before and after removing a.)
select len(firstname)-len(replace( firstname,'a',''))from employees;

--Question 19 of 20 — Medium to hard: Display each email with the username reversed, followed by @, then the domain in uppercase with its periods removed. Use REVERSE, LEFT, RIGHT, CHARINDEX, LEN, UPPER, and REPLACE.
select reverse(left( email,charindex('@',email)-1))+'@'+upper(replace(right(email,len(email)-charindex('@',email)),'.','')) from employees;

--Question 20 of 20 — Medium to hard: For each email, display the first 3 characters of the domain in lowercase, followed by a hyphen and the username reversed in uppercase. For example, shubhra@gmail.com becomes gma-AR BHUHS—without the space: gma-AR BHUHS? Use SUBSTRING, CHARINDEX, LEN, REVERSE, UPPER, and LOWER
select lower(left(right(email,len(email)-charindex('@',email)),3))+'-'+upper(reverse(left(email,charindex('@',email)-1))) from employees;
