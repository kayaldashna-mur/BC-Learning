table 50111 RVendorTable
{
    DataClassification = ToBeClassified;
    Caption = 'RVendor Table';

    fields
    {
        field(1; VendorNo; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Vendor No';
        }
        field(2; VendorName; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Vendor Name';

        }
        field(3; ContactEmail; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Contact Email';
            trigger OnValidate()
            begin
                if not ContactEmail.Contains('@') then
                    Error('The email should contain @');
            end;
        }
        field(4; PhoneNumber; Text[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Phone Number';
        }
        field(5; Balance; Decimal)
        {
            Caption = 'Balance';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("RVendorLedgerTable".TotalAmount where(VendorLedgerNo = field(VendorNo)));
        }
        field(6; IsBlocked; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Is Blocked';
        }
        field(7; CreditLimit; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Credit Limit';
        }
        field(8; "No Series"; code[20])
        {
            DataClassification = ToBeClassified;
        }


    }

    keys
    {
        key(Key1; VendorNo)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    var
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        if VendorNo = '' then begin
            setupseries.Get();
            setupseries.TestField(vendorid);
            "No Series" := setupseries.vendorid;
            VendorNo := noseries.GetNextNo("No Series");
        end;
    end;

    procedure AssistEdit(OldCust: Record RVendorTable): Boolean
    var
        Cust: Record RVendorTable;
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        Cust := Rec;
        setupseries.Get();
        setupseries.TestField(vendorid);
        if noSeries.LookupRelatedNoSeries(setupseries.vendorid, OldCust."No Series", Cust."No Series") then begin
            Cust.VendorNo := NoSeries.GetNextNo(Cust."No Series");
            Rec := Cust;
            exit(true);
        end;
    end;
}