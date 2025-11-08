#Kenya Sayles
#To execute this program, run the .asm file in MARS IDE. 
#1)You will be prompted for an integer value, enter you first integer value n and press "return"
#2)You will be prompted for another integer value, enter the second integer value m and press "return"
#3)The computation will be n (+,-,*,/) m
#4)You will be prompted to choose an operation to perform, enter the digit corresponding to the operation and press "return"
#5)The answer will be displayed and you will be asked to enter "C" to perform another calculation or enter "Q" to quit the program



.data

	prompt1: .asciiz "\nEnter the first integer for computation >>\n"
	prompt2: .asciiz "Enter the second integer for computation >>\n"
	answerMessage: .asciiz "The answer is >> \n" 
	operationSelectionMessage: .asciiz  "Please choose your operation by entering the corresponding digit (1)Addition, (2)Subtraction, (3)Multiplication, (4)Division\n"
	askToContinue: .asciiz "\nEnter \"C\" to continue or \"Q\" to quit program (case sensitive) >> \n"
	goodByeMessage: .asciiz "\nThank you for playing, please do come again"

.text
	main:
	
	while:
		#store operations into memory
		#1=addition=$s0
		addi $s0, $zero, 1
		#2=subtraction=$s1
		addi $s1, $zero, 2
		#3=multiplication=$s2
		addi $s2, $zero, 3
		#4=division=$s3
		addi $s3, $zero, 4

		
		#syscall and prompt the user for first integer
		li $v0, 4
		la $a0, prompt1
		syscall

		#get the users first integer input
 		li $v0, 5
 		syscall

		#store the first integer into a temp register $t0
		move $t0, $v0
		
		#syscall and prompt the user for second integer
		li $v0, 4
		la $a0, prompt2
		syscall

		#get the users second integer input
 		li $v0, 5
 		syscall
 
		#store the second integer into a temp register $t1
		move $t1, $v0

		#output operationSelectionMessage
		li $v0, 4
		la $a0, operationSelectionMessage
		syscall
		
		#get the users operation choice
 		li $v0, 5
 		syscall
		
		#store the users operation choice into $t3
		move $t3, $v0
		
		#if statement to perform the selected operation
		beq $t3, $s0, addIt
		beq $t3, $s1, subIt
		beq $t3, $s2, mulIt
		beq $t3, $s3, divIt
		
		#ask the user if they want C=continue or Q=quit the program
		askToContinueAgain:
		li $v0, 4
		la $a0, askToContinue
		syscall
		
		#by reading a single char, we can instantly move on with the program and compare the users input
		li $v0, 12
		syscall
		
		move $t4, $v0
		
		li $t5, 'C'
		beq $t5, $t4, while
		
		li $t5, 'Q'
		beq $t5, $t4, endWhile
		
		#if the input is invalid, we ask again for the decision to continue or not
		j askToContinueAgain
		
		endWhile:
		#display goodByeMessage to leave the user in high spirits
		li $v0, 4
		la $a0, goodByeMessage
		syscall
		
		#below we tell the system to end the program
		li $v0, 10
		syscall

	addIt:
		#determine the sum, $t2=sum of users input
		add $t2, $t0, $t1
	
		li $v0, 4
		la $a0, answerMessage
		syscall
	
		li $v0, 1
		move $a0, $t2
		syscall
		
		#return to main
		j askToContinueAgain
	subIt:
		#determine the difference
		sub $t2, $t0, $t1
	
		li $v0, 4
		la $a0, answerMessage
		syscall
	
		li $v0, 1
		move $a0, $t2
		syscall
		
		j askToContinueAgain
	mulIt:
		#determine the difference
		mul $t2, $t0, $t1
	
		li $v0, 4 
		la $a0, answerMessage
		syscall
	
		li $v0, 1
		move $a0, $t2
		syscall
		
		j askToContinueAgain
	divIt:
		div $t2, $t0, $t1
	
		li $v0, 4
		la $a0, answerMessage
		syscall
	
		li $v0, 1
		move $a0, $t2
		syscall
		
		j askToContinueAgain