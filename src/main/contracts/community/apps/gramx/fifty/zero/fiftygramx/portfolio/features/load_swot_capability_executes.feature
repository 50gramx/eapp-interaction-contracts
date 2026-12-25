# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load SWOT to work so I can use Portfolio.

  @EALC27169 @EAIV27164 @EAIV73216
  Scenario: Load SWOT capability executes
    Given the Portfolio eApp is open
    When capability EALC27169 (Load SWOT) is invoked
    Then EAIV27164 (SWOT Answer) is not empty
    Then EAIV73216 (Document Approvals Kind) is not empty
