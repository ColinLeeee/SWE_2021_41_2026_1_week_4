FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
  unhappy = set()\n\
\n\
  while n != 1:\n\
\n\
    if n in unhappy:\n\
      return False\n\
\n\
    unhappy.add(n)\n\
\n\
    ss = 0\n\
    while n > 0:\n\
      ss += (n%10)**2\n\
      n = int(n/10)\n\
\n\
    n = ss\n\
\n\
  return True\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]