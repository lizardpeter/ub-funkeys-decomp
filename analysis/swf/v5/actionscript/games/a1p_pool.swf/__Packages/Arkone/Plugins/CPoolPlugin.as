class Arkone.Plugins.CPoolPlugin extends Arkone.Plugins.CMPGamePlugin
{
   var _rStage;
   var rUser;
   var sBID;
   var send2server;
   function CPoolPlugin(app, handler, pid, bid)
   {
      super(app,handler,pid,bid);
   }
   function init(oApp)
   {
   }
   function getTableId(Void)
   {
      return this.sBID;
   }
   function getMyUserId(Void)
   {
      return this.rUser.userId;
   }
   function gamePacketReceiver(xmlPacket)
   {
      trace("gamePacketReceiver::" + xmlPacket);
      var _loc4_ = xmlPacket.nodeName;
      var _loc2_;
      switch(_loc4_.toLowerCase())
      {
         case "cs":
            this._rStage.MyApp._oGameManager.preRollUpdate(xmlPacket);
            break;
         case "nt":
            this._rStage.MyApp._oGameManager.setStepRight(xmlPacket.attributes.u);
            break;
         case "sp":
            if(!this._rStage.MyApp.getRoot().HITDONE)
            {
               _loc2_ = 0;
               while(_loc2_ < this._rStage.MyApp.getRoot().NUMBERBALLS)
               {
                  this._rStage.MyApp.getRoot()._b[_loc2_ + 1].XX = xmlPacket.childNodes[_loc2_].attributes.x;
                  this._rStage.MyApp.getRoot()._b[_loc2_ + 1].YY = xmlPacket.childNodes[_loc2_].attributes.y;
                  this._rStage.MyApp.getRoot()._b[_loc2_ + 1].P = xmlPacket.childNodes[_loc2_].attributes.s;
                  if(xmlPacket.childNodes[_loc2_].attributes.x == null)
                  {
                     return undefined;
                  }
                  _loc2_ = _loc2_ + 1;
               }
               this._rStage.MyApp.getRoot().SetPartnerHit(xmlPacket.attributes.dx,xmlPacket.attributes.dy,xmlPacket.attributes.wx,xmlPacket.attributes.wy,xmlPacket.attributes.f,xmlPacket.attributes.ex,xmlPacket.attributes.ey,xmlPacket.attributes.t,xmlPacket.attributes.a,xmlPacket.attributes.cx,String(xmlPacket.attributes.p));
            }
            break;
         case "pa":
            if(this._rStage.GameOverScreen != null)
            {
               this._rStage.GameOverScreen.removeMovieClip();
               this._rStage.RemoveAllFlag();
               this._rStage.gotoAndStop("Game");
            }
            break;
         case "ps":
            this._rStage.setPlayersScore(xmlPacket.attributes.s,null);
            break;
         case "os":
            this._rStage.setPlayersScore(null,xmlPacket.attributes.s);
            break;
         case "pc":
            this._rStage.setChosenPocket(xmlPacket.attributes.c);
         default:
            return;
      }
   }
   function startGame(_timePerShot)
   {
      trace("startGame::");
      this._rStage.serverSaidStartGame(_timePerShot);
   }
   function sendToServer(sXml)
   {
      var _loc2_ = new XML(sXml);
      this.send2server(_loc2_);
   }
   function gameOver(nReasonCode, sShowButtons, sScore)
   {
      this._rStage.MyApp._oGameManager.GameOver(nReasonCode,sShowButtons);
      this._rStage.MyApp.getRoot().g_numScore = sScore == undefined ? 0 : sScore;
   }
}
