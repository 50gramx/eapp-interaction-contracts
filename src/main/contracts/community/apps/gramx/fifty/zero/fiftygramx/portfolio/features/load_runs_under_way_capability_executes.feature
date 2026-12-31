# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load runs under way to work so I can use Portfolio.

  @EALC79002 @EAIV27050.uid @EAIV79004
  Scenario: Load runs under way capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC79002 (Load runs under way) is invoked
    Then EAIV79004 (Run List Answer) is not empty
