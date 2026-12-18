table 50152 "Rental Order Header"
{
    Caption = 'Rental Order';
    DataClassification = CustomerContent;
    LookupPageId = "Rental Order List";
    DrillDownPageId = "Rental Order List";
    DataCaptionFields = "No.", "Customer Name";

    fields
    {
        field(1; "No."; Code[20]) { Caption = 'No.'; }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                TestStatusOpen();
                if "Customer No." = '' then begin
                    "Customer Name" := '';
                    exit;
                end;
                Customer.Get("Customer No.");
                Customer.TestField(Blocked, Customer.Blocked::" ");
                "Customer Name" := Customer.Name;
            end;
        }
        field(3; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            Editable = false;
        }
        field(4; "Order Date"; Date) { Caption = 'Order Date'; }
        field(5; "Start Date"; Date)
        {
            Caption = 'Start Date';
            trigger OnValidate()
            begin
                TestStatusOpen();
                ValidateDates();
            end;
        }
        field(6; "End Date"; Date)
        {
            Caption = 'End Date';
            trigger OnValidate()
            begin
                TestStatusOpen();
                ValidateDates();
            end;
        }
        field(7; "Rental Days"; Integer)
        {
            Caption = 'Rental Days';
            Editable = false;
        }
        field(10; Status; Enum "Rental Order Status")
        {
            Caption = 'Status';
            Editable = false;
        }
        field(11; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(20; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
            FieldClass = FlowField;
            CalcFormula = sum("Rental Order Line"."Line Amount" where("Document No." = field("No.")));
            Editable = false;
            AutoFormatType = 1;
        }
        field(21; "No. of Lines"; Integer)
        {
            Caption = 'No. of Lines';
            FieldClass = FlowField;
            CalcFormula = count("Rental Order Line" where("Document No." = field("No.")));
            Editable = false;
        }
        field(30; "Sales Invoice No."; Code[20])
        {
            Caption = 'Sales Invoice No.';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
        key(CustomerKey; "Customer No.", "Start Date") { }
    }

    trigger OnInsert()
    var
        RentalSetup: Record "Rental Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            RentalSetup.Get();
            RentalSetup.TestField("Rental Order Nos.");
            "No. Series" := RentalSetup."Rental Order Nos.";
            "No." := NoSeries.GetNextNo("No. Series");
        end;
        if "Order Date" = 0D then
            "Order Date" := WorkDate();
    end;

    trigger OnDelete()
    var
        RentalLine: Record "Rental Order Line";
    begin
        TestField(Status, Status::Open);
        RentalLine.SetRange("Document No.", "No.");
        RentalLine.DeleteAll(true);
    end;

    procedure TestStatusOpen()
    begin
        TestField(Status, Status::Open);
    end;

    local procedure ValidateDates()
    var
        RentalLine: Record "Rental Order Line";
    begin
        if ("Start Date" <> 0D) and ("End Date" <> 0D) and ("End Date" < "Start Date") then
            Error(EndBeforeStartErr);

        if ("Start Date" <> 0D) and ("End Date" <> 0D) then
            "Rental Days" := "End Date" - "Start Date" + 1
        else
            "Rental Days" := 0;

        RentalLine.SetRange("Document No.", "No.");
        if RentalLine.FindSet(true) then
            repeat
                RentalLine.Validate("Rental Days", "Rental Days");
                RentalLine.Modify(true);
            until RentalLine.Next() = 0;
    end;

    var
        EndBeforeStartErr: Label 'End Date cannot be before Start Date.';
}
