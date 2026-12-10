# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Run Steps to work so I can use Portfolio.

  @EALC28820 @EAIV27610.eamvt28500.run_id @EAIV27050.uid @EAIV28853
  Scenario: Load Run Steps capability executes
    Given EAIV27610.eamvt28500.run_id (EAIV27610.eamvt28500.run_id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28820 (Load Run Steps) is invoked
    Then EAIV28853 (Run Steps Answer) is not empty
