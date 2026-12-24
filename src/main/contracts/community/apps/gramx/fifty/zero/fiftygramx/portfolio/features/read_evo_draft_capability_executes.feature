# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Read Evo Draft to work so I can use Portfolio.

  @EALC31306 @EAIV27050.uid @EAIV27126.eamvt27182.gramx @EAIV31211 @EAIV31214 @EAIV31213.eamvt28613 @EAIV31213.eamvt28614 @EAIV31213.eamvt28622 @EAIV31215.stories @EAIV31213
  Scenario: Read Evo Draft capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27126.eamvt27182.gramx (EAIV27126.eamvt27182.gramx) is set to "test-value"
    And EAIV31211 (Scope Session Id) is set to "test-value"
    And EAIV31214 (Scope Session) is set to "test-value"
    And EAIV31213.eamvt28613 (EAIV31213.eamvt28613) is set to "test-value"
    And EAIV31213.eamvt28614 (EAIV31213.eamvt28614) is set to "test-value"
    And EAIV31213.eamvt28622 (EAIV31213.eamvt28622) is set to "test-value"
    And EAIV31215.stories (EAIV31215.stories) is set to "test-value"
    When capability EALC31306 (Read Evo Draft) is invoked
    Then EAIV31213 (Scope Read) is not empty
