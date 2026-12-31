# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load an SOP to work so I can use Portfolio.

  @EALC79007 @EAIV27050.uid @EAIV79013 @EAIV79005
  Scenario: Load an SOP capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79013 (Open SOP Id) is set to "test-value"
    When capability EALC79007 (Load an SOP) is invoked
    Then EAIV79005 (SOP Answer) is not empty
