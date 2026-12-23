# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move Epic On Kanban to work so I can use Portfolio.

  @EALC28933 @EAIV29133.key @EAIV29133.to @EAIV29133.base_revision
  Scenario: Move Epic On Kanban capability executes
    Given EAIV29133.key (EAIV29133.key) is set to "test-value"
    And EAIV29133.to (EAIV29133.to) is set to "test-value"
    And EAIV29133.base_revision (EAIV29133.base_revision) is set to "test-value"
    When capability EALC28933 (Move Epic On Kanban) is invoked
    Then the capability completes without error
