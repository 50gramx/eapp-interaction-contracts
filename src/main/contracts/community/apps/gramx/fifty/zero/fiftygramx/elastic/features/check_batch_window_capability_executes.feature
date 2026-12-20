# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Elastic
  # As a user, I want Check Batch Window to work so I can use Elastic.

  @EALC72004 @EAIV72003 @EAIV72004 @EAIV72005 @EAIV72006 @EAIV72008
  Scenario: Check Batch Window capability executes
    Given EAIV72003 (Window Waiting) is set to "test-value"
    And EAIV72004 (Window Load Cost) is set to "test-value"
    And EAIV72005 (Window Wake Seconds) is set to "test-value"
    And EAIV72006 (Window Share Limit) is set to "test-value"
    When capability EALC72004 (Check Batch Window) is invoked
    Then EAIV72008 (Window Answer) is not empty
