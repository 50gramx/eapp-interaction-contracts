# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Lean UX hypothesis section Hypothesis (we believe ... will ... for ...) to work so I can use Portfolio.

  @EALC27415 @EAIV27373
  Scenario: Pick Lean UX hypothesis section Hypothesis (we believe ... will ... for ...) capability executes
    Given the Portfolio eApp is open
    When capability EALC27415 (Pick Lean UX hypothesis section Hypothesis (we believe ... will ... for ...)) is invoked
    Then EAIV27373 (Lean UX hypothesis Section Key) is not empty
