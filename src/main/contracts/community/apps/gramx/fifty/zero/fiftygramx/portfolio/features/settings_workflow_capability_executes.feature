# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, Workflow to work so I can use Portfolio.

  @EALC76340 @EAIV73272
  Scenario: Settings, Workflow capability executes
    Given the Portfolio eApp is open
    When capability EALC76340 (Settings, Workflow) is invoked
    Then EAIV73272 (Settings section shown) is not empty
