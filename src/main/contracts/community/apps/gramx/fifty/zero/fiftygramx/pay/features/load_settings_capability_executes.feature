# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Settings to work so I can use Pay.

  @EALC64334 @EAIV64215
  Scenario: Load Settings capability executes
    Given the Pay eApp is open
    When capability EALC64334 (Load Settings) is invoked
    Then EAIV64215 (Settings Answer) is not empty
