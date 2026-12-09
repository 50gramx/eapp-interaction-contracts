# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot label Operational to work so I can use Portfolio.

  @EALC27187 @EAIV27170
  Scenario: Pick swot label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27187 (Pick swot label Operational) is invoked
    Then EAIV27170 (SWOT Label) is not empty
