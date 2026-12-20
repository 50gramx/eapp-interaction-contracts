# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot opportunities to work so I can use Portfolio.

  @EALC27174 @EAIV27171
  Scenario: Pick swot opportunities capability executes
    Given the Portfolio eApp is open
    When capability EALC27174 (Pick swot opportunities) is invoked
    Then EAIV27171 (SWOT Entry Id) is not empty
