# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Ceremony Note to work so I can use Portfolio.

  @EALC28621 @EAIV27050.uid @EAIV27010 @EAIV28623 @EAIV73205
  Scenario: Save Ceremony Note capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27010 (Current Item) is set to "test-value"
    And EAIV28623 (Ceremony Note Text) is set to "hello from scenario test"
    When capability EALC28621 (Save Ceremony Note) is invoked
    Then EAIV73205 (Ceremony Write Answer) is not empty
