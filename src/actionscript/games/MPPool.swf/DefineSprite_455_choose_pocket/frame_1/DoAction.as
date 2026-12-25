up1.onRelease = function()
{
   if(_root.sGameMode == "multi")
   {
      _root.cGamePlugin.sendToServer("<pc bid=\"" + _root.cGamePlugin.getTableId() + "\" c=\"1\">");
   }
   _root.pocket_choose = _root.pocket1;
   _root.pocket_choose.attachMovie("pocketch", "pocketch", 30);
   _root.pocket_choose.pocketch.gotoAndStop(_root.pocket_choose.__num);
   trace(_root.pocket_choose);
   _root.vector._visible = true;
   _root.englishvector._visible = true;
   _root.menu.helper.point_eng.gotoAndStop(2);
   _root.ENGLISH.Helper.Point_Eng.gotoAndStop(2);
   this._parent.removeMovieClip();
};
up2.onRelease = function()
{
   if(_root.sGameMode == "multi")
   {
      _root.cGamePlugin.sendToServer("<pc bid=\"" + _root.cGamePlugin.getTableId() + "\" c=\"2\">");
   }
   _root.pocket_choose = _root.pocket2;
   _root.pocket_choose.attachMovie("pocketch", "pocketch", 30);
   _root.pocket_choose.pocketch.gotoAndStop(_root.pocket_choose.__num);
   trace(_root.pocket_choose);
   _root.vector._visible = true;
   _root.englishvector._visible = true;
   _root.menu.helper.point_eng.gotoAndStop(2);
   _root.ENGLISH.Helper.Point_Eng.gotoAndStop(2);
   this._parent.removeMovieClip();
};
up3.onRelease = function()
{
   if(_root.sGameMode == "multi")
   {
      _root.cGamePlugin.sendToServer("<pc bid=\"" + _root.cGamePlugin.getTableId() + "\" c=\"3\">");
   }
   _root.pocket_choose = _root.pocket3;
   _root.pocket_choose.attachMovie("pocketch", "pocketch", 30);
   _root.pocket_choose.pocketch.gotoAndStop(_root.pocket_choose.__num);
   trace(_root.pocket_choose);
   _root.vector._visible = true;
   _root.englishvector._visible = true;
   _root.menu.helper.point_eng.gotoAndStop(2);
   _root.ENGLISH.Helper.Point_Eng.gotoAndStop(2);
   this._parent.removeMovieClip();
};
down1.onRelease = function()
{
   if(_root.sGameMode == "multi")
   {
      _root.cGamePlugin.sendToServer("<pc bid=\"" + _root.cGamePlugin.getTableId() + "\" c=\"4\">");
   }
   _root.pocket_choose = _root.pocket4;
   _root.pocket_choose.attachMovie("pocketch", "pocketch", 30);
   _root.pocket_choose.pocketch.gotoAndStop(_root.pocket_choose.__num);
   _root.vector._visible = true;
   _root.englishvector._visible = true;
   _root.menu.helper.point_eng.gotoAndStop(2);
   _root.ENGLISH.Helper.Point_Eng.gotoAndStop(2);
   this._parent.removeMovieClip();
};
down2.onRelease = function()
{
   if(_root.sGameMode == "multi")
   {
      _root.cGamePlugin.sendToServer("<pc bid=\"" + _root.cGamePlugin.getTableId() + "\" c=\"5\">");
   }
   _root.pocket_choose = _root.pocket5;
   _root.pocket_choose.attachMovie("pocketch", "pocketch", 30);
   _root.pocket_choose.pocketch.gotoAndStop(_root.pocket_choose.__num);
   _root.vector._visible = true;
   _root.englishvector._visible = true;
   _root.menu.helper.point_eng.gotoAndStop(2);
   _root.ENGLISH.Helper.Point_Eng.gotoAndStop(2);
   this._parent.removeMovieClip();
};
down3.onRelease = function()
{
   if(_root.sGameMode == "multi")
   {
      _root.cGamePlugin.sendToServer("<pc bid=\"" + _root.cGamePlugin.getTableId() + "\" c=\"6\">");
   }
   _root.pocket_choose = _root.pocket6;
   _root.pocket_choose.attachMovie("pocketch", "pocketch", 30);
   _root.pocket_choose.pocketch.gotoAndStop(_root.pocket_choose.__num);
   _root.vector._visible = true;
   _root.englishvector._visible = true;
   _root.menu.helper.point_eng.gotoAndStop(2);
   _root.ENGLISH.Helper.Point_Eng.gotoAndStop(2);
   this._parent.removeMovieClip();
};
