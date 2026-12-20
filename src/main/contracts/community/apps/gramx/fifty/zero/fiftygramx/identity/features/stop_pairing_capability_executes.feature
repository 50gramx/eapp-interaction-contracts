# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Stop Pairing to work so I can use Sign-in.

  @EALC31007 @EAIV31050
  Scenario: Stop Pairing capability executes
    Given the Sign-in eApp is open
    When capability EALC31007 (Stop Pairing) is invoked
    Then EAIV31050 (Pairing Open) is not empty
