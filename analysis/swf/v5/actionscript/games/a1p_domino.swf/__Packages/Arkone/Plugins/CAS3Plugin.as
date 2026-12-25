class Arkone.Plugins.CAS3Plugin extends Arkone.Plugins.CMPGamePlugin
{
   var _rStage;
   var rUser;
   var send2server;
   function CAS3Plugin(app, handler, pid, bid)
   {
      super(app,handler,pid,bid);
   }
   function init(oApp)
   {
   }
   function getMyUserId(Void)
   {
      return this.rUser.userId;
   }
   function gamePacketReceiver(xmlPacket)
   {
      this._rStage.sendMPpackageToAS3(xmlPacket);
   }
   function startGame(_timePerShot, _playerNumber)
   {
      var _loc2_ = new XML("<sg t=\"" + _timePerShot + "\" p=\"" + _playerNumber + "\" />");
      this._rStage.sendMPpackageToAS3(_loc2_);
   }
   function sendToServer(sXml)
   {
      var _loc2_ = new XML(sXml);
      this.send2server(_loc2_);
   }
   function gameOver(nReasonCode, sShowButtons, sScore)
   {
      var _loc2_ = new XML("<go r=\"" + nReasonCode + "\" a=\"" + sShowButtons + "\" s=\"" + sScore + "\" />");
      this._rStage.sendMPpackageToAS3(_loc2_);
   }
}
