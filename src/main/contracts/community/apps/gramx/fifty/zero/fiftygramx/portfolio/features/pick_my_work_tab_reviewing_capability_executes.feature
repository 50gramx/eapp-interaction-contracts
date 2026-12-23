# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick my work tab Reviewing to work so I can use Portfolio.

  @EALC73211 @EAIV73200
  Scenario: Pick my work tab Reviewing capability executes
    Given the Portfolio eApp is open
    When capability EALC73211 (Pick my work tab Reviewing) is invoked
    Then EAIV73200 (My Work Tab) is not empty
