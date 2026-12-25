# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Canvas to work so I can use Portfolio.

  @EALC27143 @EAIV73216
  Scenario: Open Canvas capability executes
    Given the Portfolio eApp is open
    When capability EALC27143 (Open Canvas) is invoked
    Then EAIV73216 (Document Approvals Kind) is not empty
