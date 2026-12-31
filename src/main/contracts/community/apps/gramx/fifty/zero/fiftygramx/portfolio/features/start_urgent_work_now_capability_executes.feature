# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start urgent work now to work so I can use Portfolio.

  @EALC79027 @EAIV27050.uid @EAIV79013 @EAIV79027 @EAIV79028 @EAIV79007
  Scenario: Start urgent work now capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79013 (Open SOP Id) is set to "test-value"
    And EAIV79027 (Run Title) is set to "test-value"
    And EAIV79028 (Run Date) is set to "test-value"
    When capability EALC79027 (Start urgent work now) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
