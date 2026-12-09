# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Suppliers and contracts section Spend, this quarter (measured from Pay receipts) to work so I can use Portfolio.

  @EALC27396 @EAIV27354
  Scenario: Pick Suppliers and contracts section Spend, this quarter (measured from Pay receipts) capability executes
    Given the Portfolio eApp is open
    When capability EALC27396 (Pick Suppliers and contracts section Spend, this quarter (measured from Pay receipts)) is invoked
    Then EAIV27354 (Suppliers and contracts Section Key) is not empty
