# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Pay ways to work so I can use Pay.

  @EALC64352 @EAIV64220
  Scenario: Load Pay ways capability executes
    Given the Pay eApp is open
    When capability EALC64352 (Load Pay ways) is invoked
    Then EAIV64220 (Pay ways Answer) is not empty
