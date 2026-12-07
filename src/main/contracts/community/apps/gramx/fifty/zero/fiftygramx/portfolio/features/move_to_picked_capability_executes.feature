# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move To Picked to work so I can use Portfolio.

  @EALC27087 @EAIV27010 @EAIV27076.picked @EAIV27054.revision @EAIV27075
  Scenario: Move To Picked capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27076.picked (EAIV27076.picked) is set to "test-value"
    And EAIV27054.revision (EAIV27054.revision) is set to "test-value"
    When capability EALC27087 (Move To Picked) is invoked
    Then EAIV27075 (Change Answer) is not empty
