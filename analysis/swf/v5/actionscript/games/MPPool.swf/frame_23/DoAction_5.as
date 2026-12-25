trace("----------play---------");
trace("_root.aPacket.length=" + _parent.aPacket.length);
if(_parent.aPacket.length != 0)
{
   trace("_root.aPacket.length");
   var i = 0;
   while(i < _parent.aPacket.length)
   {
      trace("_parent.aPacket[" + i + "]=" + _parent.aPacket[i]);
      MyApp._oConnector.XMLParser(_parent.aPacket[i]);
      i++;
   }
}
MyApp._oConnector.sendToServer("<rp bid=\"" + MyApp._oConnector.getTableId() + "\">");
