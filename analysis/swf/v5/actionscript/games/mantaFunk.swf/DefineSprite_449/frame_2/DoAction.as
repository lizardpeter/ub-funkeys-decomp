trace("deaths :" + _parent.deaths);
if(_parent.deaths == 3)
{
   popUpWindow.levelText.text = "Game Over! \nYou are out of lives.";
}
else
{
   if(_parent.soundson)
   {
      deathSound = new Sound(_parent.soundHolder);
      deathSound.attachSound("Tank_Dies");
      deathSound.start();
   }
   popUpWindow.levelText.text = "You lost a life!\nTry again.";
}
