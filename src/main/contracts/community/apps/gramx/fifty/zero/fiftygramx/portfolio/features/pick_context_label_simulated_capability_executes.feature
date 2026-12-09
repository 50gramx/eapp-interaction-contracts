# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context label Simulated to work so I can use Portfolio.

  @EALC27242 @EAIV27211
  Scenario: Pick context label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27242 (Pick context label Simulated) is invoked
    Then EAIV27211 (Solution Context Label) is not empty
