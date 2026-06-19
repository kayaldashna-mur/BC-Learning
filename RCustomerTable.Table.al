table 50105 RCustomerTable
{
    DataClassification = ToBeClassified;
    LookupPageId = RCustomerTableList;


    fields
    {
        field(1; CustomerId; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Email; Text[100])
        {
            DataClassification = ToBeClassified;
             trigger OnValidate()
            begin
                if not Email.Contains('@') then
                    Error('The email should contain @');
            end;
        }
        field(4; Balance; Decimal)
        {
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("RCustomerLedgerTable".TotalAmount where(CustomerLedgerNo = field(CustomerId)));
        }
        field(5; CreditLimit; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; IsBlocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "No Series"; code[20])
        {
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(Key1; CustomerId)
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
        if CustomerId = '' then begin
            setupseries.Get();
            setupseries.TestField(customerid);
            "No Series" := setupseries.customerid;
            CustomerId := noseries.GetNextNo("No Series");
        end;
    end;

    procedure AssistEdit(OldCust: Record RCustomerTable): Boolean
    var
        Cust: Record RCustomerTable;
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        Cust := Rec;
        setupseries.Get();
        setupseries.TestField(customerid);
        if noSeries.LookupRelatedNoSeries(setupseries.customerid, OldCust."No Series", Cust."No Series") then begin
            Cust.CustomerId := NoSeries.GetNextNo(Cust."No Series");
            Rec := Cust;
            exit(true);
        end;
    end;



}