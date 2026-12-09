# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team to work so I can use Portfolio.

  @EALC27449 @EAIV27408
  Scenario: Pick Team capability executes
    Given the Portfolio eApp is open
    When capability EALC27449 (Pick Team) is invoked
    Then EAIV27408 (Team charter Id) is not empty
