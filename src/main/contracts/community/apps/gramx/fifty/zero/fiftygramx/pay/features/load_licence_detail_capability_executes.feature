# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Licence detail to work so I can use Pay.

  @EALC64300 @EAIV64212
  Scenario: Load Licence detail capability executes
    Given the Pay eApp is open
    When capability EALC64300 (Load Licence detail) is invoked
    Then EAIV64212 (Licence detail Answer) is not empty
