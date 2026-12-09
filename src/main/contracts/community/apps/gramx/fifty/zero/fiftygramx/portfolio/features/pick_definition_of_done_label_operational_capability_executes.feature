# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Definition of Done label Operational to work so I can use Portfolio.

  @EALC27443 @EAIV27397
  Scenario: Pick Definition of Done label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27443 (Pick Definition of Done label Operational) is invoked
    Then EAIV27397 (Definition of Done Label) is not empty
