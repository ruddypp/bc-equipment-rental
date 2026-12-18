page 50155 "Rental Order Subform"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Rental Order Line";
    AutoSplitKey = true;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Equipment No."; Rec."Equipment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Equipment to rent.';
                    trigger OnValidate()
                    begin
                        RefreshTotals();
                    end;
                }
                field(Description; Rec.Description) { ApplicationArea = All; ToolTip = 'Equipment description.'; }
                field("Daily Rate"; Rec."Daily Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Price per day. Copied from the equipment, can be overridden.';
                    trigger OnValidate()
                    begin
                        RefreshTotals();
                    end;
                }
                field("Rental Days"; Rec."Rental Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Days charged. Copied from the order dates.';
                    trigger OnValidate()
                    begin
                        RefreshTotals();
                    end;
                }
                field("Line Amount"; Rec."Line Amount") { ApplicationArea = All; ToolTip = 'Daily Rate x Rental Days.'; }
            }
        }
    }

    local procedure RefreshTotals()
    begin
        // Save the line so the header's Total Amount FlowField picks it up (UpdatePropagation = Both on the part).
        CurrPage.Update(true);
    end;
}
