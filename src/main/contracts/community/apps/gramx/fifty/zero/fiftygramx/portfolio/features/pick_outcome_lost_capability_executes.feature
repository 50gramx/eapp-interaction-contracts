# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick outcome lost to work so I can use Portfolio.

  @EALC27202 @EAIV27184
  Scenario: Pick outcome lost capability executes
    Given the Portfolio eApp is open
    When capability EALC27202 (Pick outcome lost) is invoked
    Then EAIV27184 (Competitor Outcome) is not empty
