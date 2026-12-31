# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Take the next part of the export to work so I can use Portfolio.

  @EALC76361 @EAIV27050.uid @EAIV76390 @EAIV76386 @EAIV76382
  Scenario: Take the next part of the export capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV76390 (Export Format In Use) is set to "test-value"
    And EAIV76386 (Export Cursor) is set to "test-value"
    When capability EALC76361 (Take the next part of the export) is invoked
    Then EAIV76382 (Export Answer) is not empty
