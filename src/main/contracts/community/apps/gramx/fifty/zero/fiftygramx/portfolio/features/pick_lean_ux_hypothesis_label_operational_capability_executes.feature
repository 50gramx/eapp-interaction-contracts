# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis label Operational to work so I can use Portfolio.

  @EALC27425 @EAIV27376
  Scenario: Pick Lean UX hypothesis label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27425 (Pick Lean UX hypothesis label Operational) is invoked
    Then EAIV27376 (Lean UX hypothesis Label) is not empty
