public class PL_TargetAcievementCalculationService {
    
    
    
    public void getAccounts()
    {
        List<Target__c> accList = [Select id,Account_Number__r.AccountNumber,Target__c  from Target__c where Account_Number__c !=''];
        List<Calculation__c> calcList = [Select id,Account_Number__r.AccountNumber,Achievement__c from Calculation__c where Account_Number__c !=''];
        
        
        Map<String,Integer> targetMap = new Map<String,Integer>();
        Map<String,Integer> acievementMap = new Map <String,Integer>();
        
        for(Target__c acc : accList){
            if(acc.Account_Number__r.AccountNumber!=null && acc.Target__c!= NULL)
                targetMap.put(String.valueOf(acc.Account_Number__r.AccountNumber),Integer.ValueOf(acc.Target__c));
        }
        
        for(Calculation__c cal: calcList )
        {
            if(cal.Account_Number__r.AccountNumber!=null && cal.Achievement__c!=null)
                acievementMap.put(String.valueOf(cal.Account_Number__r.AccountNumber),Integer.valueof(cal.Achievement__c));
            
        }
        
        
        for(String acc: targetMap.keySet())
        {
            if(targetMap.get(acc)!= null )
            {
                Integer balance,target,achievement;
                
                //if(targetMap.get(acc)!=null)
                    target = targetMap.get(acc);
                
                if(acievementMap.get(acc)!=null)
                    achievement = acievementMap.get(acc);
                
                target = target != null?target:0;
                
                achievement =achievement!=null? achievement : 0; 
                
                balance = target-achievement;
                
                System.debug('Account Number :: '+acc);
                System.debug('Target :: '+target);
                System.debug('Achievement :: '+achievement);
                System.debug('Balance :: '+balance);
            }
        }
    }
    
}