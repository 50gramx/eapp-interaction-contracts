# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Send To Evo to work so I can use Portfolio.

  @EALC73274 @EAIV73247 @EAIV73248 @EAIV73256 @EAIV73245 @EAIV73254 @EAIV73255
  Scenario: Send To Evo capability executes
    Given EAIV73247 (Evo Ask Words) is set to "test-value"
    And EAIV73248 (Evo Chat Id) is set to "test-value"
    And EAIV73256 (Evo Ask Prompt) is set to "test-value"
    When capability EALC73274 (Send To Evo) is invoked
    Then EAIV73245 (Evo Conversation) has at least 1 item
    Then EAIV73254 (Evo Ask State) is not empty
    Then EAIV73255 (Evo Ask Busy) is not empty
