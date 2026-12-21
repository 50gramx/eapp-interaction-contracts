# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Draft My Board to work so I can use Portfolio.

  @EALC31201 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV31203 @EAIV31202
  Scenario: Draft My Board capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    And EAIV31203 (Scope Text) is set to "hello from scenario test"
    When capability EALC31201 (Draft My Board) is invoked
    Then EAIV31202 (Scope Answer) is not empty
