# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Revoke Device to work so I can use Sign-in.

  @EALC31010 @EAIV31060 @EAIV31055 @EAIV31056 @EAIV31060 @EAIV31027 @EAIV31052 @EAIV31029
  Scenario: Revoke Device capability executes
    Given EAIV31060 (Kind Text) is set to "hello from scenario test"
    And EAIV31055 (Challenge Id) is set to "test-value"
    And EAIV31056 (Response Text) is set to "hello from scenario test"
    When capability EALC31010 (Revoke Device) is invoked
    Then EAIV31060 (Kind Text) is not empty
    Then EAIV31027 (Step-Up Begin Answer) is not empty
    Then EAIV31052 (Step-Up Assertion) is not empty
    Then EAIV31029 (Revoke Answer) is not empty
