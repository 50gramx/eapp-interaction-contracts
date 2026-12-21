# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Rate card to work so I can use Pay.

  @EALC64358 @EAIV64223
  Scenario: Load Rate card capability executes
    Given the Pay eApp is open
    When capability EALC64358 (Load Rate card) is invoked
    Then EAIV64223 (Rate card Answer) is not empty
