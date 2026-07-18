#define RCC_AHB1ENR   (*(volatile unsigned int*)0x40023830)
#define GPIOA_MODER   (*(volatile unsigned int*)0x40020000)
#define GPIOA_ODR     (*(volatile unsigned int*)0x40020014)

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
    RCC_AHB1ENR |= GPIOAEN;

    GPIOA_MODER &= ~(3U << (5 * 2));
    GPIOA_MODER |=  (1U << (5 * 2));

    while (1)
    {
        GPIOA_ODR ^= PIN5;
        delay(1000000);
    }
}
