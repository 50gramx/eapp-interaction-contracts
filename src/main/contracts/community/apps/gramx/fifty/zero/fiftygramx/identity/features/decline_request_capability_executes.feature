# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Decline Request to work so I can use Sign-in.

  @EALC31020 @EAIV31071
  Scenario: Decline Request capability executes
    Given the Sign-in eApp is open
    When capability EALC31020 (Decline Request) is invoked
    Then EAIV31071 (Handoff Result) is not empty
