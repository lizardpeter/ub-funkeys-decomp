class arkadium.XMLFile extends XML
{
   function XMLFile()
   {
      super();
      this.ignoreWhite = true;
      this.m_pCallBackFunction = null;
   }
   function loadFile(pCallerObject, pCallerFunction, sFileURL) /*: 5 4 2 3 */
   {
      this.m_pCallBackFunction = mx.utils.Delegate.create(pCallerObject, pCallerFunction);
      this.load(sFileURL);
   }
   function onLoad(bSuccess)
   {
      this.m_pCallBackFunction.apply(null, [this, bSuccess]);
   }
}
