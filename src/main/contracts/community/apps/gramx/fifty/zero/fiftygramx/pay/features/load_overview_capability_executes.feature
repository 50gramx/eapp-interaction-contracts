# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Overview to work so I can use Pay.

  @EALC64282 @EAIV64202
  Scenario: Load Overview capability executes
    Given the Pay eApp is open
    When capability EALC64282 (Load Overview) is invoked
    Then EAIV64202 (Overview Answer) is not empty
