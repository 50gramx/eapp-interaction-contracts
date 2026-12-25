# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Summary to work so I can use Portfolio.

  @EALC27638 @EAIV27010 @EAIV27050.uid @EAIV27620 @EAIV27621 @EAIV27622 @EAIV27623 @EAIV73205
  Scenario: Save Summary capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27620 (Ceremony Notes) is set to "test-value"
    And EAIV27621 (Ceremony Decisions) is set to "test-value"
    And EAIV27622 (Ceremony Risks) is set to "test-value"
    And EAIV27623 (Ceremony Actions) is set to "test-value"
    When capability EALC27638 (Save Summary) is invoked
    Then EAIV73205 (Ceremony Write Answer) is not empty
