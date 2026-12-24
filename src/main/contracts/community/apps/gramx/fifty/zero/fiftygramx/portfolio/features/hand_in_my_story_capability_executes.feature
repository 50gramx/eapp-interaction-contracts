# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Hand In My Story to work so I can use Portfolio.

  @EALC73237 @EAIV73204
  Scenario: Hand In My Story capability executes
    Given the Portfolio eApp is open
    When capability EALC73237 (Hand In My Story) is invoked
    Then EAIV73204 (Where The Open Story Goes) is not empty
