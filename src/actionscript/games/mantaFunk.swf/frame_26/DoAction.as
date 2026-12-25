trace("deaths !!!");
if(lives._currentframe >= 3)
{
   _parent.gameOver(score);
   stop();
}
else
{
   deaths++;
}
