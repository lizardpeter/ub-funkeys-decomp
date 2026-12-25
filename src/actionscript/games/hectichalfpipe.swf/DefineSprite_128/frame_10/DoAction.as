stop();
_parent.movesScreen._y = 0;
if(_parent.level >= 2)
{
   _parent.noTrick2 = "";
}
game_obj._training = true;
!_parent.game_obj._training ? (noTrick.text = "there is no trick available in training") : (noTrick._y = 500);
