# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Ask For Approval Of The Selected Document to work so I can use Portfolio.

  @EALC73249 @EAIV27050.uid @EAIV73217 @EAIV73221
  Scenario: Ask For Approval Of The Selected Document capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV73217 (Selected Document) is set to "test-value"
    When capability EALC73249 (Ask For Approval Of The Selected Document) is invoked
    Then EAIV73221 (Document Approval Change Answer) is not empty
