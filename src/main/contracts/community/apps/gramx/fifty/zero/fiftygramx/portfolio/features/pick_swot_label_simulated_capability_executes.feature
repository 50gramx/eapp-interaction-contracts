# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot label Simulated to work so I can use Portfolio.

  @EALC27182 @EAIV27170
  Scenario: Pick swot label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27182 (Pick swot label Simulated) is invoked
    Then EAIV27170 (SWOT Label) is not empty
