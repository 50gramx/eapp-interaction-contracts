# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Load Handoff Request to work so I can use Sign-in.

  @EALC31021 @EAIV31070
  Scenario: Load Handoff Request capability executes
    Given the Sign-in eApp is open
    When capability EALC31021 (Load Handoff Request) is invoked
    Then EAIV31070 (Handoff Request) is not empty
