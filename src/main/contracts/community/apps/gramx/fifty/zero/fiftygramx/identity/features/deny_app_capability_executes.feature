# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Deny App to work so I can use Sign-in.

  @EALC31017 @EAIV31069
  Scenario: Deny App capability executes
    Given the Sign-in eApp is open
    When capability EALC31017 (Deny App) is invoked
    Then EAIV31069 (Authorize Answer) is not empty
