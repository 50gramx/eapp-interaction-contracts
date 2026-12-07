# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Enrol Passkey to work so I can use Sign-in.

  @EALC31005 @EAIV31058 @EAIV31055 @EAIV31056 @EAIV31011 @EAIV31053 @EAIV31013
  Scenario: Enrol Passkey capability executes
    Given EAIV31058 (Device Label) is set to "test-value"
    And EAIV31055 (Challenge Id) is set to "test-value"
    And EAIV31056 (Response Text) is set to "hello from scenario test"
    When capability EALC31005 (Enrol Passkey) is invoked
    Then EAIV31011 (Enrol Passkey Begin Answer) is not empty
    Then EAIV31053 (Enrol Credential) is not empty
    Then EAIV31013 (Enrol Passkey Finish Answer) is not empty
