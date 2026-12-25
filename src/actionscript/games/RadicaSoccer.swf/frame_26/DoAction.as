stop();
trace("choosePowerFrame");
if(blnPracticeKick)
{
   helpTextT = "PRACTICE\nWatch the power gauge and click to choose your power.";
}
else
{
   helpTextT = "Watch the power gauge and click to choose your power. High power will cause the ball to rise.";
}
if(poppedHelp3)
{
   pop(helpText1, 10, 100, 5);
   poppedHelp3 = false;
}
