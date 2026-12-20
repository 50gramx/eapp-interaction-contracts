# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas epic to work so I can use Portfolio.

  @EALC27158 @EAIV27149
  Scenario: Pick canvas epic capability executes
    Given the Portfolio eApp is open
    When capability EALC27158 (Pick canvas epic) is invoked
    Then EAIV27149 (Canvas Epic) is not empty
