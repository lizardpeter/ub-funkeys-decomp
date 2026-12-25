class Arkone.Plugins.CFightPlugin extends Arkone.Plugins.CMPGamePlugin
{
   var _nMyIndex;
   var _rStage;
   var send2server;
   function CFightPlugin(app, handler, pid, bid)
   {
      super(app,handler,pid,bid);
      this.init();
   }
   function init(Void)
   {
   }
   function gameOver(nReasonCode, sShowButtons, sScore)
   {
      this._rStage.gameOverFight(nReasonCode,sShowButtons);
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
      var _loc0_;
      if((_loc0_ = doc.nodeName) === "jn")
      {
         this._nMyIndex = Number(doc.attributes.p) - 1;
      }
   }
}
