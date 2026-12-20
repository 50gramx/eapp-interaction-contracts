# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis section Users to work so I can use Portfolio.

  @EALC27412 @EAIV27373
  Scenario: Pick Lean UX hypothesis section Users capability executes
    Given the Portfolio eApp is open
    When capability EALC27412 (Pick Lean UX hypothesis section Users) is invoked
    Then EAIV27373 (Lean UX hypothesis Section Key) is not empty
