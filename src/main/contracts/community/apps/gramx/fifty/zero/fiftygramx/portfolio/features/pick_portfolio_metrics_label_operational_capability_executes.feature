# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Portfolio metrics label Operational to work so I can use Portfolio.

  @EALC27510 @EAIV27471
  Scenario: Pick Portfolio metrics label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27510 (Pick Portfolio metrics label Operational) is invoked
    Then EAIV27471 (Portfolio metrics Label) is not empty
