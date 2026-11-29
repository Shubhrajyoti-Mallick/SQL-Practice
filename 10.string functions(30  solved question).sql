--Question 1 of 30 — Medium: Display each employee’s email username (the part before @) in uppercase. Use LEFT, CHARINDEX, and UPPER.
select left(upper(email),charindex('@',email)-1) from employees;

--Question 2 of 30 — Medium: Display each employee’s email domain in uppercase. 
select upper(right(email,len(email)-(charindex('@',email)) ))from employees;

--Question 3 of 30 — Medium: Display each first name with its first and last characters swapped. Use LEFT, RIGHT, SUBSTRING, and LEN.
select  right(firstname,1)+substring(firstname,2,len(firstname)-2)+left(firstname,1) from employees;

--Question 4 of 30 — Medium: Display each employee’s first name with all spaces removed, then show the cleaned name in uppercase. Use REPLACE and UPPER. 

select upper(replace(firstname,' ','')) from employees;

--Question 5 of 30 — Medium: Display each email with the username in lowercase and the domain in uppercase, keeping the @ between them. For example: shubhra@GMAIL.COM. Use LEFT, RIGHT, CHARINDEX, LEN, LOWER, and UPPER.
select lower(left(email,charindex('@',email)-1))+'@'+upper(right(email,(len(email)-charindex('@',email)))) from employees;

--Question 6, reverse each first name and convert it to uppercase:
select upper(reverse(firstname)) from employees;

--Question 7 of 30 — Medium: Display each email’s username and domain separated by |, like shubhra | gmail.com. Use LEFT, RIGHT, CHARINDEX, and LEN.
select left(email,charindex('@',email)-1)+' | '+ right(email,len(email)-charindex('@',email)) from employees;

--For Question 8, work with FirstName: repeat its first character three times, then append the rest of the name. Hint: REPLICATE(LEFT(FirstName, 1), 3) makes the repeated part, and SUBSTRING can get the name starting from its second character. Try the full query.
select replicate(left(firstname,1),3)+substring(firstname,2,len(firstname)-1) from employees;

--Question 9 of 30 — Medium: Display each last name with its first and last characters removed. Use SUBSTRING and LEN.
select substring(lastname,2,len(lastname)-2)  from employees;

--Question 10 of 30 — Medium: Display each employee’s email with the username in reverse order, followed by @ and the original domain. Use REVERSE, LEFT, RIGHT, CHARINDEX, and LEN.

select reverse(left(email,charindex('@',email)-1))+'@'+right(email,len(email)-charindex('@',email)) from employees;

--Question 11 of 30 — Medium: Display each first name with its first character in lowercase and all remaining characters in uppercase. Use LOWER, UPPER, LEFT, SUBSTRING, and LEN.
select lower(left(firstname,1))+upper(substring(firstname,2,len(firstname)-1)) from employees;

--Question 12 of 30 — Medium: Display each email with the username and domain swapped around the @. For example, shubhra@gmail.com becomes gmail.com@shubhra. Use LEFT, RIGHT, CHARINDEX, and LEN.
SELECT RIGHT(Email, LEN(Email) - CHARINDEX('@', Email))
       + '@'
       + LEFT(Email, CHARINDEX('@', Email) - 1)
FROM Employees;

--Question 13 of 30 — Medium: Display each first name with its first two characters moved to the end. For example, shubhra becomes ubhrash. Use LEFT, SUBSTRING, and LEN.
select substring(firstname,3,len(firstname)-2)+left(firstname,2) from employees;

--Question 14 of 30 — Medium: Display each email with every . replaced by -, then reverse the entire result. Use REPLACE and REVERSE.
select reverse(replace(email,'.','-')) from employees;

--Question 15 of 30 — Medium: Display each first name with its vowels (a, e, i, o, u) removed. Use nested REPLACE functions. Don’t change the name’s case.
select replace(replace(replace(replace(replace(firstname,'a',''),'e',''),'i',''),'o',''),'u','') from employees;

--Question 16 of 30 — Medium: Display each email with its username in reverse order and its domain in uppercase. Keep the @ between them. For example: arbhuhs@GMAIL.COM. Use REVERSE, LEFT, RIGHT, CHARINDEX, LEN, and UPPER.
select reverse(left(email,charindex('@',email)-1))+'@'+upper(right(email,len(email)-charindex('@',email))) from employees;

--Question 17 of 30 — Medium: Display each first name in reverse order, then remove its first character. Use REVERSE, SUBSTRING, and LEN. Try the query
select reverse(firstname),substring(firstname,2,len(firstname)-1) from employees;





