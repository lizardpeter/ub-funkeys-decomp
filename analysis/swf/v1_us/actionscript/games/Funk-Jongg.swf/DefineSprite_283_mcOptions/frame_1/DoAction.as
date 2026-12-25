function setBoard2d(flag)
{
   if(flag)
   {
      mcCBX_2d.gotoAndStop("on");
      mcCBX_3d.gotoAndStop("off");
      blnLayout2d = true;
   }
   else
   {
      mcCBX_2d.gotoAndStop("off");
      mcCBX_3d.gotoAndStop("on");
      blnLayout2d = false;
   }
   if(_root.myBlnSoundOn)
   {
      mcSound.gotoAndStop("off");
   }
   else
   {
      mcSound.gotoAndStop("on");
   }
}
function setAnimation(flag)
{
   if(flag)
   {
      mcCBX_Animation.gotoAndStop("on");
      blnAnimation = true;
   }
   else
   {
      mcCBX_Animation.gotoAndStop("off");
      blnAnimation = false;
   }
}
this._visible = false;
_parent.u_fPreopenOptions();
