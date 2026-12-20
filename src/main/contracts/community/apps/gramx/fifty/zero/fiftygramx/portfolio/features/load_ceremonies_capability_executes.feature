# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Ceremonies to work so I can use Portfolio.

  @EALC27634 @EAIV27050.uid @EAIV27614
  Scenario: Load Ceremonies capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27634 (Load Ceremonies) is invoked
    Then EAIV27614 (Ceremonies List Answer) is not empty
