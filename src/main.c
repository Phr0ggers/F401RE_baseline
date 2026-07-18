// #include "encoding.h"
#include "uart.h"

#define GPIOAEN       (1U << 0)
#define PIN5          (1U << 5)

static void delay(volatile unsigned int count)
{
  while (count--) {
    __asm__("nop");
  }
}

int main(void)
{
  // RCC_AHB1ENR |= GPIOAEN;
  //
  // GPIOA_MODER &= ~(3U << (5 * 2));
  // GPIOA_MODER |=  (1U << (5 * 2));
  //
  // while (1)
  // {
  //     GPIOA_ODR ^= PIN5;
  //     delay(1000000);
  // }

  uart_init();

  delay(1000);

  uart_write_string("Hello World!\r\n");
}
