# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot quadrant strengths to work so I can use Portfolio.

  @EALC27176 @EAIV27167
  Scenario: Pick swot quadrant strengths capability executes
    Given the Portfolio eApp is open
    When capability EALC27176 (Pick swot quadrant strengths) is invoked
    Then EAIV27167 (SWOT Quadrant) is not empty
