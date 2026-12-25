# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose document SWOT to work so I can use Portfolio.

  @EALC73255 @EAIV27570
  Scenario: Choose document SWOT capability executes
    Given the Portfolio eApp is open
    When capability EALC73255 (Choose document SWOT) is invoked
    Then EAIV27570 (Settings Document Kind) is not empty
