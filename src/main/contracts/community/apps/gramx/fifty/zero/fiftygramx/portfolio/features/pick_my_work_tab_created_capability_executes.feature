# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick my work tab Created to work so I can use Portfolio.

  @EALC73213 @EAIV73200
  Scenario: Pick my work tab Created capability executes
    Given the Portfolio eApp is open
    When capability EALC73213 (Pick my work tab Created) is invoked
    Then EAIV73200 (My Work Tab) is not empty
