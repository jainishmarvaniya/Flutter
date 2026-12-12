//WAP to create a Rectangle class and calculate area using constructor.
//Formula: Area = Length × Width

import 'dart:io';

class Rectangle {
   double? L;
   double? W;


   Rectangle(double L,double W){
       this.L=L;
       this.W=W;
       this.area(L,W);
   }

   void area(double L,double W){
       print("${L*W}");
   }
}
void main(){
    Rectangle r1= Rectangle(10,20);
}