# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start the run to work so I can use Portfolio.

  @EALC79026 @EAIV27050.uid @EAIV79013 @EAIV79025 @EAIV79027 @EAIV79028 @EAIV79007
  Scenario: Start the run capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79013 (Open SOP Id) is set to "test-value"
    And EAIV79025 (Run Work Id) is set to "test-value"
    And EAIV79027 (Run Title) is set to "test-value"
    And EAIV79028 (Run Date) is set to "test-value"
    When capability EALC79026 (Start the run) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
