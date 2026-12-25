if(!flag)
{
   if(_parent._parent._parent._parent.checkIfNodeBusy(this, 20, 15))
   {
      stop();
      flag = false;
      return;
   }
}
else
{
   flag = false;
}
