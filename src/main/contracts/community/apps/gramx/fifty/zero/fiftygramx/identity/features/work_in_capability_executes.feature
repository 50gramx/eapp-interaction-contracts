# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Work In to work so I can use Sign-in.

  @EALC31003 @EAIV31003
  Scenario: Work In capability executes
    Given the Sign-in eApp is open
    When capability EALC31003 (Work In) is invoked
    Then EAIV31003 (Sign-in Answer) is not empty
