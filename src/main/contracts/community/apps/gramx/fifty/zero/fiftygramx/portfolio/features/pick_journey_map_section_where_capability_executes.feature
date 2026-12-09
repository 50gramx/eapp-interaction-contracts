# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Journey map section Where to work so I can use Portfolio.

  @EALC27322 @EAIV27289
  Scenario: Pick Journey map section Where capability executes
    Given the Portfolio eApp is open
    When capability EALC27322 (Pick Journey map section Where) is invoked
    Then EAIV27289 (Journey map Section Key) is not empty
