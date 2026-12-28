# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want See The List to work so I can use Portfolio.

  @EALC76008 @EAIV76004
  Scenario: See The List capability executes
    Given the Portfolio eApp is open
    When capability EALC76008 (See The List) is invoked
    Then EAIV76004 (Board View) is not empty
