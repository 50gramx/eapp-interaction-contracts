# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis section Result to work so I can use Portfolio.

  @EALC27417 @EAIV27373
  Scenario: Pick Lean UX hypothesis section Result capability executes
    Given the Portfolio eApp is open
    When capability EALC27417 (Pick Lean UX hypothesis section Result) is invoked
    Then EAIV27373 (Lean UX hypothesis Section Key) is not empty
