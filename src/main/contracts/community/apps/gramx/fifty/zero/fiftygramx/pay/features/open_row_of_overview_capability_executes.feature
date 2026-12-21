# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Open row of Overview to work so I can use Pay.

  @EALC64376 @EAIV64890
  Scenario: Open row of Overview capability executes
    Given the Pay eApp is open
    When capability EALC64376 (Open row of Overview) is invoked
    Then EAIV64890 (Selected Id) is not empty
