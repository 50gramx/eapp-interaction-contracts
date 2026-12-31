# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save the new SOP to work so I can use Portfolio.

  @EALC79009 @EAIV27050.uid @EAIV79016 @EAIV79017 @EAIV79038 @EAIV79039 @EAIV79040 @EAIV79041 @EAIV79042 @EAIV79045 @EAIV79043 @EAIV79044 @EAIV79007
  Scenario: Save the new SOP capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79016 (New SOP Name) is set to "test-value"
    And EAIV79017 (SOP Steps Text) is set to "hello from scenario test"
    And EAIV79038 (SOP Setting Starts when) is set to "test-value"
    And EAIV79039 (SOP Setting Order of steps) is set to "test-value"
    And EAIV79040 (SOP Setting Runs against) is set to "test-value"
    And EAIV79041 (SOP Setting Who decides) is set to "test-value"
    And EAIV79042 (SOP Setting Proof needed) is set to "test-value"
    And EAIV79045 (SOP Setting May wait on) is set to "test-value"
    And EAIV79043 (SOP Setting Who may see it) is set to "test-value"
    And EAIV79044 (SOP Setting After it is delivered) is set to "test-value"
    When capability EALC79009 (Save the new SOP) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
