# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick my work tab Assigned to work so I can use Portfolio.

  @EALC73210 @EAIV73200
  Scenario: Pick my work tab Assigned capability executes
    Given the Portfolio eApp is open
    When capability EALC73210 (Pick my work tab Assigned) is invoked
    Then EAIV73200 (My Work Tab) is not empty
