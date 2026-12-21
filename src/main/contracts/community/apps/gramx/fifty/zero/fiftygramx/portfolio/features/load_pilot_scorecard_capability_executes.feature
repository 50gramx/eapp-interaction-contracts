# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Pilot Scorecard to work so I can use Portfolio.

  @EALC31204 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV31205
  Scenario: Load Pilot Scorecard capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    When capability EALC31204 (Load Pilot Scorecard) is invoked
    Then EAIV31205 (Pilot Read) is not empty
