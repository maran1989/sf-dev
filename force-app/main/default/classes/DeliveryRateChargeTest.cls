@isTest
public with sharing class DeliveryRateChargeTest {
  @isTest
  static void testTotalChargeOfTheOrder() {
    DeliveryRateCharge.Order order = new DeliveryRateCharge.Order();

    DeliveryRateCharge.Item firstItem = new DeliveryRateCharge.Item();
    firstItem.deliveryType = 'Same Day';
    firstItem.parcelSize = 'Small Parcel';

    DeliveryRateCharge.Item secondItem = new DeliveryRateCharge.Item();
    secondItem.deliveryType = 'Two Days';
    secondItem.parcelSize = 'Documents';

    List<DeliveryRateCharge.Item> items = new List<DeliveryRateCharge.Item>{
      firstItem,
      secondItem
    };
    order.items = items;

    Test.startTest();
    Double totalAmount = DeliveryRateCharge.CalculateFinalCharge(order);
    Test.stopTest();

    Assert.areEqual(8.0, totalAmount, 'Final Charge should be correct');
  }
}
