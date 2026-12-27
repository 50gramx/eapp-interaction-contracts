# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Roadmap Views to work so I can use Portfolio.

  @EALC74001 @EAIV27126.eamvt27182.gramx @EAIV74002 @EAIV74003
  Scenario: Load Roadmap Views capability executes
    Given EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    When capability EALC74001 (Load Roadmap Views) is invoked
    Then EAIV74002 (Roadmap Epics) is not empty
    Then EAIV74003 (Roadmap Map Items) is not empty
