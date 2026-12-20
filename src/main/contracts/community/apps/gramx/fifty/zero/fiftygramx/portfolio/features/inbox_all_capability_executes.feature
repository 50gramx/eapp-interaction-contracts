# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Inbox All to work so I can use Portfolio.

  @EALC27113 @EAIV27111
  Scenario: Inbox All capability executes
    Given the Portfolio eApp is open
    When capability EALC27113 (Inbox All) is invoked
    Then EAIV27111 (Inbox Section) is not empty
