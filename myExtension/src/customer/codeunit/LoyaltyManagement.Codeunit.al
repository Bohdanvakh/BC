codeunit 50100 "Loyalty Management"
{
    procedure UpdateLoyalty(var Customer: Record Customer)
    var
        Points: Integer;
    begin
        // Get Sales (LCY) value
        Customer.CalcFields("Sales (LCY)");
        // Get points from Sales (LCY) value
        Points := CalculatePoints(Customer."Sales (LCY)");
        // Update and Save points and points status values
        UpdatePoints(Customer, Points);
    end;

    procedure CalculatePoints(CustomerSales: Integer): Integer;
    var
        Points: Integer;
    begin
        // if credit-node is less then 0 then customer has 0 loyalty points
        if CustomerSales <= 0 then exit(0);
        // divides and returns Integer type
        Points := CustomerSales div 100;

        exit(Points);
    end;

    procedure UpdatePoints(var Customer: Record Customer; Points: Integer);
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