page 50156 "Rental Activities"
{
    Caption = 'Rental Activities';
    PageType = CardPart;
    SourceTable = "Rental Cue";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            cuegroup(Orders)
            {
                Caption = 'Rental Orders';
                field("Open Orders"; Rec."Open Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Rental orders still being prepared.';
                    DrillDownPageId = "Rental Order List";
                }
                field("Out on Rent"; Rec."Out on Rent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Released orders: equipment is with the customer.';
                    DrillDownPageId = "Rental Order List";
                }
                field("Overdue Returns"; Rec."Overdue Returns")
                {
                    ApplicationArea = All;
                    ToolTip = 'Released orders whose end date is before the work date.';
                    DrillDownPageId = "Rental Order List";
                    StyleExpr = OverdueStyle;
                }
                field("Ready to Invoice"; Rec."Ready to Invoice")
                {
                    ApplicationArea = All;
                    ToolTip = 'Returned orders that still need a sales invoice.';
                    DrillDownPageId = "Rental Order List";
                }
                field("Invoiced Orders"; Rec."Invoiced Orders")
                {
                    ApplicationArea = All;
                    ToolTip = 'Orders with a sales invoice created.';
                    DrillDownPageId = "Rental Order List";
                }

                actions
                {
                    action(NewRentalOrder)
                    {
                        ApplicationArea = All;
                        Caption = 'New Rental Order';
                        RunObject = page "Rental Order";
                        RunPageMode = Create;
                        ToolTip = 'Create a new rental order.';
                    }
                }
            }
            cuegroup(Equipment)
            {
                Caption = 'Equipment';
                field("Equipment Available"; Rec."Equipment Available")
                {
                    ApplicationArea = All;
                    ToolTip = 'Equipment ready to be rented.';
                    DrillDownPageId = "Rental Equipment List";
                    StyleExpr = 'Favorable';
                }
                field("Equipment Rented"; Rec."Equipment Rented")
                {
                    ApplicationArea = All;
                    ToolTip = 'Equipment currently with customers.';
                    DrillDownPageId = "Rental Equipment List";
                }
                field("Equipment in Maintenance"; Rec."Equipment in Maintenance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Equipment out of rotation.';
                    DrillDownPageId = "Rental Equipment List";
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
        Rec.SetFilter("Overdue Date Filter", '..%1', CalcDate('<-1D>', WorkDate()));
    end;

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Overdue Returns");
        if Rec."Overdue Returns" > 0 then
            OverdueStyle := 'Unfavorable'
        else
            OverdueStyle := 'Favorable';
    end;

    var
        OverdueStyle: Text;
}
