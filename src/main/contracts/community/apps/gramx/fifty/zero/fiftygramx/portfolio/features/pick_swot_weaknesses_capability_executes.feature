# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot weaknesses to work so I can use Portfolio.

  @EALC27173 @EAIV27171
  Scenario: Pick swot weaknesses capability executes
    Given the Portfolio eApp is open
    When capability EALC27173 (Pick swot weaknesses) is invoked
    Then EAIV27171 (SWOT Entry Id) is not empty
