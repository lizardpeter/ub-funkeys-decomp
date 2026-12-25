class game.SequenceManager
{
   static var m_pInstance = null;
   function SequenceManager()
   {
      this.m_nCurrentSequenceType = 0;
      this.m_nCurrentActionType = 0;
   }
   static function getInstance()
   {
      if(!game.SequenceManager.m_pInstance)
      {
         game.SequenceManager.m_pInstance = new game.SequenceManager();
      }
      return game.SequenceManager.m_pInstance;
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
