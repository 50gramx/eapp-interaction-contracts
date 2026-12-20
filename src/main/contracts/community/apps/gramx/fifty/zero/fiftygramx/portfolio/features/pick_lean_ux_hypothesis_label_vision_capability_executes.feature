# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis label Vision to work so I can use Portfolio.

  @EALC27418 @EAIV27376
  Scenario: Pick Lean UX hypothesis label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27418 (Pick Lean UX hypothesis label Vision) is invoked
    Then EAIV27376 (Lean UX hypothesis Label) is not empty
