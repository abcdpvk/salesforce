trigger ContactCount on Account (after insert,after update) {
    
	Set<Id> accountIds = new Set<Id>();
    Integer count =0;
    
    for(Account acc: Trigger.new)
    {
        accountIds.add(acc.id);
        count++ ;
        if(count >=50)break;
    }
    
    Map<Id,Set<Id>> conMap = new Map<id,Set<Id>>();
    for (Contact con : [select id,accountId from Contact where Accountid in :accountIds ]){
        if(conMap.containsKey(con.AccountId))
        {
            
        }
        else{
            conMap.put(con.AccountId,new Set<id>());
        }
        conMap.get(con.AccountId).add(con.id);
    }
}