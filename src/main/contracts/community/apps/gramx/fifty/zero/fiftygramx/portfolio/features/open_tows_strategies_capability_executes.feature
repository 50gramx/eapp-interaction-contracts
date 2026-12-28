# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open TOWS strategies to work so I can use Portfolio.

  @EALC27513 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV27477 @EAIV76259
  Scenario: Open TOWS strategies capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    When capability EALC27513 (Open TOWS strategies) is invoked
    Then EAIV27477 (Portfolio List) is not empty
    Then EAIV76259 (TOWS Epics) is not empty
