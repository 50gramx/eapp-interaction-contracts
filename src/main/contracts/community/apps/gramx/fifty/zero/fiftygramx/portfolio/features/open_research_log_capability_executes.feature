# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Research log to work so I can use Portfolio.

  @EALC27356 @EAIV27050.uid @EAIV27307
  Scenario: Open Research log capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27356 (Open Research log) is invoked
    Then EAIV27307 (Study List) is not empty
