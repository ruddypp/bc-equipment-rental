page 50152 "Rental Equipment Card"
{
    Caption = 'Rental Equipment Card';
    PageType = Card;
    SourceTable = "Rental Equipment";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.") { ApplicationArea = All; ToolTip = 'Equipment number.'; }
                field(Description; Rec.Description) { ApplicationArea = All; ToolTip = 'Equipment description.'; }
                field(Category; Rec.Category) { ApplicationArea = All; ToolTip = 'Equipment category.'; }
                field("Serial No."; Rec."Serial No.") { ApplicationArea = All; ToolTip = 'Manufacturer serial number.'; }
                field(Blocked; Rec.Blocked) { ApplicationArea = All; ToolTip = 'Blocked equipment cannot be added to rental orders.'; }
            }
            group(Rental)
            {
                Caption = 'Rental';
                field("Daily Rate"; Rec."Daily Rate") { ApplicationArea = All; ToolTip = 'Price per rental day.'; }
                field(Status; Rec.Status) { ApplicationArea = All; ToolTip = 'Set to Maintenance to take the equipment out of rotation.'; }
                field("Current Order No."; Rec."Current Order No.") { ApplicationArea = All; ToolTip = 'Rental order that currently holds this equipment.'; }
            }
        }
    }
}
