# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Link Google to work so I can use Sign-in.

  @EALC31011 @EAIV31061 @EAIV31055 @EAIV31056 @EAIV31061 @EAIV31031 @EAIV31063 @EAIV31033
  Scenario: Link Google capability executes
    Given EAIV31061 (Provider Text) is set to "hello from scenario test"
    And EAIV31055 (Challenge Id) is set to "test-value"
    And EAIV31056 (Response Text) is set to "hello from scenario test"
    When capability EALC31011 (Link Google) is invoked
    Then EAIV31061 (Provider Text) is not empty
    Then EAIV31031 (Link Begin Answer) is not empty
    Then EAIV31063 (Link Credential) is not empty
    Then EAIV31033 (Link Finish Answer) is not empty
