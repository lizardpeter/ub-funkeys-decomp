package com.boostworthy.collections.iterators
{
   public class ForwardArrayIterator implements IIterator
   {
      
      private var m_aData:Array;
      
      private var m_uIndex:uint;
      
      public function ForwardArrayIterator(param1:Array)
      {
         super();
         m_aData = param1;
         reset();
      }
      
      public function reset() : void
      {
         m_uIndex = 0;
      }
      
      public function next() : Object
      {
         return m_aData[m_uIndex++];
      }
      
      public function hasNext() : Boolean
      {
         return m_uIndex < m_aData.length;
      }
   }
}

