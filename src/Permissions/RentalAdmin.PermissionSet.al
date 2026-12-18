permissionset 50150 "RENTAL ADMIN"
{
    Caption = 'Equipment Rental - Admin';
    Assignable = true;
    Permissions =
        tabledata "Rental Setup" = RIMD,
        tabledata "Rental Equipment" = RIMD,
        tabledata "Rental Order Header" = RIMD,
        tabledata "Rental Order Line" = RIMD,
        table "Rental Setup" = X,
        table "Rental Equipment" = X,
        table "Rental Order Header" = X,
        table "Rental Order Line" = X,
        page "Rental Setup" = X,
        page "Rental Equipment List" = X,
        page "Rental Equipment Card" = X,
        page "Rental Order List" = X,
        page "Rental Order" = X,
        page "Rental Order Subform" = X,
        codeunit "Rental Order Mgt." = X,
        tabledata "Rental Cue" = RIMD,
        table "Rental Cue" = X,
        page "Rental Activities" = X,
        page "Rental Active Orders" = X,
        page "Rental Manager Role Center" = X;
}
