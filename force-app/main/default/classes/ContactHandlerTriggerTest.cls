@isTest
public with sharing class ContactHandlerTriggerTest {
  @isTest
  static void testShouldSetHelloWorldInDescription() {
    Contact c = new Contact(LastName = 'Smith');
    insert c;

    Test.startTest();
    Contact contact = [SELECT Description FROM Contact WHERE Id = :c.Id];
    Test.stopTest();

    Assert.areEqual(
      'Hello World!',
      contact.Description,
      'Contact Description should be Hello World'
    );
  }
}
