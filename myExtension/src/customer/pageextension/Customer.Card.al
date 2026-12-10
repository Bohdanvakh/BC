pageextension 50100 "BVH Customer Card" extends "Customer Card"
{
    layout
    {
        addafter("Credit Limit (LCY)")
        {
            field("BVH Loyalty Points"; Rec."BVH Loyalty Points")
            {
                ApplicationArea = All;
            }
            field("BVH Loyalty Status"; Rec."BVH Loyalty Status")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the loyalty status of the customer.';
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action(BVHRecalculateLoyalty)
            {
                ApplicationArea = All;
                Caption = 'Recalculate Loyalty';
                Image = Calculate;
                ToolTip = 'Recalculates loyalty points and status for this customer.';

                trigger OnAction()
                var
                    LoyaltyMgt: Codeunit "Loyalty Management";
                begin
                    LoyaltyMgt.UpdateLoyalty(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}