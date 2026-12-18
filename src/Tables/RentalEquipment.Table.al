table 50151 "Rental Equipment"
{
    Caption = 'Rental Equipment';
    DataClassification = CustomerContent;
    LookupPageId = "Rental Equipment List";
    DrillDownPageId = "Rental Equipment List";
    DataCaptionFields = "No.", Description;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(2; Description; Text[100]) { Caption = 'Description'; }
        field(3; Category; Code[20]) { Caption = 'Category'; }
        field(4; "Serial No."; Code[50]) { Caption = 'Serial No.'; }
        field(10; "Daily Rate"; Decimal)
        {
            Caption = 'Daily Rate';
            AutoFormatType = 2;
            MinValue = 0;
        }
        field(20; Status; Enum "Rental Equipment Status")
        {
            Caption = 'Status';
            trigger OnValidate()
            begin
                if (xRec.Status = xRec.Status::Rented) and (Status <> Status::Rented) and ("Current Order No." <> '') then
                    Error(RentedErr, "No.", "Current Order No.");
            end;
        }
        field(21; "Current Order No."; Code[20])
        {
            Caption = 'Current Order No.';
            Editable = false;
            TableRelation = "Rental Order Header";
        }
        field(30; Blocked; Boolean) { Caption = 'Blocked'; }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
        key(StatusKey; Status, Category) { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, "Daily Rate", Status) { }
        fieldgroup(Brick; "No.", Description, Status) { }
    }

    trigger OnDelete()
    begin
        if Status = Status::Rented then
            Error(RentedErr, "No.", "Current Order No.");
    end;

    var
        RentedErr: Label 'Equipment %1 is rented on order %2. Return the order first.', Comment = '%1 = equipment no., %2 = order no.';
}
