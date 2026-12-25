onClipEvent(keyDown){
   if(_root.blnGameOn)
   {
      tKey = Key.getCode();
      _parent.pressKey(tKey);
   }
   else if(_root.blnChooseKeys)
   {
      tKey = Key.getCode();
      _parent.pressKeyChooser(tKey);
   }
}
