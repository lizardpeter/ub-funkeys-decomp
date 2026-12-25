on(press){
   if(_root._currentframe == 16)
   {
      if(_root.gameType == "multi")
      {
         trace("!@#Help");
         trace("_root.bOppReadyToPlay = " + _root.bOppReadyToPlay);
         _root.bIReadyToPlay = true;
         _root.pipe_lc.forceSendMsg("<rd b=\"" + _root.nTableID + "\"/>",null,_root.nPluginID);
         if(_root.bOppReadyToPlay)
         {
            _root.frameMc.gotoAndStop(2);
            _root.frameMc._visible = true;
         }
         if(!_root.bOppReadyToPlay)
         {
            _root.attachMovie("SysMsg","SysMsg",99999,{_x:320,_y:200});
            _root.SysMsg.btn._visible = false;
            _root.SysMsg.btnOk._visible = false;
            _root.SysMsg.mess.text = "Buscando un oponente...";
            if(_root.oppJoined)
            {
               _root.SysMsg.mess.text = "Esperando a que tu oponente empiece con el juego... por favor, espera.";
            }
            _root.lockArea();
            _root.SysMsg.btn._visible = true;
            if(_root.oppJoined)
            {
               _root.SysMsg.btn._visible = false;
            }
            _root.SysMsg.btn.onPress = function()
            {
               _root.pipe_lc.forceSendMsg("<pa b=\"" + _root.nTableID + "\" y=\"0\"/>",null,_root.nPluginID);
               _root.cAPI.CloseModule(_root.nPluginID,_root.nSecondID);
            };
         }
      }
      else
      {
         _root.frameMc.gotoAndStop(2);
         _root.frameMc._visible = true;
      }
   }
   _parent.removeMovieClip();
}
