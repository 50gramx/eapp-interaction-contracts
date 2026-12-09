# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick requirement to work so I can use Portfolio.

  @EALC27259 @EAIV27223
  Scenario: Pick requirement capability executes
    Given the Portfolio eApp is open
    When capability EALC27259 (Pick requirement) is invoked
    Then EAIV27223 (Solution Requirement Id) is not empty
