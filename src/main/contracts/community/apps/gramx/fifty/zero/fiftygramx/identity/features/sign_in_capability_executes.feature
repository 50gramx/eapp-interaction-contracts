# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Sign In to work so I can use Sign-in.

  @EALC31001 @EAIV31003
  Scenario: Sign In capability executes
    Given the Sign-in eApp is open
    When capability EALC31001 (Sign In) is invoked
    Then EAIV31003 (Sign-in Answer) is not empty
