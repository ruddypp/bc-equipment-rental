page 50158 "Rental Manager Role Center"
{
    Caption = 'Rental Manager';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            part(Activities; "Rental Activities")
            {
                ApplicationArea = All;
            }
            part(ActiveOrders; "Rental Active Orders")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Embedding)
        {
            action(EmbedRentalOrders)
            {
                ApplicationArea = All;
                Caption = 'Rental Orders';
                RunObject = page "Rental Order List";
                ToolTip = 'All rental orders.';
            }
            action(EmbedEquipment)
            {
                ApplicationArea = All;
                Caption = 'Equipment';
                RunObject = page "Rental Equipment List";
                ToolTip = 'All rental equipment.';
            }
            action(EmbedCustomers)
            {
                ApplicationArea = All;
                Caption = 'Customers';
                RunObject = page "Customer List";
                ToolTip = 'Customers you rent to.';
            }
            action(EmbedSalesInvoices)
            {
                ApplicationArea = All;
                Caption = 'Sales Invoices';
                RunObject = page "Sales Invoice List";
                ToolTip = 'Unposted sales invoices, including those created from rentals.';
            }
        }
        area(Sections)
        {
            group(RentalSection)
            {
                Caption = 'Rental';
                action(SecOpenOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Open Orders';
                    RunObject = page "Rental Order List";
                    RunPageView = where(Status = const(Open));
                    ToolTip = 'Orders still being prepared.';
                }
                action(SecOutOnRent)
                {
                    ApplicationArea = All;
                    Caption = 'Out on Rent';
                    RunObject = page "Rental Order List";
                    RunPageView = where(Status = const(Released));
                    ToolTip = 'Equipment currently with customers.';
                }
                action(SecToInvoice)
                {
                    ApplicationArea = All;
                    Caption = 'Ready to Invoice';
                    RunObject = page "Rental Order List";
                    RunPageView = where(Status = const(Returned));
                    ToolTip = 'Returned orders waiting for an invoice.';
                }
                action(SecPostedInvoices)
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoices';
                    RunObject = page "Posted Sales Invoices";
                    ToolTip = 'Posted invoices.';
                }
            }
        }
        area(Creation)
        {
            action(NewOrder)
            {
                ApplicationArea = All;
                Caption = 'Rental Order';
                RunObject = page "Rental Order";
                RunPageMode = Create;
                ToolTip = 'Create a new rental order.';
            }
            action(NewEquipment)
            {
                ApplicationArea = All;
                Caption = 'Equipment';
                RunObject = page "Rental Equipment Card";
                RunPageMode = Create;
                ToolTip = 'Add new rental equipment.';
            }
        }
        area(Processing)
        {
            action(Setup)
            {
                ApplicationArea = All;
                Caption = 'Rental Setup';
                Image = Setup;
                RunObject = page "Rental Setup";
                ToolTip = 'Number series and revenue account.';
            }
        }
    }
}
