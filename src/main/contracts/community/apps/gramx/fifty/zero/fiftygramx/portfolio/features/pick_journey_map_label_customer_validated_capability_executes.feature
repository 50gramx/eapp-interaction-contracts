# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Journey map label Customer validated to work so I can use Portfolio.

  @EALC27332 @EAIV27292
  Scenario: Pick Journey map label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27332 (Pick Journey map label Customer validated) is invoked
    Then EAIV27292 (Journey map Label) is not empty
