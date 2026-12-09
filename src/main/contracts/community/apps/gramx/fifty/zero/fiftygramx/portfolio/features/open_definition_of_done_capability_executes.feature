# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Definition of Done to work so I can use Portfolio.

  @EALC27429 @EAIV27050.uid @EAIV27388
  Scenario: Open Definition of Done capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27429 (Open Definition of Done) is invoked
    Then EAIV27388 (Product List) is not empty
