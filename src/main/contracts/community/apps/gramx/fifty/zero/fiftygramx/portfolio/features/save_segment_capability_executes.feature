# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Segment to work so I can use Portfolio.

  @EALC27653 @EAIV27050.uid @EAIV27644 @EAIV27645 @EAIV27646 @EAIV27647 @EAIV27648 @EAIV27628
  Scenario: Save Segment capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27644 (Segment Name) is set to "test-value"
    And EAIV27645 (Segment Size) is set to "test-value"
    And EAIV27646 (Segment Need) is set to "test-value"
    And EAIV27647 (Segment Fit) is set to "test-value"
    And EAIV27648 (Segment Label) is set to "test-value"
    When capability EALC27653 (Save Segment) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
