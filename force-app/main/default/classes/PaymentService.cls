public class PaymentService {
    @future(callout=true)   // async callout
    public static void sendPayment(String accountId, Decimal amount) {
        try {
            Http http = new Http();
            HttpRequest request = new HttpRequest();
            
            // Using Named Credential
            request.setEndpoint('callout:PaymentAPI/api/users');  
            request.setMethod('POST');
            request.setHeader('Content-Type', 'application/json');
            
            // Sample request body
            String body = '{"accountId": "' + accountId + '", "amount": "' + amount + '"}';
            request.setBody(body);
            
            HttpResponse response = http.send(request);
            
            if (response.getStatusCode() == 201) {
                System.debug('Payment request successful: ' + response.getBody());
            } else {
                System.debug('Payment request failed: ' + response.getStatusCode() + ' ' + response.getBody());
            }
        } catch (Exception e) {
            System.debug('Error: ' + e.getMessage());
        }
    }
}