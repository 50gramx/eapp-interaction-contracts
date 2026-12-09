# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis section Solution to work so I can use Portfolio.

  @EALC27414 @EAIV27373
  Scenario: Pick Lean UX hypothesis section Solution capability executes
    Given the Portfolio eApp is open
    When capability EALC27414 (Pick Lean UX hypothesis section Solution) is invoked
    Then EAIV27373 (Lean UX hypothesis Section Key) is not empty
