pageextension 50101 "BVH Customer List" extends "Customer List"
{
    actions
    {
        addlast(Processing)
        {
            action(BVHRecalculateAllCustomers)
            {
                ApplicationArea = All;
                Caption = 'Recalculate Loyalty';
                Image = Calculate;
                ToolTip = 'Recalculates loyalty points and status for all customers.';

                trigger OnAction()
                var
                    LoyaltyMgt: Codeunit "Loyalty Management";
                    UpdateCount: Integer;
                    RecalculatedMsg: Label 'Loyalty has been updated for %1 customers.', Comment = '%1 = number of customers.';
                    RecalculateQst: Label 'Recalculate all customers?';
                begin
                    if not Confirm(RecalculateQst, false) then
                        exit;

                    UpdateCount := LoyaltyMgt.RecalculateAllCustomers();
                    CurrPage.Update(false);
                    Message(RecalculatedMsg, UpdateCount);
                end;
            }
        }
    }
}