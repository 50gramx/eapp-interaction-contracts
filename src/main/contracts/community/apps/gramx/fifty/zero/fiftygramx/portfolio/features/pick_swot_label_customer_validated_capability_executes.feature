# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot label Customer validated to work so I can use Portfolio.

  @EALC27185 @EAIV27170
  Scenario: Pick swot label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27185 (Pick swot label Customer validated) is invoked
    Then EAIV27170 (SWOT Label) is not empty
