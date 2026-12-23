# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick my work tab Mentioned to work so I can use Portfolio.

  @EALC73212 @EAIV73200
  Scenario: Pick my work tab Mentioned capability executes
    Given the Portfolio eApp is open
    When capability EALC73212 (Pick my work tab Mentioned) is invoked
    Then EAIV73200 (My Work Tab) is not empty
