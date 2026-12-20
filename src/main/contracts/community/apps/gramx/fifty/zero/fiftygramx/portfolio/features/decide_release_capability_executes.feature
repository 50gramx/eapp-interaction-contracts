# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Decide Release to work so I can use Portfolio.

  @EALC27105 @EAIV27094 @EAIV27104 @EAIV27050.uid @EAIV27105 @EAIV27095
  Scenario: Decide Release capability executes
    Given EAIV27094 (Release Id) is set to "test-value"
    And EAIV27104 (Release Decision) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27105 (Release Reason) is set to "test-value"
    When capability EALC27105 (Decide Release) is invoked
    Then EAIV27095 (Release Answer) is not empty
