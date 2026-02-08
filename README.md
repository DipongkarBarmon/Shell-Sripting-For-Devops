# Shell Scripting for Devops

## what is shell scripting?

Shell scripting is a way to automate tasks in a Unix or Linux environment. It involves writing scripts in a shell language, such as Bash, which can then be executed to perform a series of commands.

Shell scripting is commonly used in DevOps to automate tasks such as deploying applications, managing servers, and monitoring systems. It can also be used to perform tasks such as backing up data, managing user accounts, and automating system updates.

Shell scripting is a powerful tool for automating tasks in a Unix or Linux environment. It can be used to perform a wide range of tasks, from simple command-line operations to complex system administration tasks. By using shell scripting, you can save time and reduce the risk of errors by automating repetitive tasks.

## Shell Scripting for Devops

Shell scripting is a powerful tool for automating tasks in a Unix or Linux environment. It can be used to perform a wide range of tasks, from simple command-line operations to complex system administration tasks. In the context of DevOps, shell scripting is often used to automate tasks such as deploying applications, managing servers, and monitoring systems.

Here are some examples of how shell scripting can be used in DevOps:

1. Automating deployments: Shell scripts can be used to automate
 the deployment of applications to servers. This can include tasks such as copying files to the server, starting and stopping services, and configuring the application.
2. Managing servers: Shell scripts can be used to automate tasks such as installing and configuring software, managing user accounts, and monitoring system performance.
3. Monitoring systems: Shell scripts can be used to monitor the performance of systems and applications, and to alert administrators when issues are detected.
4. Automating backups: Shell scripts can be used to automate the backup of data, including tasks such as copying files to a backup server, compressing the data, and encrypting it.

Overall, shell scripting is a valuable tool for automating tasks in a Unix or Linux environment, and it can be particularly useful in the context of DevOps. By using shell scripting, you can save time and reduce the risk of errors by automating repetitive tasks.



to write a shell script, you need to follow these steps:

we need text editor to write the script. You can use any text editor, such as Vim, Nano, or Emacs.


in vim 
i -> instert 
esc -> exit insert mode
:wq -> save and quit
;qa -> quit without saving



1. Create a new file with a .sh extension, for example, `script.sh`.
2. Add a shebang line at the top of the file, which specifies the shell to be used to execute the script. For example, `#!/bin/bash`.
3. Write the commands that you want to execute in the script, one per line.
4. Save the file.
5. Make the file executable by running the command `chmod +x script.sh`.
6. Execute the script by running the command `./script.sh`.

Here is an example of a simple shell script that prints "Hello, World!" to the console:

```bash
#!/bin/bash

echo "Hello, World!"
```

To execute this script, you would first save it to a file named `hello.sh`, make it executable with the command `chmod +x hello.sh`, and then run it with the command `./hello.sh`.

 

## Variables

Variables are used to store data in a shell script. They can be used to store values such as strings, numbers, and arrays. Variables can be assigned a value using the `=` operator, and the value of a variable can be accessed using the `$` operator.

Here is an example of how to use variables in a shell script:

```bash
#!/bin/bash

# Assign a value to a variable
name="John"

# Access the value of a variable
echo "Hello, $name!"
```

In this example, the variable `name` is assigned the value "John". The value of the variable is then accessed using the `$` operator, and it is printed to the console using the `echo` command.

Variables can also be used to store the output of a command. For example, the following script assigns the output of the `date` command to the variable `current_date`:

```bash
#!/bin/bash

# Assign the output of a command to a variable
current_date=$(date)

# Print the value of the variable
echo "The current date is $current_date."
```

In this example, the `date` command is executed, and its output is assigned to the variable `current_date`. The value of the  variable is then printed to the console using the `echo` command.


user input :

```bash
#!/bin/bash

echo "Enter your name: "
read name
echo "Hello, $name!"

or 

# Prompt the user for their name
read -p "What is your name? " name

# Print a greeting to the user
echo "Hello, $name!"


## Argument 
```bash
#!/bin/bash

# Access the first argument passed to the script 
first_argument=$1 

$0 -> file name
$1 -> first argument
$2 -> second argument


# Print the value of the first argument
echo "The first argument is $first_argument."

## Conditional Statements

Conditional statements are used to execute different blocks of code based on the value of a variable or the result of a command. The most common type of conditional statement in a shell script is the `if` statement.

Here is an example of how to use an `if` statement in a shell script:

```bash
#!/bin/bash

# Assign a value to a variable
name="John"

# Check the value of the variable
if [ "$name" = "John" ]; then
    echo "Hello, John!"
else
    echo "Hello, stranger!"
fi
```

In this example, the `if` statement checks the value of the variable `name`. If the value of the variable is "John", the script prints "Hello, John!" to the console. Otherwise, it prints "Hello, stranger!" to the console.

The `if` statement can also be used to check the result of a command. For example, the following script checks whether a file exists:

```bash
#!/bin/bash

# Check whether a file exists
if [ -f "file.txt" ]; then
    echo "The file exists."
else
    echo "The file does not exist."
fi
```

example of elfi

```bash
#!/bin/bash

# Assign a value to a variable
name="John"

# Check the value of the variable
if [ "$name" = "John" ]; then
    echo "Hello, John!"
elif [ "$name" = "Jane" ]; then
    echo "Hello, Jane!"
else
    echo "Hello, stranger!"
fi

# Arithmetic Operations

Arithmetic operations can be performed in a shell script using the `expr` command or the `$(( ))` syntax.

Here is an example of how to use the `expr` command to perform arithmetic operations:

```bash
#!/bin/bash

# Assign values to variables
x=5
y=10

# Perform arithmetic operations
sum=$(expr $x + $y)
difference=$(expr $y - $x)
product=$(expr $x \* $y)
quotient=$(expr $y / $x)

# Print the results
echo "The sum of $x and $y is $sum."
echo "The difference between $y and $x is $difference."
echo "The product of $x and $y is $product."
echo "The quotient of $y and $x is $quotient."
```

In this example, the `expr` command is used to perform arithmetic operations on the values of the variables `x` and `y`. The results of the operations are assigned to new variables, and the values of the variables are printed to the console.

# logical operators

The logical operators in shell scripting are used to combine multiple conditions or commands. The following are the logical operators in shell scripting:

- `&&` - Logical AND operator
- `||` - Logical OR operator
- `!` - Logical NOT operator

Here is an example of how to use the logical operators in shell scripting:

```bash
#!/bin/bash

# Assign values to variables
x=5
y=10

# Check whether x is greater than y
if [ $x -gt $y ]; then
    echo "x is greater than y."
else
    echo "x is not greater than y."
fi

# Check whether x is less than y
if [ $x -lt $y ]; then
    echo "x is less than y."
else
    echo "x is not less than y."
fi

# Check whether x is equal to y
if [ $x -eq $y ]; then
    echo "x is equal to y."
else
    echo "x is not equal to y."
fi

# Check whether x is not equal to y
if [ $x -ne $y ]; then
    echo "x is not equal to y."
else

# loop in bash

The `for` loop in shell scripting is used to iterate over a list of values. The syntax of the `for` loop is as follows:

```bash
for variable in list
do
    command1
    command2
    ...
    commandN
done
```

In this syntax, `variable` is the name of the variable that will be used to store the current value of the list, and `list` is the list of values that the loop will iterate over. The `do` and `done` keywords are used to mark the beginning and end of the loop body, respectively.

Here is an example of how to use the `for` loop in shell scripting:

```bash
#!/bin/bash

# Iterate over a list of numbers
for i in 1 2 3 4 5
do
    echo "The current value of i is $i."
done

# Iterate over a list of strings
for name in John Jane Mary
do
    echo "Hello, $name!"
done

# Iterate over a list of files
for file in *.txt
do
    echo "The current file is $file."
done
```

for ( i = 1 ; i <= 10 ; i++ )
{
    echo $i
}

while loop

while [ condition ]
do
    command1
    command2
    ...
    commandN
done



# functions

function function_name {
    command1
    command2
    ...
    commandN
}


function_name

function with arguments 
 
