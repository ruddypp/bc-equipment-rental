table 50153 "Rental Order Line"
{
    Caption = 'Rental Order Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Rental Order Header";
        }
        field(2; "Line No."; Integer) { Caption = 'Line No.'; }
        field(3; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
            TableRelation = "Rental Equipment" where(Blocked = const(false));
            trigger OnValidate()
            var
                Equipment: Record "Rental Equipment";
                RentalHeader: Record "Rental Order Header";
            begin
                if "Equipment No." = '' then begin
                    Description := '';
                    Validate("Daily Rate", 0);
                    exit;
                end;
                Equipment.Get("Equipment No.");
                Equipment.TestField(Blocked, false);
                Description := Equipment.Description;
                "Daily Rate" := Equipment."Daily Rate";
                if RentalHeader.Get("Document No.") then
                    "Rental Days" := RentalHeader."Rental Days";
                UpdateAmount();
            end;
        }
        field(4; Description; Text[100]) { Caption = 'Description'; }
        field(5; "Daily Rate"; Decimal)
        {
            Caption = 'Daily Rate';
            AutoFormatType = 2;
            MinValue = 0;
            trigger OnValidate()
            begin
                UpdateAmount();
            end;
        }
        field(6; "Rental Days"; Integer)
        {
            Caption = 'Rental Days';
            MinValue = 0;
            trigger OnValidate()
            begin
                UpdateAmount();
            end;
        }
        field(7; "Line Amount"; Decimal)
        {
            Caption = 'Line Amount';
            Editable = false;
            AutoFormatType = 1;
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.") { Clustered = true; SumIndexFields = "Line Amount"; }
    }

    trigger OnInsert()
    begin
        TestHeaderOpen();
    end;

    trigger OnModify()
    begin
        TestHeaderOpen();
    end;

    trigger OnDelete()
    begin
        TestHeaderOpen();
    end;

    local procedure UpdateAmount()
    begin
        "Line Amount" := Round("Daily Rate" * "Rental Days");
    end;

    local procedure TestHeaderOpen()
    var
        RentalHeader: Record "Rental Order Header";
    begin
        if RentalHeader.Get("Document No.") then
            RentalHeader.TestStatusOpen();
    end;
}
