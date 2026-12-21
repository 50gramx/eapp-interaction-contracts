# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Top up: choose a way to work so I can use Pay.

  @EALC64336 @EAIV64216
  Scenario: Load Top up: choose a way capability executes
    Given the Pay eApp is open
    When capability EALC64336 (Load Top up: choose a way) is invoked
    Then EAIV64216 (Top up: choose a way Answer) is not empty
