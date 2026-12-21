# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Top up: bank virtual account to work so I can use Pay.

  @EALC64340 @EAIV64218
  Scenario: Load Top up: bank virtual account capability executes
    Given the Pay eApp is open
    When capability EALC64340 (Load Top up: bank virtual account) is invoked
    Then EAIV64218 (Top up: bank virtual account Answer) is not empty
