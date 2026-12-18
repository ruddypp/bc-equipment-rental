codeunit 50151 "Rental Install"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    begin
        SetupRental();
        CreateSampleEquipment();
    end;

    local procedure SetupRental()
    var
        RentalSetup: Record "Rental Setup";
    begin
        RentalSetup.GetOrCreate();
        if RentalSetup."Rental Order Nos." = '' then
            RentalSetup."Rental Order Nos." := CreateNoSeries();
        if RentalSetup."Rental Revenue Account" = '' then
            RentalSetup."Rental Revenue Account" := FindRevenueAccount();
        RentalSetup.Modify();
    end;

    local procedure CreateNoSeries(): Code[20]
    var
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
    begin
        if not NoSeries.Get(RentalSeriesTok) then begin
            NoSeries.Init();
            NoSeries.Code := RentalSeriesTok;
            NoSeries.Description := RentalSeriesDescTxt;
            NoSeries."Default Nos." := true;
            NoSeries."Manual Nos." := false;
            NoSeries.Insert();

            NoSeriesLine.Init();
            NoSeriesLine."Series Code" := RentalSeriesTok;
            NoSeriesLine."Line No." := 10000;
            NoSeriesLine.Validate("Starting No.", 'RO00001');
            NoSeriesLine.Validate("Increment-by No.", 1);
            NoSeriesLine.Insert(true);
        end;
        exit(RentalSeriesTok);
    end;

    local procedure FindRevenueAccount(): Code[20]
    var
        GLAccount: Record "G/L Account";
    begin
        GLAccount.SetRange("Account Type", GLAccount."Account Type"::Posting);
        GLAccount.SetRange("Account Category", GLAccount."Account Category"::Income);
        GLAccount.SetRange(Blocked, false);
        GLAccount.SetRange("Direct Posting", true);
        GLAccount.SetFilter("Gen. Prod. Posting Group", '<>%1', '');
        if GLAccount.FindFirst() then
            exit(GLAccount."No.");
        exit('');
    end;

    local procedure CreateSampleEquipment()
    begin
        AddEquipment('EQ-0001', 'Excavator mini 1.5 ton', 'HEAVY', 350);
        AddEquipment('EQ-0002', 'Concrete mixer 350L', 'CONSTR', 45);
        AddEquipment('EQ-0003', 'Scaffolding set 10m', 'CONSTR', 30);
        AddEquipment('EQ-0004', 'Generator diesel 10 kVA', 'POWER', 80);
        AddEquipment('EQ-0005', 'Projector + screen', 'EVENT', 25);
        AddEquipment('EQ-0006', 'Sound system 2000W', 'EVENT', 60);
    end;

    local procedure AddEquipment(No: Code[20]; Desc: Text[100]; Category: Code[20]; DailyRate: Decimal)
    var
        Equipment: Record "Rental Equipment";
    begin
        if Equipment.Get(No) then
            exit;
        Equipment.Init();
        Equipment."No." := No;
        Equipment.Description := Desc;
        Equipment.Category := Category;
        Equipment."Daily Rate" := DailyRate;
        Equipment.Status := Equipment.Status::Available;
        Equipment.Insert();
    end;

    var
        RentalSeriesTok: Label 'RENTAL', Locked = true;
        RentalSeriesDescTxt: Label 'Rental Orders';
}
