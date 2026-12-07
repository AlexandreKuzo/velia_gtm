public with sharing class BusinessHoursDurationService {
    @InvocableMethod(label='Calculate Business Hours Duration')
    public static List<Long> calculate(List<Request> requests) {
        Id bhId = [SELECT Id FROM BusinessHours WHERE IsDefault = true LIMIT 1].Id;
        List<Long> results = new List<Long>();
 
        for (Request r : requests) {
            if (r.startDate == null || r.endDate == null) {
                results.add(null);
            } else {
                results.add(BusinessHours.diff(bhId, r.startDate, r.endDate));
            }
        }
        return results;
    }
 
    public class Request {
        @InvocableVariable(required=true)
        public Datetime startDate;
 
        @InvocableVariable(required=true)
        public Datetime endDate;
    }
 }