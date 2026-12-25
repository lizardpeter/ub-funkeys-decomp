function ufoDie()
{
   _parent.ufoDie();
}
function pause()
{
   if(_global.myPrettyPonyGame.ufo_flag)
   {
      _global.myPrettyPonyGame.ufo_fly_s.stop();
   }
}
function contin()
{
   if(_global.myPrettyPonyGame.ufo_flag)
   {
      _global.myPrettyPonyGame.ufo_fly_s.start();
   }
}
stop();
