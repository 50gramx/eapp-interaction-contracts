# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Select approval to work so I can use Portfolio.

  @EALC27542 @EAIV73225 @EAIV27516 @EAIV27517
  Scenario: Select approval capability executes
    Given the Portfolio eApp is open
    When capability EALC27542 (Select approval) is invoked
    Then EAIV73225 (Selected Approval Title) is not empty
    Then EAIV27516 (Selected item id) is not empty
    Then EAIV27517 (Selected item kind) is not empty
