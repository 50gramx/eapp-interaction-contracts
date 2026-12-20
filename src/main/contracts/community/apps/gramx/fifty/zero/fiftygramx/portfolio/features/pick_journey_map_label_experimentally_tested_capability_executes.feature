# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Journey map label Experimentally tested to work so I can use Portfolio.

  @EALC27330 @EAIV27292
  Scenario: Pick Journey map label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27330 (Pick Journey map label Experimentally tested) is invoked
    Then EAIV27292 (Journey map Label) is not empty
