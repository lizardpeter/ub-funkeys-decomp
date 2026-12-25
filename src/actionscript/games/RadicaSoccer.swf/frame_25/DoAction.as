stop();
trace("chooseSpinFrame");
if(blnPracticeKick)
{
   helpTextT = "PRACTICE\n Click a location on the ball to add spin and change where the ball will go.";
}
else
{
   helpTextT = "Choose your spin by clicking on the ball. High spins will change where the ball will hit the net.";
}
if(poppedHelp2)
{
   pop(helpText1, 10, 100, 5);
   poppedHelp2 = false;
}
