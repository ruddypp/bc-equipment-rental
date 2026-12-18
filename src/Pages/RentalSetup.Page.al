page 50150 "Rental Setup"
{
    Caption = 'Rental Setup';
    PageType = Card;
    SourceTable = "Rental Setup";
    UsageCategory = Administration;
    ApplicationArea = All;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Rental Order Nos."; Rec."Rental Order Nos.") { ApplicationArea = All; ToolTip = 'Number series used for new rental orders.'; }
            }
            group(Posting)
            {
                Caption = 'Posting';
                field("Rental Revenue Account"; Rec."Rental Revenue Account") { ApplicationArea = All; ToolTip = 'G/L account used on sales invoice lines created from rental orders.'; }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        Rec.GetOrCreate();
    end;
}
