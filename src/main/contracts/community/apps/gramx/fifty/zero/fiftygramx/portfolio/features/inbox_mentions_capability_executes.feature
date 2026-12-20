# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Inbox Mentions to work so I can use Portfolio.

  @EALC27114 @EAIV27111
  Scenario: Inbox Mentions capability executes
    Given the Portfolio eApp is open
    When capability EALC27114 (Inbox Mentions) is invoked
    Then EAIV27111 (Inbox Section) is not empty
