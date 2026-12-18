pageextension 50150 "Customer Card Rental" extends "Customer Card"
{
    actions
    {
        addlast(Navigation)
        {
            action(RentalOrders)
            {
                ApplicationArea = All;
                Caption = 'Rental Orders';
                Image = Document;
                RunObject = page "Rental Order List";
                RunPageLink = "Customer No." = field("No.");
                ToolTip = 'View rental orders for this customer.';
            }
        }
    }
}
