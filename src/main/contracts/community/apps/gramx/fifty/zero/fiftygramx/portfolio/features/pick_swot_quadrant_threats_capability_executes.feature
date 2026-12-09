# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot quadrant threats to work so I can use Portfolio.

  @EALC27179 @EAIV27167
  Scenario: Pick swot quadrant threats capability executes
    Given the Portfolio eApp is open
    When capability EALC27179 (Pick swot quadrant threats) is invoked
    Then EAIV27167 (SWOT Quadrant) is not empty
