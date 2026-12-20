# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Themes to work so I can use Portfolio.

  @EALC27123 @EAIV27132
  Scenario: Load Themes capability executes
    Given the Portfolio eApp is open
    When capability EALC27123 (Load Themes) is invoked
    Then EAIV27132 (Theme List Answer) is not empty
