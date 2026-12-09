# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Close Key Result to work so I can use Portfolio.

  @EALC27161 @EAIV27050.uid @EAIV27152 @EAIV27154 @EAIV27162 @EAIV27161 @EAIV27163 @EAIV27153 @EAIV27150
  Scenario: Close Key Result capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27152 (Theme Id) is set to "test-value"
    And EAIV27154 (Key Result Id) is set to "test-value"
    And EAIV27162 (Key Result Action) is set to "test-value"
    And EAIV27161 (Key Result Score) is set to "test-value"
    And EAIV27163 (Key Result Raise To) is set to "test-value"
    And EAIV27153 (Theme Revision) is set to "test-value"
    When capability EALC27161 (Close Key Result) is invoked
    Then EAIV27150 (Theme Answer) is not empty
