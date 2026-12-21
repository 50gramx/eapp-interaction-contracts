# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Allowances to work so I can use Pay.

  @EALC64310 @EAIV64213
  Scenario: Load Allowances capability executes
    Given the Pay eApp is open
    When capability EALC64310 (Load Allowances) is invoked
    Then EAIV64213 (Allowances Answer) is not empty
