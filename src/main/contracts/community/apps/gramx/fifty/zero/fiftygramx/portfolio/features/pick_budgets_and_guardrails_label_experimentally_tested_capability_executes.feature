# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Budgets and guardrails label Experimentally tested to work so I can use Portfolio.

  @EALC27489 @EAIV27447
  Scenario: Pick Budgets and guardrails label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27489 (Pick Budgets and guardrails label Experimentally tested) is invoked
    Then EAIV27447 (Budgets and guardrails Label) is not empty
