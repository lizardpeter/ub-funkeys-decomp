class Arkone.Plugins.CAS3Plugin extends Arkone.Plugins.CMPGamePlugin
{
   function CAS3Plugin(app, handler, pid, bid) /*: 6 2 5 3 4 */
   {
      super(app, handler, pid, bid);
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
   function startGame(_timePerShot, _playerNumber) /*: 5 4 3 */
   {
      var _loc2_ = new XML("<sg t=\"" + _timePerShot + "\" p=\"" + _playerNumber + "\" />");
      this._rStage.sendMPpackageToAS3(_loc2_);
   }
   function sendToServer(sXml)
   {
      var _loc2_ = new XML(sXml);
      this.send2server(_loc2_);
   }
   function gameOver(nReasonCode, sShowButtons, sScore) /*: 6 4 5 3 */
   {
      var _loc2_ = new XML("<go r=\"" + nReasonCode + "\" a=\"" + sShowButtons + "\" s=\"" + sScore + "\" />");
      this._rStage.sendMPpackageToAS3(_loc2_);
   }
}
