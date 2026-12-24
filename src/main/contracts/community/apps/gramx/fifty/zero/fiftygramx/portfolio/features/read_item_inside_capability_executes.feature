# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Read Item Inside to work so I can use Portfolio.

  @EALC73240 @EAIV27010 @EAIV27013
  Scenario: Read Item Inside capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC73240 (Read Item Inside) is invoked
    Then EAIV27013 (Children) is not empty
