# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Business Case to work so I can use Portfolio.

  @EALC27099 @EAIV27078 @EAIV27086 @EAIV27087 @EAIV27088 @EAIV27089 @EAIV27090 @EAIV27091 @EAIV27079
  Scenario: Save Business Case capability executes
    Given EAIV27078 (Epic Id) is set to "test-value"
    And EAIV27086 (Case Problem) is set to "test-value"
    And EAIV27087 (Case Hypothesis) is set to "test-value"
    And EAIV27088 (Case Value) is set to "test-value"
    And EAIV27089 (Case Urgency) is set to "test-value"
    And EAIV27090 (Case Risk) is set to "test-value"
    And EAIV27091 (Case Size) is set to "test-value"
    When capability EALC27099 (Save Business Case) is invoked
    Then EAIV27079 (Case Answer) is not empty
