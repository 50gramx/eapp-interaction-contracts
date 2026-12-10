# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Serve Artifact to work so I can use Portfolio.

  @EALC27903 @EAIV27010 @EAIV27909 @EAIV27910 @EAIV27913
  Scenario: Serve Artifact capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27909 (Serve Artifact Input) is set to "test-value"
    And EAIV27910 (Serve Key Result Input) is set to "test-value"
    When capability EALC27903 (Serve Artifact) is invoked
    Then EAIV27913 (Serve Link Answer) is not empty
