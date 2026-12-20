# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Start Pairing to work so I can use Sign-in.

  @EALC31006 @EAIV31058 @EAIV31019 @EAIV31050
  Scenario: Start Pairing capability executes
    Given EAIV31058 (Device Label) is set to "test-value"
    When capability EALC31006 (Start Pairing) is invoked
    Then EAIV31019 (Pair Begin Answer) is not empty
    Then EAIV31050 (Pairing Open) is not empty
