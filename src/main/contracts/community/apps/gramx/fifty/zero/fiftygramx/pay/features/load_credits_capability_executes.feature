# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Credits to work so I can use Pay.

  @EALC64296 @EAIV64209
  Scenario: Load Credits capability executes
    Given the Pay eApp is open
    When capability EALC64296 (Load Credits) is invoked
    Then EAIV64209 (Credits Answer) is not empty
