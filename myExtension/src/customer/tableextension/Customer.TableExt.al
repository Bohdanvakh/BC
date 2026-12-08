tableextension 50100 "BVH Customer Ext" extends Customer
{
    fields
    {
        field(50100; "BVH Loyalty Points"; Integer)
        {
            Caption = 'Loyalty Points';
            DataClassification = CustomerContent;
            Editable = false;
            MinValue = 0;
        }

        field(50101; "BVH Loyalty Status"; Enum "BVH Loyalty Level")
        {
            Caption = 'Loyalty Status';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}