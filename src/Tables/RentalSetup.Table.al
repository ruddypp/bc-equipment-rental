table 50150 "Rental Setup"
{
    Caption = 'Rental Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10]) { Caption = 'Primary Key'; }
        field(10; "Rental Order Nos."; Code[20])
        {
            Caption = 'Rental Order Nos.';
            TableRelation = "No. Series";
        }
        field(20; "Rental Revenue Account"; Code[20])
        {
            Caption = 'Rental Revenue Account';
            TableRelation = "G/L Account" where("Account Type" = const(Posting), Blocked = const(false));
        }
    }

    keys
    {
        key(PK; "Primary Key") { Clustered = true; }
    }

    procedure GetOrCreate()
    begin
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}
