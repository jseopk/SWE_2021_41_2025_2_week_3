FROM ubuntu:latest
RUN apt-get update && apt-get install -y python3
CMD ["python3", "-c","def isHappy(n):\n\
  total = 0\n\
 \n\
  while n!=0 :\n\
    total += (n%10)**2\n\
    n = n//10\n\
  return (total)\n\
\n\
def isHappyNumber(n):\n\
  number = set()\n\
 \n\
  while True :\n\
    n = isHappy(n)\n\
    if n in number:\n\
      return False\n\
    elif n==1:\n\
      return True\n\
    number.add(n)\n\
\n\
print(isHappyNumber(19))\n\
print(isHappyNumber(2))"]