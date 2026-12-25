if(_parent.heroHitPoints <= 0)
{
   _parent.blnGameOn = false;
   _parent.doAction("knockedOut");
}
else
{
   stop();
}
