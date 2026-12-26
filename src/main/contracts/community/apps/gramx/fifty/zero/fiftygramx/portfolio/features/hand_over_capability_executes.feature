# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Hand Over to work so I can use Portfolio.

  @EALC73308 @EAIV27050.uid @EAIV73273 @EAIV73275 @EAIV73278
  Scenario: Hand Over capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV73273 (Leaver) is set to "test-value"
    And EAIV73275 (Work Goes To) is set to "test-value"
    When capability EALC73308 (Hand Over) is invoked
    Then EAIV73278 (Hand Over Answer) is not empty
