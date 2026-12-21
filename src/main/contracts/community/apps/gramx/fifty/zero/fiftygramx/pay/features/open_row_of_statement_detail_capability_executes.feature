# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Open row of Statement detail to work so I can use Pay.

  @EALC64380 @EAIV64890
  Scenario: Open row of Statement detail capability executes
    Given the Pay eApp is open
    When capability EALC64380 (Open row of Statement detail) is invoked
    Then EAIV64890 (Selected Id) is not empty
