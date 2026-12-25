class org.as2lib.env.out.OutRepositoryManager extends org.as2lib.core.BasicClass
{
   var repository;
   function OutRepositoryManager(Void)
   {
      super();
   }
   static function getRepository(Void)
   {
      if(!org.as2lib.env.out.OutRepositoryManager.repository)
      {
         org.as2lib.env.out.OutRepositoryManager.repository = new org.as2lib.env.out.OutHierarchy(new org.as2lib.env.out.RootOut(org.as2lib.env.out.Out.ALL));
      }
      return org.as2lib.env.out.OutRepositoryManager.repository;
   }
   static function setRepository(repository)
   {
      this.repository = repository;
   }
}
