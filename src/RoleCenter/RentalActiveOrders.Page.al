page 50157 "Rental Active Orders"
{
    Caption = 'Out on Rent';
    PageType = ListPart;
    SourceTable = "Rental Order Header";
    SourceTableView = sorting("Customer No.", "Start Date") where(Status = const(Released));
    Editable = false;
    CardPageId = "Rental Order";

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Rental order number.';
                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"Rental Order", Rec);
                    end;
                }
                field("Customer Name"; Rec."Customer Name") { ApplicationArea = All; ToolTip = 'Customer renting the equipment.'; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; ToolTip = 'Day the equipment should be returned.'; StyleExpr = DueStyle; }
                field("No. of Lines"; Rec."No. of Lines") { ApplicationArea = All; ToolTip = 'Number of equipment lines.'; }
                field("Total Amount"; Rec."Total Amount") { ApplicationArea = All; ToolTip = 'Rental value.'; }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."End Date" < WorkDate() then
            DueStyle := 'Unfavorable'
        else
            if Rec."End Date" = WorkDate() then
                DueStyle := 'Attention'
            else
                DueStyle := 'Standard';
    end;

    var
        DueStyle: Text;
}
