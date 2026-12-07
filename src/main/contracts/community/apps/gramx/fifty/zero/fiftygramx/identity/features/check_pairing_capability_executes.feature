# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Check Pairing to work so I can use Sign-in.

  @EALC31008 @EAIV31055 @EAIV31023
  Scenario: Check Pairing capability executes
    Given EAIV31055 (Challenge Id) is set to "test-value"
    When capability EALC31008 (Check Pairing) is invoked
    Then EAIV31023 (Pair Status Answer) is not empty
