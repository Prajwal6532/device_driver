#include<stdio.h>
#include"header.h"
int main()
{
int num,n,e;
printf("Enter the number..\n");
scanf("%d",&num);
//n=num*num;
n=my_square(num);
printf("square of num %d is = %d\n",num,n);

printf("Enter the num and power\n");
scanf("%d%d",&num,&e);
n=my_power(num,e);
printf("%d\n",n);

}
