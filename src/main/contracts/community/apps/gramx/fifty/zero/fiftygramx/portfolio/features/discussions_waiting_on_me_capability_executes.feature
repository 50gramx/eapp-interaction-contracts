# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Discussions: waiting on me to work so I can use Portfolio.

  @EALC27577 @EAIV31008
  Scenario: Discussions: waiting on me capability executes
    Given the Portfolio eApp is open
    When capability EALC27577 (Discussions: waiting on me) is invoked
    Then EAIV31008 (Discussions Filter) is not empty
