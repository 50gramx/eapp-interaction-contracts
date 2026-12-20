# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Journey map section Opportunities to work so I can use Portfolio.

  @EALC27326 @EAIV27289
  Scenario: Pick Journey map section Opportunities capability executes
    Given the Portfolio eApp is open
    When capability EALC27326 (Pick Journey map section Opportunities) is invoked
    Then EAIV27289 (Journey map Section Key) is not empty
