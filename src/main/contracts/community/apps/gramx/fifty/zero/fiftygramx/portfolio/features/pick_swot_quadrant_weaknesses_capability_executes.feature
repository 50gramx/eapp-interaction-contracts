# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot quadrant weaknesses to work so I can use Portfolio.

  @EALC27177 @EAIV27167
  Scenario: Pick swot quadrant weaknesses capability executes
    Given the Portfolio eApp is open
    When capability EALC27177 (Pick swot quadrant weaknesses) is invoked
    Then EAIV27167 (SWOT Quadrant) is not empty
