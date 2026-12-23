# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept All Draft to work so I can use Portfolio.

  @EALC31301 @EAIV31206
  Scenario: Accept All Draft capability executes
    Given the Portfolio eApp is open
    When capability EALC31301 (Accept All Draft) is invoked
    Then EAIV31206 (Scope Picks) is not empty
