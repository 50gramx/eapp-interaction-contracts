# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Decline the selected gramx approval card to work so I can use Portfolio.

  @EALC73012 @EAIV27696 @EAIV72022 @EAIV72021
  Scenario: Decline the selected gramx approval card capability executes
    Given EAIV27696 (New Company Id) is set to "test-value"
    And EAIV72022 (Selected gramx card id) is set to "test-value"
    When capability EALC73012 (Decline the selected gramx approval card) is invoked
    Then EAIV72021 (Gramx Card Decision Answer) is not empty
