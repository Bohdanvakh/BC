codeunit 50100 "Loyalty Management"
{
    // Recalculate all customers loyalty status and points
    procedure RecalculateAllCustomers() UpdateCount: Integer;
    var
        Customer: Record Customer;
    begin
        Customer.SetAutoCalcFields("Sales (LCY)");
        if Customer.FindSet(true) then
            repeat
                UpdateLoyaltyFromSales(Customer);
                UpdateCount += 1;
            until Customer.Next() = 0;
    end;

    // Recalculate loyalty for specific customer
    procedure UpdateLoyalty(var Customer: Record Customer)
    var
        Points: Integer;
    begin
        Customer.CalcFields("Sales (LCY)");
        UpdateLoyaltyFromSales(Customer)
    end;

    local procedure UpdateLoyaltyFromSales(var Customer: Record Customer)
    var
        Points: Integer;
    begin
        Points := CalculatePoints(Customer."Sales (LCY)");
        ApplyLoyalty(Customer, Points);
    end;

    procedure CalculatePoints(CustomerSales: Decimal): Integer;
    begin
        // if credit-node is less then 0 then customer has 0 loyalty points
        if CustomerSales <= 0 then exit(0);

        exit(CustomerSales div 100);
    end;

    local procedure ApplyLoyalty(var Customer: Record Customer; Points: Integer);
    begin
        Customer."BVH Loyalty Points" := Points;
        Customer."BVH Loyalty Status" := GetLevelFromPoints(Points);
        // Save value
        Customer.Modify(true);
    end;

    local procedure GetLevelFromPoints(Points: Integer): Enum "BVH Loyalty Level";
    begin
        case true of
            Points >= 1000:
                exit("BVH Loyalty Level"::Gold);
            Points >= 500:
                exit("BVH Loyalty Level"::Silver);
            Points >= 100:
                exit("BVH Loyalty Level"::Bronze);
            else
                exit("BVH Loyalty Level"::Standard);
        end;
    end;
}