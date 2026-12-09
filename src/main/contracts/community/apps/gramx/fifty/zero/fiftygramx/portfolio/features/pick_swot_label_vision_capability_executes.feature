# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot label Vision to work so I can use Portfolio.

  @EALC27180 @EAIV27170
  Scenario: Pick swot label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27180 (Pick swot label Vision) is invoked
    Then EAIV27170 (SWOT Label) is not empty
