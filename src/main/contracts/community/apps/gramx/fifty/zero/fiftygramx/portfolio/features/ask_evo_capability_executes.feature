# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Ask Evo to work so I can use Portfolio.

  @EALC27675 @EAIV27678 @EAIV27668 @EAIV27681
  Scenario: Ask Evo capability executes
    Given EAIV27678 (Room Conversation) is set to "test-value"
    And EAIV27668 (Evo Goal) is set to "test-value"
    When capability EALC27675 (Ask Evo) is invoked
    Then EAIV27681 (Chat Reply) is not empty
