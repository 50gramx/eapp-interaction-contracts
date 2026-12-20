# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot quadrant opportunities to work so I can use Portfolio.

  @EALC27178 @EAIV27167
  Scenario: Pick swot quadrant opportunities capability executes
    Given the Portfolio eApp is open
    When capability EALC27178 (Pick swot quadrant opportunities) is invoked
    Then EAIV27167 (SWOT Quadrant) is not empty
