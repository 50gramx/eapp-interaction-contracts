# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Sign In With Passkey to work so I can use Sign-in.

  @EALC31004 @EAIV31055 @EAIV31056 @EAIV31015 @EAIV31051 @EAIV31017 @EAIV31003
  Scenario: Sign In With Passkey capability executes
    Given EAIV31055 (Challenge Id) is set to "test-value"
    And EAIV31056 (Response Text) is set to "hello from scenario test"
    When capability EALC31004 (Sign In With Passkey) is invoked
    Then EAIV31015 (Sign In Passkey Begin Answer) is not empty
    Then EAIV31051 (Passkey Assertion) is not empty
    Then EAIV31017 (Sign In Passkey Finish Answer) is not empty
    Then EAIV31003 (Sign-in Answer) is not empty
