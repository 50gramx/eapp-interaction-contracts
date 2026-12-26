# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Make Device Code to work so I can use Sign-in.

  @EALC31328 @EAIV31329
  Scenario: Make Device Code capability executes
    Given the Sign-in eApp is open
    When capability EALC31328 (Make Device Code) is invoked
    Then EAIV31329 (Device Code Answer) is not empty
