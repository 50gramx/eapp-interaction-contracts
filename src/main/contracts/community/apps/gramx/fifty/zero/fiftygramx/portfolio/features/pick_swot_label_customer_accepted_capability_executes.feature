# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot label Customer accepted to work so I can use Portfolio.

  @EALC27186 @EAIV27170
  Scenario: Pick swot label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27186 (Pick swot label Customer accepted) is invoked
    Then EAIV27170 (SWOT Label) is not empty
