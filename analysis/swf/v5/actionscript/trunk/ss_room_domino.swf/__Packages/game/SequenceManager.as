class game.SequenceManager
{
   var m_nCurrentActionType;
   var m_nCurrentSequenceType;
   static var m_pInstance = null;
   function SequenceManager()
   {
      this.m_nCurrentSequenceType = 0;
      this.m_nCurrentActionType = 0;
   }
   static function getInstance()
   {
      if(!m_pInstance)
      {
         m_pInstance = new game.SequenceManager();
      }
      return m_pInstance;
   }
   function setSequenceType(nNewSequenceType)
   {
      this.m_nCurrentSequenceType = nNewSequenceType;
   }
   function getSequenceType()
   {
      return this.m_nCurrentSequenceType;
   }
   function setActionType(nNewActionType)
   {
      this.m_nCurrentActionType = nNewActionType;
   }
   function getActionType()
   {
      return this.m_nCurrentActionType;
   }
}
