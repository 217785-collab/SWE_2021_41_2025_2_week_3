FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "def isHappy(n):\n\
    if not (1 <= n <= (2**31 - 1)):\n\
        return False\n\
    seen = set()\n\
    while n != 1 and n not in seen:\n\
        seen.add(n)\n\
        n = sum(int(digit) ** 2 for digit in str(n))\n\
    if n == 1:\n\
        return True\n\
    else:\n\
        return False\n\
test_numbers = [19, 2]\n\
for number in test_numbers:\n\
    result = isHappy(number)\n\
    print(f\"Is {number} a happy number? {result}\")"]