# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Portfolio metrics label Human tested to work so I can use Portfolio.

  @EALC27507 @EAIV27471
  Scenario: Pick Portfolio metrics label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27507 (Pick Portfolio metrics label Human tested) is invoked
    Then EAIV27471 (Portfolio metrics Label) is not empty
