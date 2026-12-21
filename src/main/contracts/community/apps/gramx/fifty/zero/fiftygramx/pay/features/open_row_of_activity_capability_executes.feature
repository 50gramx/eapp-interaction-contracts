# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Open row of Activity to work so I can use Pay.

  @EALC64377 @EAIV64890
  Scenario: Open row of Activity capability executes
    Given the Pay eApp is open
    When capability EALC64377 (Open row of Activity) is invoked
    Then EAIV64890 (Selected Id) is not empty
