# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Reject Draft to work so I can use Portfolio.

  @EALC31300 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV31202.eamvt28618.id @EAIV31301 @EAIV31202
  Scenario: Reject Draft capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    And EAIV31202.eamvt28618.id (EAIV31202.eamvt28618.id) is set to "test-value"
    And EAIV31301 (Scope Reject Reason) is set to "test-value"
    When capability EALC31300 (Reject Draft) is invoked
    Then EAIV31202 (Scope Answer) is not empty
