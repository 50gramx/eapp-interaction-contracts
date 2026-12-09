# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis label Customer validated to work so I can use Portfolio.

  @EALC27423 @EAIV27376
  Scenario: Pick Lean UX hypothesis label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27423 (Pick Lean UX hypothesis label Customer validated) is invoked
    Then EAIV27376 (Lean UX hypothesis Label) is not empty
