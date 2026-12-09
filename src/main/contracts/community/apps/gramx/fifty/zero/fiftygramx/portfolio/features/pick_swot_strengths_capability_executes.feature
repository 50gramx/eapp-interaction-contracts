# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot strengths to work so I can use Portfolio.

  @EALC27172 @EAIV27171
  Scenario: Pick swot strengths capability executes
    Given the Portfolio eApp is open
    When capability EALC27172 (Pick swot strengths) is invoked
    Then EAIV27171 (SWOT Entry Id) is not empty
