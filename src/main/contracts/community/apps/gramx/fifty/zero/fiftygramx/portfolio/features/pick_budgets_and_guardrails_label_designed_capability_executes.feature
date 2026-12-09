# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails label Designed to work so I can use Portfolio.

  @EALC27487 @EAIV27447
  Scenario: Pick Budgets and guardrails label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27487 (Pick Budgets and guardrails label Designed) is invoked
    Then EAIV27447 (Budgets and guardrails Label) is not empty
