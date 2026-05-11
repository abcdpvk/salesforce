trigger testTrigger on Account (After Update, After Insert)
{
    if(trigger.isAfter && (trigger.isInsert || trigger.isUpdate))
        
    {
        List<Account> accList  = new List <Account>();
        List<Contact> conList = new List<Contact>();
        if(!trigger.new.isEmpty())
        {
            for(Account acc : trigger.new)
            {
             	accList.add(acc);   
            }
        }
        
        conList = [select id,phone from Contact where AccountId in :accList];
        
        for(Account acc : trigger.new)
        {
            if (trigger.oldMap.get(acc.id).Phone != acc.Phone)
            {
                
            }
        }
    }
}