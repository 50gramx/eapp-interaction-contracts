# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Remove a stage to work so I can use Portfolio.

  @EALC76349 @EAIV27050.uid @EAIV76351.eamvt76314 @EAIV76353 @EAIV76370
  Scenario: Remove a stage capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV76351.eamvt76314 (EAIV76351.eamvt76314) is set to "test-value"
    And EAIV76353 (Edit Stage Id) is set to "test-value"
    When capability EALC76349 (Remove a stage) is invoked
    Then EAIV76370 (Stages Save Answer) is not empty
