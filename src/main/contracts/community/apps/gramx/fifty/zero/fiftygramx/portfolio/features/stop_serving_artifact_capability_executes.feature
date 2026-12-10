# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Stop Serving Artifact to work so I can use Portfolio.

  @EALC27904 @EAIV27010 @EAIV27909 @EAIV27910 @EAIV27913
  Scenario: Stop Serving Artifact capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27909 (Serve Artifact Input) is set to "test-value"
    And EAIV27910 (Serve Key Result Input) is set to "test-value"
    When capability EALC27904 (Stop Serving Artifact) is invoked
    Then EAIV27913 (Serve Link Answer) is not empty
