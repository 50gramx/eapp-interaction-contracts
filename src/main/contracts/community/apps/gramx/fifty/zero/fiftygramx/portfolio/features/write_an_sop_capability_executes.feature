# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Write an SOP to work so I can use Portfolio.

  @EALC79008 @EAIV79038 @EAIV79039 @EAIV79040 @EAIV79041 @EAIV79042 @EAIV79043 @EAIV79044 @EAIV79045
  Scenario: Write an SOP capability executes
    Given the Portfolio eApp is open
    When capability EALC79008 (Write an SOP) is invoked
    Then EAIV79038 (SOP Setting Starts when) is not empty
    Then EAIV79039 (SOP Setting Order of steps) is not empty
    Then EAIV79040 (SOP Setting Runs against) is not empty
    Then EAIV79041 (SOP Setting Who decides) is not empty
    Then EAIV79042 (SOP Setting Proof needed) is not empty
    Then EAIV79043 (SOP Setting Who may see it) is not empty
    Then EAIV79044 (SOP Setting After it is delivered) is not empty
    Then EAIV79045 (SOP Setting May wait on) is not empty
