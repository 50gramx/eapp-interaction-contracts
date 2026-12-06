# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Sign Out to work so I can use Sign-in.

  @EALC31002 @EAIV31003
  Scenario: Sign Out capability executes
    Given the Sign-in eApp is open
    When capability EALC31002 (Sign Out) is invoked
    Then EAIV31003 (Sign-in Answer) is not empty
