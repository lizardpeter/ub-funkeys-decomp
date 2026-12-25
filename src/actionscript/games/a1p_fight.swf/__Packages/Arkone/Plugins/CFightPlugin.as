class Arkone.Plugins.CFightPlugin extends Arkone.Plugins.CMPGamePlugin
{
   function CFightPlugin(app, handler, pid, bid) /*: 7 3 6 4 5 */
   {
      super(app, handler, pid, bid);
      this.init();
   }
   function init(Void)
   {
   }
   function gameOver(nReasonCode, sShowButtons, sScore)
   {
      this._rStage.gameOverFight(nReasonCode, sShowButtons);
   }
   function gamePacketReceiver(xmlPacket)
   {
      this._rStage.HandleMessage(xmlPacket.toString());
   }
   function SendToServer(sXml)
   {
      var _loc2_ = new XML(sXml);
      this.send2server(_loc2_);
   }
   function CloseModule(Void)
   {
   }
   function accept_jn(doc)
   {
      super.accept_jn(doc);
      CLogger.trace("===>< doc = " + doc);
      switch(doc.nodeName)
      {
         case "jn":
            this._nMyIndex = Number(doc.attributes.p) - 1;
            break;
      }
   }
}
