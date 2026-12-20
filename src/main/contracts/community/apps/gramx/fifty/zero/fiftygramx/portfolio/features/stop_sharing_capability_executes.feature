# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Stop Sharing to work so I can use Portfolio.

  @EALC27119 @EAIV27050.uid @EAIV27117
  Scenario: Stop Sharing capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27119 (Stop Sharing) is invoked
    Then EAIV27117 (Share Answer) is not empty
