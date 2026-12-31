# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Go back to an earlier version to work so I can use Portfolio.

  @EALC79017 @EAIV27050.uid @EAIV79013 @EAIV79022 @EAIV79024 @EAIV79007
  Scenario: Go back to an earlier version capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79013 (Open SOP Id) is set to "test-value"
    And EAIV79022 (Version To Go Back To) is set to "test-value"
    And EAIV79024 (Go Back Reason) is set to "test-value"
    When capability EALC79017 (Go back to an earlier version) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
