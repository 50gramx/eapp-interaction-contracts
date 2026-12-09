# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Key Result to work so I can use Portfolio.

  @EALC27160 @EAIV27050.uid @EAIV27152 @EAIV27154 @EAIV27155 @EAIV27156 @EAIV27157 @EAIV27158 @EAIV27159 @EAIV27160 @EAIV27153 @EAIV27150
  Scenario: Save Key Result capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27152 (Theme Id) is set to "test-value"
    And EAIV27154 (Key Result Id) is set to "test-value"
    And EAIV27155 (Key Result Name) is set to "test-value"
    And EAIV27156 (Key Result Target) is set to "test-value"
    And EAIV27157 (Key Result Actual) is set to "test-value"
    And EAIV27158 (Key Result Unit) is set to "test-value"
    And EAIV27159 (Key Result Source) is set to "test-value"
    And EAIV27160 (Key Result Direction) is set to "test-value"
    And EAIV27153 (Theme Revision) is set to "test-value"
    When capability EALC27160 (Save Key Result) is invoked
    Then EAIV27150 (Theme Answer) is not empty
