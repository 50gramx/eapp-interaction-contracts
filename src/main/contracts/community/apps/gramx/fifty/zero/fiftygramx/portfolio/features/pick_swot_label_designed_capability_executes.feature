# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot label Designed to work so I can use Portfolio.

  @EALC27181 @EAIV27170
  Scenario: Pick swot label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27181 (Pick swot label Designed) is invoked
    Then EAIV27170 (SWOT Label) is not empty
