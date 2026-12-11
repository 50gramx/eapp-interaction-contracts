# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Read Terms And Install Status to work so I can use Portfolio.

  @EALC28900 @EAIV28900 @EAIV28914 @EAIV28904 @EAIV28907 @EAIV28902 @EAIV28913
  Scenario: Read Terms And Install Status capability executes
    Given EAIV28900 (Terms Company Id) is set to "test-value"
    When capability EALC28900 (Read Terms And Install Status) is invoked
    Then EAIV28914 (Terms Probe Status) is not empty
    Then EAIV28904 (Terms Portfolio Installed) is not empty
    Then EAIV28907 (Terms Choose Disabled) is not empty
    Then EAIV28902 (Terms Open Gramx Answer) is not empty
    Then EAIV28913 (Terms Space List Answer) is not empty
