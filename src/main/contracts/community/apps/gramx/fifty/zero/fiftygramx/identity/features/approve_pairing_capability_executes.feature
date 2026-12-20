# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Approve Pairing to work so I can use Sign-in.

  @EALC31012 @EAIV31066 @EAIV31055 @EAIV31056 @EAIV31067 @EAIV31027 @EAIV31052 @EAIV31021
  Scenario: Approve Pairing capability executes
    Given EAIV31066 (Pair Code) is set to "test-value"
    And EAIV31055 (Challenge Id) is set to "test-value"
    And EAIV31056 (Response Text) is set to "hello from scenario test"
    And EAIV31067 (Typed Pair Code) is set to "test-value"
    When capability EALC31012 (Approve Pairing) is invoked
    Then EAIV31027 (Step-Up Begin Answer) is not empty
    Then EAIV31052 (Step-Up Assertion) is not empty
    Then EAIV31021 (Pair Approve Answer) is not empty
