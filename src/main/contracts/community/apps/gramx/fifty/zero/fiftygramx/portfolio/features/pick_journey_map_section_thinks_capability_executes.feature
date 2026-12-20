# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Journey map section Thinks to work so I can use Portfolio.

  @EALC27323 @EAIV27289
  Scenario: Pick Journey map section Thinks capability executes
    Given the Portfolio eApp is open
    When capability EALC27323 (Pick Journey map section Thinks) is invoked
    Then EAIV27289 (Journey map Section Key) is not empty
