/*** asmFunc.s   ***/
/* Tell the assembler to allow both 16b and 32b extended Thumb instructions */
.syntax unified

#include <xc.h>

/* Tell the assembler that what follows is in data memory    */
.data
.align
@ Define the globals so that the C code can access them
/* define and initialize global variables that C can access */
/* create a string */
.global nameStr
.type nameStr,%gnu_unique_object
    
/*** STUDENTS: Change the next line to your name!  **/
nameStr: .asciz "Jackson Ramos"  

.align   /* realign so that next mem allocations are on word boundaries */
 
/* initialize a global variable that C can access to print the nameStr */
.global nameStrPtr
.type nameStrPtr,%gnu_unique_object
nameStrPtr: .word nameStr   /* Assign the mem loc of nameStr to nameStrPtr */
 
/* define and initialize global variables that C can access */

.global dividend,divisor,quotient,mod,we_have_a_problem
.type dividend,%gnu_unique_object
.type divisor,%gnu_unique_object
.type quotient,%gnu_unique_object
.type mod,%gnu_unique_object
.type we_have_a_problem,%gnu_unique_object

/* NOTE! These are only initialized ONCE, right before the program runs.
 * If you want these to be 0 every time asmFunc gets called, you must set
 * them to 0 at the start of your code!
 */
dividend:          .word     0  
divisor:           .word     0  
quotient:          .word     0  
mod:               .word     0 
we_have_a_problem: .word     0

 /* Tell the assembler that what follows is in instruction memory    */
.text
.align

    
/********************************************************************
function name: asmFunc
function description:
     output = asmFunc ()
     
where:
     output: 
     
     function description: The C call ..........
     
     notes:
        None
          
********************************************************************/    
.global asmFunc
.type asmFunc,%function
asmFunc:   

    /* save the caller's registers, as required by the ARM calling convention */
    push {r4-r11,LR}
 
.if 0
    /* profs test code. */
    mov r0,r0
.endif
    
    /** note to profs: asmFunc.s solution is in Canvas at:
     *    Canvas Files->
     *        Lab Files and Coding Examples->
     *            Lab 5 Division
     * Use it to test the C test code */
    
    /*** STUDENTS: Place your code BELOW this line!!! **************/
    // Copy input values from registers to memory
    ldr r2, =dividend      // Load dividend into r2
    str r0, [r2]           // Store dividend (r0) in memory

    ldr r3, =divisor       // Load address of divisor into r3
    str r1, [r3]           // Store divisor (r1) in memory

    // Initialize quotient and mod to 0
    mov r0, 0             // Set r0 to 0
    ldr r4, =quotient      // Load quotient into r4
    str r0, [r4]           // Store 0 in quotient

    ldr r5, =mod           // Load address of mod into r5
    str r0, [r5]           // Store 0 in mod

    // Check for error conditions
    cmp r0, 0             // Compare dividend (r0) with 0
    beq error              // If dividend is 0, branch to error

    ldr r0, [r3]           // Load divisor into r0
    cmp r0, 0             // Compare divisor with 0
    beq error              // If divisor is 0, branch to error

    // Division by subtraction
    ldr r6, [r2]           // Load dividend into r6
    ldr r7, [r3]           // Load divisor into r7
    mov r8, 0             // set quotient to 0

division_loop:
    cmp r6, r7             // Compare dividend (r6) with divisor (r7)
    blt done_division       // If dividend < divisor, go to done division
    sub r6, r6, r7         // Subtract divisor from dividend
    add r8, r8, 1         // Increment quotient
    b division_loop        // Repeat :3

done_division:
    str r8, [r4]           // Store the quotient in memory
    str r6, [r5]           // Store remainder (remaining dividend) in mod
    mov r0, 0             // Set we_have_a_problem to 0 
    ldr r9, =we_have_a_problem  // Load address of we_have_a_problem
    str r0, [r9]           // Store 0 in we_have_a_problem
    b end                 // Branch to end

error:
    mov r0, 1             // Set error flag
    ldr r9, =we_have_a_problem  // Load address of we_have_a_problem
    str r0, [r9]           // Store 1 in we_have_a_problem
    ldr r0, [r4]           // Load address of quotient into r0 (for return)

end:
    bx lr                  // Return from function
    /*** STUDENTS: Place your code ABOVE this line!!! **************/

done:    
    /* restore the caller's registers, as required by the 
     * ARM calling convention 
     */
    mov r0,r0 /* these are do-nothing lines to deal with IDE mem display bug */
    mov r0,r0 /* this is a do-nothing line to deal with IDE mem display bug */

screen_shot:    pop {r4-r11,LR}

    mov pc, lr	 /* asmFunc return to caller */
   

/**********************************************************************/   
.end  /* The assembler will not process anything after this directive!!! */
           




