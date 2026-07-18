#include "uart.h"
#include "encoding.h"

int uart_init() {
  RCC_AHB1ENR |= (1 << 0);      // Enable GPIOA Clock
  RCC_APB1ENR |= (1 << 17);     // Enable USART2 Clock

  GPIOA_MODER &= ~(3 << 4);     // Clear PA2 mode bits
  GPIOA_MODER |=  (2 << 4);     // AF mode

  GPIOA_AFRL &= ~(0xF << 8);    // clear PA2 AF
  GPIOA_AFRL |=  (7 << 8);      // AF7 USART2

  USART2_BRR = 0x8B;            // 115200 baud @ 16 MHz

  USART2_CR1 |= (1 << 3);       // TE
  USART2_CR1 |= (1 << 13);      // UE

  return 0;
}

int uart_write_byte(char c) {
  while(!(USART2_SR & (1 << 7))); // Wait for TXE
  USART2_DR = c;                  // Write char

  return 0;
}

int uart_write_string(char* string) {
  while(*string) {
    uart_write_byte(*string);
    string++;
  }

  return 0;
}

