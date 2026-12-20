# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Authorize App to work so I can use Sign-in.

  @EALC31015 @EAIV31069
  Scenario: Authorize App capability executes
    Given the Sign-in eApp is open
    When capability EALC31015 (Authorize App) is invoked
    Then EAIV31069 (Authorize Answer) is not empty
