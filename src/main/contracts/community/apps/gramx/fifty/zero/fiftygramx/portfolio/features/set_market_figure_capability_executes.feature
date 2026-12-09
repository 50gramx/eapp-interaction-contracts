# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Set Market Figure to work so I can use Portfolio.

  @EALC27651 @EAIV27050.uid @EAIV27638 @EAIV27639 @EAIV27640 @EAIV27641 @EAIV27642 @EAIV27628
  Scenario: Set Market Figure capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27638 (Market Section) is set to "test-value"
    And EAIV27639 (Market Value) is set to "test-value"
    And EAIV27640 (Market Method) is set to "test-value"
    And EAIV27641 (Market Sources) is set to "test-value"
    And EAIV27642 (Market State) is set to "test-value"
    When capability EALC27651 (Set Market Figure) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
