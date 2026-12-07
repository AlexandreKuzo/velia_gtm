@isTest
public class BusinessHoursDurationServiceTest {
    @isTest
    static void testCalculate_WithValidDates() {
        BusinessHours bh = [SELECT Id FROM BusinessHours WHERE IsDefault = true LIMIT 1];

        BusinessHoursDurationService.Request req = new BusinessHoursDurationService.Request();
        req.startDate = Datetime.newInstance(2026, 4, 22, 10, 0, 0);
        req.endDate = Datetime.newInstance(2026, 4, 22, 12, 0, 0);

        List<BusinessHoursDurationService.Request> requests =
            new List<BusinessHoursDurationService.Request>{ req };

        Test.startTest();
        List<Long> results = BusinessHoursDurationService.calculate(requests);
        Test.stopTest();

        System.assertEquals(1, results.size());
    }
}