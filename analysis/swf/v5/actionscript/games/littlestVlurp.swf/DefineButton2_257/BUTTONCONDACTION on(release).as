on(release){
   if(_root.blnWaitForKey == false)
   {
      _root.blnWaitForKey = true;
      _root.waitingCommandName = this.myName;
      _parent.hitChosenKey._x = 188.8;
   }
}
