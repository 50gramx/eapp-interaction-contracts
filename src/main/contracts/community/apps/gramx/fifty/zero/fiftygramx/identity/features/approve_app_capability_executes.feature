# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Approve App to work so I can use Sign-in.

  @EALC31016 @EAIV31069
  Scenario: Approve App capability executes
    Given the Sign-in eApp is open
    When capability EALC31016 (Approve App) is invoked
    Then EAIV31069 (Authorize Answer) is not empty
