# Number Theory: Subtraction

In this lab you've learned the basics of number theory as it relates to subtraction.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Summary
We learned about how vivado decides whether or not you're good at programming, by understanding how it checks for looping code. To get around this, we used double the circuits. There is probably a better way to do adders that the pros use than this.

## Lab Questions

### 1 - Explain the differences between our Half Adder from last lab and the Half Subtractor from this lab.
They both have XOR for the add / subtract, but the carry is different. In an adder, it's A & B, while in a subtractor, it's ~A & B

### 2 - What about the end around carry of One’s Complement makes it hard to use and implement?
As covered in the summary, vivado doesnt like looping outputs back into inputs, even if they work. Therefore, we have to do our addition, and then pipe that output into another adder of the same size, where the second addend is hard wired to '1'.

### 3 - What is the edge case and problem with Two’s Complement number representation?
the most negative number cannot be represented as a positive number eg:
1000 // the number we want to negate (8)
0111 // inverse
1000 // add 1, and the result is back to 8. 
