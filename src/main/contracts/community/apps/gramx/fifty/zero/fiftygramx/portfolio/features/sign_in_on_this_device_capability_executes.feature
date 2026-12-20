# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Sign In On This Device to work so I can use Portfolio.

  @EALC27760 @EAIV27760
  Scenario: Sign In On This Device capability executes
    Given the Portfolio eApp is open
    When capability EALC27760 (Sign In On This Device) is invoked
    Then EAIV27760 (Handoff Start Result) is not empty
