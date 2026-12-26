# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Read Device Account to work so I can use Sign-in.

  @EALC31325 @EAIV31327
  Scenario: Read Device Account capability executes
    Given the Sign-in eApp is open
    When capability EALC31325 (Read Device Account) is invoked
    Then EAIV31327 (Device Account Answer) is not empty
