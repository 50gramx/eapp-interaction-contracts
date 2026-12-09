# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Competitor to work so I can use Portfolio.

  @EALC27189 @EAIV27050.uid @EAIV27176 @EAIV27177 @EAIV27178 @EAIV27179 @EAIV27180 @EAIV27181 @EAIV27182 @EAIV27183 @EAIV27172
  Scenario: Add Competitor capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27176 (Competitor Name) is set to "test-value"
    And EAIV27177 (Competitor Kind) is set to "test-value"
    And EAIV27178 (Competitor Price) is set to "test-value"
    And EAIV27179 (Competitor Strength) is set to "test-value"
    And EAIV27180 (Competitor Weakness) is set to "test-value"
    And EAIV27181 (Competitor Momentum) is set to "test-value"
    And EAIV27182 (Competitor X) is set to "test-value"
    And EAIV27183 (Competitor Y) is set to "test-value"
    When capability EALC27189 (Add Competitor) is invoked
    Then EAIV27172 (Competitor Answer) is not empty
