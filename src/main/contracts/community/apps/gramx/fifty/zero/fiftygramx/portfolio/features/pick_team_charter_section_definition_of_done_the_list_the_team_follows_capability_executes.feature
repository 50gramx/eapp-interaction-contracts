# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team charter section Definition of Done (the list the team follows) to work so I can use Portfolio.

  @EALC27453 @EAIV27409
  Scenario: Pick Team charter section Definition of Done (the list the team follows) capability executes
    Given the Portfolio eApp is open
    When capability EALC27453 (Pick Team charter section Definition of Done (the list the team follows)) is invoked
    Then EAIV27409 (Team charter Section Key) is not empty
