# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Research findings to work so I can use Portfolio.

  @EALC76118 @EAIV27313 @EAIV76217
  Scenario: Change Research findings capability executes
    Given the Portfolio eApp is open
    When capability EALC76118 (Change Research findings) is invoked
    Then EAIV27313 (Research log Section Key) is not empty
    Then EAIV76217 (Research Section Title) is not empty
