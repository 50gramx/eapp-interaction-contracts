# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Tick checklist item to work so I can use Portfolio.

  @EALC27109 @EAIV27094 @EAIV27107 @EAIV27050.uid @EAIV27107 @EAIV27095
  Scenario: Tick checklist item capability executes
    Given EAIV27094 (Release Id) is set to "test-value"
    And EAIV27107 (Release Check Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27109 (Tick checklist item) is invoked
    Then EAIV27107 (Release Check Item) is not empty
    Then EAIV27095 (Release Answer) is not empty
