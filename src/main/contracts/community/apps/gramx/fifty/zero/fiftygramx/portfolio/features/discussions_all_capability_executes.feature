# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Discussions: all to work so I can use Portfolio.

  @EALC27576 @EAIV31008
  Scenario: Discussions: all capability executes
    Given the Portfolio eApp is open
    When capability EALC27576 (Discussions: all) is invoked
    Then EAIV31008 (Discussions Filter) is not empty
