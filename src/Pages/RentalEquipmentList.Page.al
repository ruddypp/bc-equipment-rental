page 50151 "Rental Equipment List"
{
    Caption = 'Rental Equipment';
    PageType = List;
    SourceTable = "Rental Equipment";
    CardPageId = "Rental Equipment Card";
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.") { ApplicationArea = All; ToolTip = 'Equipment number.'; }
                field(Description; Rec.Description) { ApplicationArea = All; ToolTip = 'Equipment description.'; }
                field(Category; Rec.Category) { ApplicationArea = All; ToolTip = 'Equipment category.'; }
                field("Daily Rate"; Rec."Daily Rate") { ApplicationArea = All; ToolTip = 'Price per rental day.'; }
                field(Status; Rec.Status) { ApplicationArea = All; ToolTip = 'Whether the equipment is available, rented or in maintenance.'; }
                field("Current Order No."; Rec."Current Order No.") { ApplicationArea = All; ToolTip = 'Rental order that currently holds this equipment.'; }
                field(Blocked; Rec.Blocked) { ApplicationArea = All; ToolTip = 'Blocked equipment cannot be added to rental orders.'; }
            }
        }
    }
}
