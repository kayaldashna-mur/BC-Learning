table 50107 RItemTable
{
    DataClassification = ToBeClassified;
    LookupPageId = RItemTableListPage;

    fields
    {
        field(1; ItemNo; code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; UnitPrice; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(4; Inventory; integer)

        {
            FieldClass = FlowField;
            CalcFormula = sum("RItemLedgerTable".Inventory where(ItemNo = field(ItemNo)));
        }
        field(5; "N Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = ToBeClassified;
            tableRelation = "No. Series";
        }


    }

    keys
    {
        key(Key1; ItemNo)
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
        if ItemNo = '' then begin
            setupseries.Get();
            setupseries.TestField(Item_No);
            "N Series" := setupseries.Item_No;
            ItemNo := noseries.GetNextNo("N Series");
        end;
    end;

    procedure AssistEdit(OldCust: Record RItemTable): Boolean
    var
        Item: Record RItemTable;
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        Item := Rec;
        setupseries.Get();
        setupseries.TestField(Item_No);
        if noSeries.LookupRelatedNoSeries(setupseries.Item_No, OldCust."N Series", Item."N Series") then begin

            Item.ItemNo := NoSeries.GetNextNo(Item."N Series");
            Rec := Item;
            exit(true);
        end;
    end;


    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}