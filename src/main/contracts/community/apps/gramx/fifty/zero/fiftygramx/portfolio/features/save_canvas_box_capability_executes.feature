# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Canvas Box to work so I can use Portfolio.

  @EALC27141 @EAIV27050.uid @EAIV27146 @EAIV27147 @EAIV27148 @EAIV27149 @EAIV27145 @EAIV27143
  Scenario: Save Canvas Box capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27146 (Canvas Box Key) is set to "test-value"
    And EAIV27147 (Canvas Side) is set to "test-value"
    And EAIV27148 (Canvas Words) is set to "test-value"
    And EAIV27149 (Canvas Epic) is set to "test-value"
    And EAIV27145 (Canvas Revision) is set to "test-value"
    When capability EALC27141 (Save Canvas Box) is invoked
    Then EAIV27143 (Canvas Answer) is not empty
