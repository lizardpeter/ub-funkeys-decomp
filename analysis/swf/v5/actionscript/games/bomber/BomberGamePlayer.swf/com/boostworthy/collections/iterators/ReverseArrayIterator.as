package com.boostworthy.collections.iterators
{
   public class ReverseArrayIterator implements IIterator
   {
      
      private var m_aData:Array;
      
      private var m_uIndex:uint;
      
      public function ReverseArrayIterator(param1:Array)
      {
         super();
         m_aData = param1;
         reset();
      }
      
      public function reset() : void
      {
         m_uIndex = m_aData.length;
      }
      
      public function next() : Object
      {
         return m_aData[--m_uIndex];
      }
      
      public function hasNext() : Boolean
      {
         return m_uIndex > 0;
      }
   }
}

