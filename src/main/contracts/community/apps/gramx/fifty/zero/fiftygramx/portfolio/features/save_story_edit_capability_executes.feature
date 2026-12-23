# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Story Edit to work so I can use Portfolio.

  @EALC31302 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV31202.eamvt28618.id @EAIV31310 @EAIV31311 @EAIV31312 @EAIV31313 @EAIV31316 @EAIV31315
  Scenario: Save Story Edit capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    And EAIV31202.eamvt28618.id (EAIV31202.eamvt28618.id) is set to "test-value"
    And EAIV31310 (Edit Story Number) is set to "test-value"
    And EAIV31311 (Edit Story Title) is set to "test-value"
    And EAIV31312 (Edit Story Estimate) is set to "test-value"
    And EAIV31313 (Edit Story Acceptance) is set to "test-value"
    And EAIV31316 (Edit Leave Out) is set to "test-value"
    When capability EALC31302 (Save Story Edit) is invoked
    Then EAIV31315 (Edit Answer) is not empty
