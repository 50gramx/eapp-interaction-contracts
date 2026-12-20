# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want GitHub Link to work so I can use Portfolio.

  @EALC28805 @EAIV28807 @EAIV27050.uid @EAIV28808
  Scenario: GitHub Link capability executes
    Given EAIV28807 (Repo Text) is set to "hello from scenario test"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28805 (GitHub Link) is invoked
    Then EAIV28808 (GitHub Answer) is not empty
