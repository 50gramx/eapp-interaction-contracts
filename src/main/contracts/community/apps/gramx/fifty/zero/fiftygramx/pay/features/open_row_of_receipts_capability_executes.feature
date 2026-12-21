# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Open row of Receipts to work so I can use Pay.

  @EALC64378 @EAIV64890
  Scenario: Open row of Receipts capability executes
    Given the Pay eApp is open
    When capability EALC64378 (Open row of Receipts) is invoked
    Then EAIV64890 (Selected Id) is not empty
