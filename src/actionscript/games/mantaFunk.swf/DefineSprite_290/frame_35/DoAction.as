trace(this._alpha + " " + this._x);
if(this._alpha == 100 and this._x > -1000 and _parent.soundson == true)
{
   missedTossSound = new Sound(_parent.soundHolder);
   missedTossSound.attachSound("Item_Misses");
   missedTossSound.start();
}
