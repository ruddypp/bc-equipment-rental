codeunit 50150 "Rental Order Mgt."
{
    Permissions = tabledata "Rental Equipment" = rm;

    procedure Release(var RentalHeader: Record "Rental Order Header")
    var
        RentalLine: Record "Rental Order Line";
        Equipment: Record "Rental Equipment";
    begin
        RentalHeader.TestField(Status, RentalHeader.Status::Open);
        RentalHeader.TestField("Customer No.");
        RentalHeader.TestField("Start Date");
        RentalHeader.TestField("End Date");

        RentalLine.SetRange("Document No.", RentalHeader."No.");
        if RentalLine.IsEmpty() then
            Error(NoLinesErr, RentalHeader."No.");

        RentalLine.FindSet();
        repeat
            RentalLine.TestField("Equipment No.");
            RentalLine.TestField("Rental Days");
            Equipment.Get(RentalLine."Equipment No.");
            Equipment.TestField(Blocked, false);
            if Equipment.Status <> Equipment.Status::Available then
                Error(NotAvailableErr, Equipment."No.", Equipment.Status);
        until RentalLine.Next() = 0;

        RentalLine.FindSet();
        repeat
            Equipment.Get(RentalLine."Equipment No.");
            Equipment.Status := Equipment.Status::Rented;
            Equipment."Current Order No." := RentalHeader."No.";
            Equipment.Modify();
        until RentalLine.Next() = 0;

        RentalHeader.Status := RentalHeader.Status::Released;
        RentalHeader.Modify(true);
    end;

    procedure Reopen(var RentalHeader: Record "Rental Order Header")
    begin
        RentalHeader.TestField(Status, RentalHeader.Status::Released);
        FreeEquipment(RentalHeader);
        RentalHeader.Status := RentalHeader.Status::Open;
        RentalHeader.Modify(true);
    end;

    procedure ReturnEquipment(var RentalHeader: Record "Rental Order Header")
    begin
        RentalHeader.TestField(Status, RentalHeader.Status::Released);
        FreeEquipment(RentalHeader);
        RentalHeader.Status := RentalHeader.Status::Returned;
        RentalHeader.Modify(true);
    end;

    procedure CreateSalesInvoice(var RentalHeader: Record "Rental Order Header"): Code[20]
    var
        RentalSetup: Record "Rental Setup";
        RentalLine: Record "Rental Order Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        LineNo: Integer;
    begin
        RentalHeader.TestField(Status, RentalHeader.Status::Returned);
        RentalSetup.Get();
        RentalSetup.TestField("Rental Revenue Account");

        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", RentalHeader."Customer No.");
        SalesHeader.Validate("Your Reference", CopyStr(RentalHeader."No.", 1, MaxStrLen(SalesHeader."Your Reference")));
        SalesHeader.Modify(true);

        RentalLine.SetRange("Document No.", RentalHeader."No.");
        if RentalLine.FindSet() then
            repeat
                LineNo += 10000;
                SalesLine.Init();
                SalesLine."Document Type" := SalesHeader."Document Type";
                SalesLine."Document No." := SalesHeader."No.";
                SalesLine."Line No." := LineNo;
                SalesLine.Insert(true);
                SalesLine.Validate(Type, SalesLine.Type::"G/L Account");
                SalesLine.Validate("No.", RentalSetup."Rental Revenue Account");
                SalesLine.Description := CopyStr(
                    StrSubstNo(LineDescTxt, RentalLine."Equipment No.", RentalLine.Description),
                    1, MaxStrLen(SalesLine.Description));
                SalesLine.Validate(Quantity, RentalLine."Rental Days");
                SalesLine.Validate("Unit Price", RentalLine."Daily Rate");
                SalesLine.Modify(true);
            until RentalLine.Next() = 0;

        RentalHeader."Sales Invoice No." := SalesHeader."No.";
        RentalHeader.Status := RentalHeader.Status::Invoiced;
        RentalHeader.Modify(true);
        exit(SalesHeader."No.");
    end;

    local procedure FreeEquipment(RentalHeader: Record "Rental Order Header")
    var
        RentalLine: Record "Rental Order Line";
        Equipment: Record "Rental Equipment";
    begin
        RentalLine.SetRange("Document No.", RentalHeader."No.");
        if RentalLine.FindSet() then
            repeat
                if Equipment.Get(RentalLine."Equipment No.") then
                    if Equipment."Current Order No." = RentalHeader."No." then begin
                        Equipment.Status := Equipment.Status::Available;
                        Equipment."Current Order No." := '';
                        Equipment.Modify();
                    end;
            until RentalLine.Next() = 0;
    end;

    var
        NoLinesErr: Label 'Rental order %1 has no lines.', Comment = '%1 = order no.';
        NotAvailableErr: Label 'Equipment %1 is not available (status: %2).', Comment = '%1 = equipment no., %2 = status';
        LineDescTxt: Label 'Rental %1 %2', Comment = '%1 = equipment no., %2 = description';
}
