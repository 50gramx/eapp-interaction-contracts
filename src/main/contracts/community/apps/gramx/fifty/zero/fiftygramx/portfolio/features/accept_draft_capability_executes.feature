# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept Draft to work so I can use Portfolio.

  @EALC27673 @EAIV27010 @EAIV27050.uid @EAIV27667 @EAIV27664
  Scenario: Accept Draft capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27667 (Capture Sprint) is set to "test-value"
    When capability EALC27673 (Accept Draft) is invoked
    Then EAIV27664 (Draft Answer) is not empty
