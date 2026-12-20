# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Journey map section Pains to work so I can use Portfolio.

  @EALC27325 @EAIV27289
  Scenario: Pick Journey map section Pains capability executes
    Given the Portfolio eApp is open
    When capability EALC27325 (Pick Journey map section Pains) is invoked
    Then EAIV27289 (Journey map Section Key) is not empty
