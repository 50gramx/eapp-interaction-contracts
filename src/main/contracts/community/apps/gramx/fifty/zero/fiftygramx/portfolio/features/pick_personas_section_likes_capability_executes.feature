# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas section Likes to work so I can use Portfolio.

  @EALC27287 @EAIV27259
  Scenario: Pick Personas section Likes capability executes
    Given the Portfolio eApp is open
    When capability EALC27287 (Pick Personas section Likes) is invoked
    Then EAIV27259 (Personas Section Key) is not empty
