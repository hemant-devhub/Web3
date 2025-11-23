import Debug "mo:base/Debug";

actor DBank {
 stable var currentValue: Nat = 300;
  // currentValue := 100;

  let id = 23726463726388273;
  // Debug.print(debug_show(id, "This is your id"));

  public func topUp(amount: Nat) {
    currentValue += amount;
    Debug.print(debug_show(currentValue));
  };

  public func withdrawl(amount: Nat) {
    let tempValue: Int = currentValue - amount;

    if (tempValue >= 0) {
    currentValue -= amount;
    Debug.print(debug_show(currentValue));
    } else {
      Debug.print("Amount too large, current value less than zero")
    }
  };

  public query func currentBalance(): async Nat {
    return currentValue;
  };

  // topUp();
}