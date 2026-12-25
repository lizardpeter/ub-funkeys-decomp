on(press){
   if(twodVeiw)
   {
      _parent.blnLayout2d = false;
      twodVeiw = false;
   }
   else
   {
      _parent.blnLayout2d = true;
      twodVeiw = true;
   }
   _parent.u_fChangeOptions();
   trace("pressed");
}
