public with sharing class DeliveryRateCharge {
  @TestVisible
  private class Order {
    public List<Item> items;
  }

  @TestVisible
  private class Item {
    public String deliveryType;
    public String parcelSize;
  }

  public static Double CalculateFinalCharge(Order currentOrder) {
    Double totalCharge = 0;
    if (currentOrder != null && !currentOrder.items.isEmpty()) {
      for (Item i : currentOrder.items) {
        totalCharge += getRate(i);
      }
    }
    return totalCharge;
  }

  private static Double getRate(Item item) {
    Double finalRate = 0;
    if (item.deliveryType == 'Same Day') {
      switch on item.parcelSize {
        when 'Documents' {
          finalRate = 4.0;
        }
        when 'Small Parcel' {
          finalRate = 7.0;
        }
        when 'LargeParcel' {
          finalRate = 9.0;
        }
      }
    } else if (item.deliveryType == 'Two Days') {
      switch on item.parcelSize {
        when 'Documents' {
          finalRate = 1.0;
        }
        when 'Small Parcel' {
          finalRate = 2.5;
        }
        when 'LargeParcel' {
          finalRate = 3.0;
        }
      }
    }
    return finalRate;
  }
}
