# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Kanban to work so I can use Portfolio.

  @EALC27091 @EAIV27126.eamvt27182.gramx @EAIV27076
  Scenario: Load Kanban capability executes
    Given EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    When capability EALC27091 (Load Kanban) is invoked
    Then EAIV27076 (Kanban Answer) is not empty
