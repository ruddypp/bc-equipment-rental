page 50154 "Rental Order"
{
    Caption = 'Rental Order';
    PageType = Document;
    SourceTable = "Rental Order Header";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = IsOpen;
                field("No."; Rec."No.") { ApplicationArea = All; ToolTip = 'Rental order number. Assigned automatically.'; }
                field("Customer No."; Rec."Customer No.") { ApplicationArea = All; ToolTip = 'Customer renting the equipment.'; }
                field("Customer Name"; Rec."Customer Name") { ApplicationArea = All; ToolTip = 'Customer name.'; }
                field("Order Date"; Rec."Order Date") { ApplicationArea = All; ToolTip = 'Date the order was created.'; }
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; ToolTip = 'First rental day.'; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; ToolTip = 'Last rental day.'; }
                field("Rental Days"; Rec."Rental Days") { ApplicationArea = All; ToolTip = 'Calculated from start and end date, both days included.'; }
            }
            part(Lines; "Rental Order Subform")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
                Editable = IsOpen;
            }
            group(Totals)
            {
                Caption = 'Status & Totals';
                Editable = false;
                field(Status; Rec.Status) { ApplicationArea = All; ToolTip = 'Open, Released, Returned or Invoiced.'; StyleExpr = StatusStyle; }
                field("Total Amount"; Rec."Total Amount") { ApplicationArea = All; ToolTip = 'Sum of all line amounts.'; }
                field("Sales Invoice No."; Rec."Sales Invoice No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Sales invoice created from this order.';
                    trigger OnDrillDown()
                    begin
                        OpenSalesInvoice();
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Release';
                Image = ReleaseDoc;
                Enabled = Rec.Status = Rec.Status::Open;
                ToolTip = 'Check the order and mark its equipment as rented.';
                trigger OnAction()
                begin
                    RentalMgt.Release(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                Image = ReOpen;
                Enabled = Rec.Status = Rec.Status::Released;
                ToolTip = 'Undo the release so the order can be edited.';
                trigger OnAction()
                begin
                    RentalMgt.Reopen(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(ReturnEquipment)
            {
                ApplicationArea = All;
                Caption = 'Return Equipment';
                Image = Return;
                Enabled = Rec.Status = Rec.Status::Released;
                ToolTip = 'Register that the customer returned the equipment.';
                trigger OnAction()
                begin
                    RentalMgt.ReturnEquipment(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CreateInvoice)
            {
                ApplicationArea = All;
                Caption = 'Create Sales Invoice';
                Image = NewSalesInvoice;
                Enabled = Rec.Status = Rec.Status::Returned;
                ToolTip = 'Create a sales invoice for the rental, ready to post.';
                trigger OnAction()
                begin
                    RentalMgt.CreateSalesInvoice(Rec);
                    CurrPage.Update(false);
                    OpenSalesInvoice();
                end;
            }
        }
        area(Navigation)
        {
            action(SalesInvoice)
            {
                ApplicationArea = All;
                Caption = 'Sales Invoice';
                Image = Invoice;
                Enabled = Rec."Sales Invoice No." <> '';
                ToolTip = 'Open the sales invoice created from this order.';
                trigger OnAction()
                begin
                    OpenSalesInvoice();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(Release_Promoted; Release) { }
                actionref(Reopen_Promoted; Reopen) { }
                actionref(Return_Promoted; ReturnEquipment) { }
                actionref(Invoice_Promoted; CreateInvoice) { }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IsOpen := Rec.Status = Rec.Status::Open;
        case Rec.Status of
            Rec.Status::Open:
                StatusStyle := 'Standard';
            Rec.Status::Released:
                StatusStyle := 'Attention';
            Rec.Status::Returned:
                StatusStyle := 'Ambiguous';
            Rec.Status::Invoiced:
                StatusStyle := 'Favorable';
        end;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IsOpen := true;
    end;

    local procedure OpenSalesInvoice()
    var
        SalesHeader: Record "Sales Header";
        PostedInvoice: Record "Sales Invoice Header";
    begin
        if Rec."Sales Invoice No." = '' then
            exit;
        if SalesHeader.Get(SalesHeader."Document Type"::Invoice, Rec."Sales Invoice No.") then begin
            Page.Run(Page::"Sales Invoice", SalesHeader);
            exit;
        end;
        PostedInvoice.SetRange("Pre-Assigned No.", Rec."Sales Invoice No.");
        if PostedInvoice.FindFirst() then
            Page.Run(Page::"Posted Sales Invoice", PostedInvoice);
    end;

    var
        RentalMgt: Codeunit "Rental Order Mgt.";
        IsOpen: Boolean;
        StatusStyle: Text;
}
