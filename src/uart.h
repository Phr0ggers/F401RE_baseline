#ifndef UART_H
#define UART_H

int uart_init();
int uart_write_byte(char c);
int uart_write_string(char* string);

#endif
