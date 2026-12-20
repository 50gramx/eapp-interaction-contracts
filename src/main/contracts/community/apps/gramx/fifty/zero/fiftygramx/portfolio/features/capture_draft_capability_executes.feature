# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Capture Draft to work so I can use Portfolio.

  @EALC27671 @EAIV27050.uid @EAIV27666 @EAIV27664
  Scenario: Capture Draft capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27666 (Capture Text) is set to "hello from scenario test"
    When capability EALC27671 (Capture Draft) is invoked
    Then EAIV27664 (Draft Answer) is not empty
