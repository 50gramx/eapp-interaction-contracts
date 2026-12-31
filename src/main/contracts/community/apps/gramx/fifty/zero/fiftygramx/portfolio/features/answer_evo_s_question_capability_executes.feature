# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Answer Evo's Question to work so I can use Portfolio.

  @EALC76331 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV31211 @EAIV76335 @EAIV31214 @EAIV76336.eamvt28613 @EAIV76336
  Scenario: Answer Evo's Question capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    And EAIV31211 (Scope Session Id) is set to "test-value"
    And EAIV76335 (Your Answer) is set to "test-value"
    And EAIV31214 (Scope Session) is set to "test-value"
    And EAIV76336.eamvt28613 (EAIV76336.eamvt28613) is set to "test-value"
    When capability EALC76331 (Answer Evo's Question) is invoked
    Then EAIV76336 (Scope Answer Answer) is not empty
