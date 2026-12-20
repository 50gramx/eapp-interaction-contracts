# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Approve Request to work so I can use Sign-in.

  @EALC31019 @EAIV31071
  Scenario: Approve Request capability executes
    Given the Sign-in eApp is open
    When capability EALC31019 (Approve Request) is invoked
    Then EAIV31071 (Handoff Result) is not empty
