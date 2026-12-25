on(release){
   if(!buttPress)
   {
      buttPress = true;
      _root.cAPI.CloseModule(_root.nPluginID,_root.nSecondID);
   }
}
