# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Board to work so I can use Portfolio.

  @EALC27085 @EAIV27010 @EAIV27064 @EAIV27065 @EAIV28942
  Scenario: Open Board capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27085 (Open Board) is invoked
    Then EAIV27064 (Board) is not empty
    Then EAIV27065 (Capacity) is not empty
    Then EAIV28942 (Sprint Status) is not empty
