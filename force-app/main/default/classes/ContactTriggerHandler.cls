public with sharing class ContactTriggerHandler extends TriggerHandler {
  public override void beforeInsert() {
    setHelloWorld(Trigger.New);
  }

  private static void setHelloWorld(List<Contact> contacts) {
    for (Contact c : contacts) {
      c.Description = 'Hello World!';
    }
  }
}
