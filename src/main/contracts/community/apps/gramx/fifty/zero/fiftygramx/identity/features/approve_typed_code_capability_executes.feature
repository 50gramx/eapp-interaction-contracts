# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Approve Typed Code to work so I can use Sign-in.

  @EALC31014 @EAIV31066
  Scenario: Approve Typed Code capability executes
    Given the Sign-in eApp is open
    When capability EALC31014 (Approve Typed Code) is invoked
    Then EAIV31066 (Pair Code) is not empty
