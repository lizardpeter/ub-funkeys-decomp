cap0_mc._btn.enabled = false;
cap1_mc._btn.enabled = false;
cap2_mc._btn.enabled = false;
_parent.initTextField(this.gameover_mc._txt);
if(_parent.nResult > 0)
{
   this.gameover_mc._txt.text = "CONGRATULATIONS!\n\n\nYOU DEFEATED THE GOYA AND WON " + Math.abs(_parent.nResult) + " COINS!";
}
else
{
   this.gameover_mc._txt.text = "YOU LOSE " + Math.abs(_parent.nResult) + " COINS!";
}
