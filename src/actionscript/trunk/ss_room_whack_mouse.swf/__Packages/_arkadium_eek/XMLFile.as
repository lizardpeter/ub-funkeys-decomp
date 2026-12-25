class _arkadium_eek.XMLFile extends XML
{
   function XMLFile()
   {
      super();
      this.ignoreWhite = true;
      this.m_pCallBackFunction = null;
   }
   function loadFile(pCallerObject, pCallerFunction, sFileURL) /*: 4 3 2 0 */
   {
      this.m_pCallBackFunction = mx.utils.Delegate.create(pCallerObject, pCallerFunction);
      this.__loadXML();
   }
   function __loadXML()
   {
      var _loc2_ = undefined;
      _loc2_ = new XML("<levels><level mice=\"40\" appear=\"800\" wait=\"1600\" rise_vel=\"20\" fall_vel=\"20\" powerup=\"0.10\"vanilla=\"2\"cheesy=\"0\"glasses=\"0\"hat=\"0\"cactus=\"0\"trap=\"0\"dog=\"0\"cheese=\"0\"/><level mice=\"50\" appear=\"600\" wait=\"1600\" rise_vel=\"20\" fall_vel=\"20\" powerup=\"0.10\"vanilla=\"2\"cheesy=\"0\"glasses=\"0\"hat=\"0\"cactus=\"0\"trap=\"0\"dog=\"0\"cheese=\"0\"/><level mice=\"50\" appear=\"450\" wait=\"1300\" rise_vel=\"20\" fall_vel=\"20\" powerup=\"0.10\"vanilla=\"2\"cheesy=\"0\"glasses=\"0\"hat=\"0\"cactus=\"0\"trap=\"0\"dog=\"0\"cheese=\"0\"/><level mice=\"50\" appear=\"600\" wait=\"600\" rise_vel=\"50\" fall_vel=\"50\" powerup=\"0.05\"vanilla=\"2\"cheesy=\"0\"glasses=\"0\"hat=\"0\"cactus=\"0\"trap=\"0\"dog=\"0\"cheese=\"0\"/><level mice=\"50\" appear=\"600\" wait=\"500\" rise_vel=\"50\" fall_vel=\"50\" powerup=\"0.08\"vanilla=\"2\"cheesy=\"0\"glasses=\"0\"hat=\"0\"cactus=\"0\"trap=\"0\"dog=\"0\"cheese=\"0\"/><level mice=\"70\" appear=\"400\" wait=\"1100\" rise_vel=\"50\" fall_vel=\"50\" powerup=\"0.08\"vanilla=\"2\"cheesy=\"0\"glasses=\"0\"hat=\"0\"cactus=\"0\"trap=\"0\"dog=\"0\"cheese=\"0\"/><level mice=\"50\" appear=\"500\" wait=\"500\" rise_vel=\"50\" fall_vel=\"50\" powerup=\"0.05\"vanilla=\"2\"cheesy=\"0\"glasses=\"0\"hat=\"0\"cactus=\"0\"trap=\"0\"dog=\"0\"cheese=\"0\"/></levels>");
      this.m_pCallBackFunction(_loc2_, true);
      trace(this);
   }
}
