# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Sign In With Microsoft to work so I can use Sign-in.

  @EALC31022 @EAIV31003
  Scenario: Sign In With Microsoft capability executes
    Given the Sign-in eApp is open
    When capability EALC31022 (Sign In With Microsoft) is invoked
    Then EAIV31003 (Sign-in Answer) is not empty
