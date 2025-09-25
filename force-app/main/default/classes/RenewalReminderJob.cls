global class RenewalReminderJob implements Schedulable {
    global void execute(SchedulableContext sc) {
        // Find renewals expiring in 7 days
        List<Renewal__c> renewals = [
            SELECT Id, Customer_Account__c, Expiry_Date__c, Renewal_Status__c
            FROM Renewal__c
            WHERE Expiry_Date__c = :Date.today().addDays(7)
            AND Renewal_Status__c = 'Pending'
        ];
        
        // For demo, mark them as Notified
        for (Renewal__c r : renewals) {
            r.Renewal_Status__c = 'Notified';
        }
        update renewals;
    }
}