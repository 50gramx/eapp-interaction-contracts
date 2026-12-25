# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Send The Selected Document Back to work so I can use Portfolio.

  @EALC73251 @EAIV27050.uid @EAIV27516 @EAIV27518 @EAIV73221
  Scenario: Send The Selected Document Back capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27516 (Selected item id) is set to "test-value"
    And EAIV27518 (Decision reason) is set to "test-value"
    When capability EALC73251 (Send The Selected Document Back) is invoked
    Then EAIV73221 (Document Approval Change Answer) is not empty
