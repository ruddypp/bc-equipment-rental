enum 50150 "Rental Order Status"
{
    Extensible = true;

    value(0; Open) { Caption = 'Open'; }
    value(1; Released) { Caption = 'Released'; }
    value(2; Returned) { Caption = 'Returned'; }
    value(3; Invoiced) { Caption = 'Invoiced'; }
}
