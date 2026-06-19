table 50115 RPurchaseLineTable
{
    DataClassification = ToBeClassified;
    LookupPageId = RPurchaseLineList;
    DrillDownPageId = RPurchaseLineList;

    fields
    {
        field(1; DocumentNo; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; LineNo; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; ItemNo; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = RItemTable.ItemNo;

            trigger OnValidate()
            var
                GetItem: Record RItemTable;
            begin
                if GetItem.Get(ItemNo) then begin
                    UnitPrice := GetItem.UnitPrice;
                end;
            end;
        }
        field(4; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if Quantity <= 0 then
                    Error('Quantity should be greater than Zero')
                else
                    LineAmount := Quantity * UnitPrice;
            end;
        }
        field(5; UnitPrice; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                LineAmount := Quantity * UnitPrice;
            end;
        }
        field(6; LineAmount; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; NoSeries; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; DocumentNo, LineNo)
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
        PurchaseHeader: Record RPurchaseHeaderTable;
        Lno: Record RPurchaseLineTable;
    begin
        if LineNo = 0 then begin
            Lno.Reset();
            Lno.SetRange(DocumentNo, DocumentNo);
            if Lno.FindLast() then
                LineNo := Lno.LineNo + 10000
            else
                LineNo := 10000;
        end;
        PurchaseHeader.Get(DocumentNo);
        if PurchaseHeader.Type = PurchaseHeader.Type::Posted then
            Error('Cannot add line to posted document');
    end;

    trigger OnModify()
    var
        PurchaseHeader: Record RPurchaseHeaderTable;
    begin
        PurchaseHeader.Get(DocumentNo);
        if PurchaseHeader.Type = PurchaseHeader.Type::Posted then
            Error('Cannot modify line in posted document');
    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}
