# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Ask Evo To Draft to work so I can use Portfolio.

  @EALC31208 @EAIV27678 @EAIV31212 @EAIV27681
  Scenario: Ask Evo To Draft capability executes
    Given EAIV27678 (Room Conversation) is set to "test-value"
    And EAIV31212 (Draft Request Text) is set to "hello from scenario test"
    When capability EALC31208 (Ask Evo To Draft) is invoked
    Then EAIV27681 (Chat Reply) is not empty
