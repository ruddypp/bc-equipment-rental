table 50154 "Rental Cue"
{
    Caption = 'Rental Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10]) { Caption = 'Primary Key'; }
        field(10; "Open Orders"; Integer)
        {
            Caption = 'Open';
            FieldClass = FlowField;
            CalcFormula = count("Rental Order Header" where(Status = const(Open)));
            Editable = false;
        }
        field(11; "Out on Rent"; Integer)
        {
            Caption = 'Out on Rent';
            FieldClass = FlowField;
            CalcFormula = count("Rental Order Header" where(Status = const(Released)));
            Editable = false;
        }
        field(12; "Overdue Returns"; Integer)
        {
            Caption = 'Overdue Returns';
            FieldClass = FlowField;
            CalcFormula = count("Rental Order Header" where(Status = const(Released), "End Date" = field(upperlimit("Overdue Date Filter"))));
            Editable = false;
        }
        field(13; "Ready to Invoice"; Integer)
        {
            Caption = 'Ready to Invoice';
            FieldClass = FlowField;
            CalcFormula = count("Rental Order Header" where(Status = const(Returned)));
            Editable = false;
        }
        field(14; "Invoiced Orders"; Integer)
        {
            Caption = 'Invoiced';
            FieldClass = FlowField;
            CalcFormula = count("Rental Order Header" where(Status = const(Invoiced)));
            Editable = false;
        }
        field(20; "Equipment Available"; Integer)
        {
            Caption = 'Available';
            FieldClass = FlowField;
            CalcFormula = count("Rental Equipment" where(Status = const(Available), Blocked = const(false)));
            Editable = false;
        }
        field(21; "Equipment Rented"; Integer)
        {
            Caption = 'Rented';
            FieldClass = FlowField;
            CalcFormula = count("Rental Equipment" where(Status = const(Rented)));
            Editable = false;
        }
        field(22; "Equipment in Maintenance"; Integer)
        {
            Caption = 'In Maintenance';
            FieldClass = FlowField;
            CalcFormula = count("Rental Equipment" where(Status = const(Maintenance)));
            Editable = false;
        }
        field(30; "Overdue Date Filter"; Date)
        {
            Caption = 'Overdue Date Filter';
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(PK; "Primary Key") { Clustered = true; }
    }
}
