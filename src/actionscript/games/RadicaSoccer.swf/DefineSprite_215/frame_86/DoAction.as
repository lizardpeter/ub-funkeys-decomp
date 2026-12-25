if(balll._visible)
{
   _root.bJumping = true;
   _root.Cas.animationType = 1;
   _root.Cas.gotoAndPlay("downHandsFrame");
   _root.doSave();
   _root.doResolve();
   _root.action = "resolve";
   _root.pipe_lc.forceSendMsg("<bs b=\"" + _root.nTableID + "\" c=\"1\" m=\"5\" lx=\"" + _root.Cas._x + "\" d=\"\"/>", null, _root.nPluginID);
}
