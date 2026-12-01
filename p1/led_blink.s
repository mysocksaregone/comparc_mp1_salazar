addi x5, x0, -4      # x5 = LED register address
addi x6, x0, -8      # x6 = millisecond timer
addi x12, x0, 5      # x12 = delay duration of 500  

lui x11, 0xFF000     # x11 = LED on

// blink forward 
start: 
    sw x11, 0(x5)    # turn on LED 
    jal x1, delay

    srli x11, x11, 8 # shift to red LED
    sw x11 0(x5)     # turn on red
    jal x1, delay

    srli x11, x11, 8 # shift to green LED
    sw x11, 0(x5)    # turn on green 
    jal x1, delay

    srli x11, x11, 8 # shift to blue LED
    sw x11, 0(x5)    # turn blue
    jal x1, delay

// blink backward
    sw x11, 0(x5)    # keep blue on
    jal x1, delay 

    slli x11, x11, 8 # shift to green LED
    sw x11, 0(x5)    # turn on green 
    jal x1, delay

    slli x11, x11, 8 # shift to red LED
    sw x11 0(x5)     # turn on red
    jal x1, delay

    jal x0, start    # loop through the whole thing

// delay func
delay: 
    lw x7, 0(x6)     # save starting timer value

wait: 
    lw x8, 0(x6)     # read current timer
    sub x9, x8, x7   # how much time has passed 
    sltu x10, x9, x12  # is elapsed time less than 500 
    bne x10, x0, wait  # if yes, keep waiting 

    jalr x0, 0(x1)     # go back to instruction after 500 ms



