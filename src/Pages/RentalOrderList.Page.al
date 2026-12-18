page 50153 "Rental Order List"
{
    Caption = 'Rental Orders';
    PageType = List;
    SourceTable = "Rental Order Header";
    CardPageId = "Rental Order";
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.") { ApplicationArea = All; ToolTip = 'Rental order number.'; }
                field("Customer No."; Rec."Customer No.") { ApplicationArea = All; ToolTip = 'Customer renting the equipment.'; }
                field("Customer Name"; Rec."Customer Name") { ApplicationArea = All; ToolTip = 'Customer name.'; }
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; ToolTip = 'First rental day.'; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; ToolTip = 'Last rental day.'; }
                field("Rental Days"; Rec."Rental Days") { ApplicationArea = All; ToolTip = 'Number of rental days.'; }
                field(Status; Rec.Status) { ApplicationArea = All; ToolTip = 'Open, Released, Returned or Invoiced.'; }
                field("Total Amount"; Rec."Total Amount") { ApplicationArea = All; ToolTip = 'Sum of all line amounts.'; }
                field("Sales Invoice No."; Rec."Sales Invoice No.") { ApplicationArea = All; ToolTip = 'Sales invoice created from this order.'; }
            }
        }
    }
}
