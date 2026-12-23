# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept Draft to work so I can use Portfolio.

  @EALC31203 @EAIV31300 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV31202.eamvt28618.id @EAIV31207 @EAIV31206 @EAIV31202
  Scenario: Accept Draft capability executes
    Given EAIV31300 (Scope Edits) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    And EAIV31202.eamvt28618.id (EAIV31202.eamvt28618.id) is set to "test-value"
    And EAIV31207 (Scope Key) is set to "test-value"
    And EAIV31206 (Scope Picks) is set to "test-value"
    When capability EALC31203 (Accept Draft) is invoked
    Then EAIV31202 (Scope Answer) is not empty
