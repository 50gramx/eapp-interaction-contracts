# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Vision to work so I can use Portfolio.

  @EALC27125 @EAIV27136 @EAIV73216
  Scenario: Load Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27125 (Load Vision) is invoked
    Then EAIV27136 (Vision Answer) is not empty
    Then EAIV73216 (Document Approvals Kind) is not empty
