# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis section Outcome to work so I can use Portfolio.

  @EALC27413 @EAIV27373
  Scenario: Pick Lean UX hypothesis section Outcome capability executes
    Given the Portfolio eApp is open
    When capability EALC27413 (Pick Lean UX hypothesis section Outcome) is invoked
    Then EAIV27373 (Lean UX hypothesis Section Key) is not empty
