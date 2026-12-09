# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Journey map section to work so I can use Portfolio.

  @EALC27335 @EAIV27288 @EAIV27289 @EAIV27290 @EAIV27292 @EAIV27291 @EAIV27050.uid @EAIV27293 @EAIV27287
  Scenario: Save Journey map section capability executes
    Given EAIV27288 (Journey map Id) is set to "test-value"
    And EAIV27289 (Journey map Section Key) is set to "test-value"
    And EAIV27290 (Journey map Words) is set to "test-value"
    And EAIV27292 (Journey map Label) is set to "test-value"
    And EAIV27291 (Journey map Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27293 (Journey map Revision) is set to "test-value"
    When capability EALC27335 (Save Journey map section) is invoked
    Then EAIV27287 (Journey map Saved) is not empty
