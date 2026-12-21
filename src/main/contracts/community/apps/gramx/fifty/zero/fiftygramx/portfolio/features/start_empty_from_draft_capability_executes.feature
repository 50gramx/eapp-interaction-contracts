# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start Empty From Draft to work so I can use Portfolio.

  @EALC31202 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV31202.eamvt28618.id @EAIV31202
  Scenario: Start Empty From Draft capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    And EAIV31202.eamvt28618.id (EAIV31202.eamvt28618.id) is set to "test-value"
    When capability EALC31202 (Start Empty From Draft) is invoked
    Then EAIV31202 (Scope Answer) is not empty
