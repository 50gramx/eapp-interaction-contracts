# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot label Experimentally tested to work so I can use Portfolio.

  @EALC27183 @EAIV27170
  Scenario: Pick swot label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27183 (Pick swot label Experimentally tested) is invoked
    Then EAIV27170 (SWOT Label) is not empty
