stop();
if(random(2) == 1)
{
   bn = 10;
}
else if(random(5) > 2)
{
   bn = -10;
}
else
{
   bn = 0;
}
mcPinStay23._rotation = 80 + bn;
if(sideFwdTState == 0 || sideFwdTState == 2)
{
   sideFwdTState = 1;
   mcPinStay23._y += 2;
   mcPinStay23._x -= 4;
}
else if(sideFwdTState == 1)
{
   sideFwdTState = 2;
   mcPinStay23._y += 3;
   mcPinStay23._x += 5;
}
