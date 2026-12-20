# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Epics to work so I can use Portfolio.

  @EALC27124 @EAIV27133
  Scenario: Load Epics capability executes
    Given the Portfolio eApp is open
    When capability EALC27124 (Load Epics) is invoked
    Then EAIV27133 (Epic List Answer) is not empty
