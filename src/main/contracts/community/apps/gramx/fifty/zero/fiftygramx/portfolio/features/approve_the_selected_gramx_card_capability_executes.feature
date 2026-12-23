# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Approve the selected gramx card to work so I can use Portfolio.

  @EALC73011 @EAIV27696 @EAIV72022 @EAIV72021
  Scenario: Approve the selected gramx card capability executes
    Given EAIV27696 (New Company Id) is set to "test-value"
    And EAIV72022 (Selected gramx card id) is set to "test-value"
    When capability EALC73011 (Approve the selected gramx card) is invoked
    Then EAIV72021 (Gramx Card Decision Answer) is not empty
