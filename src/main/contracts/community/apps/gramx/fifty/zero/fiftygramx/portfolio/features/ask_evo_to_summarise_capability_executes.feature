# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Ask Evo To Summarise to work so I can use Portfolio.

  @EALC28622 @EAIV27010 @EAIV27050.uid @EAIV27678 @EAIV28627 @EAIV28626
  Scenario: Ask Evo To Summarise capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27678 (Room Conversation) is set to "test-value"
    And EAIV28627 (Ceremony Evo Prompt Text) is set to "hello from scenario test"
    When capability EALC28622 (Ask Evo To Summarise) is invoked
    Then EAIV28626 (Ceremony Evo Start Answer) is not empty
