table 50109 RSalesLineTable
{
    DataClassification = ToBeClassified;
    LookupPageId = RSalesLineList;
    DrillDownPageId = RSalesLineList;

    fields
    {
        field(1; DocumentNo; code[20])
        {
            DataClassification =
             ToBeClassified;
        }
        field(2; LineNo; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; ItemNo; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = RItemTable.ItemNo;

            trigger OnValidate()
            var
                getitem: Record RItemTable;
            begin
                if getitem.get(itemno) then begin
                    UnitPrice := getitem.UnitPrice;
                    // lineamount := quantity * UnitPrice;
                end;
            end;
        }

        field(4; Quantity; decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if quantity <= 0 then
                    Error('Quantity should be greater than Zero')
                else
                    lineamount := quantity * UnitPrice;
            end;
        }
        field(5; UnitPrice; decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                // lineamount := quantity * UnitPrice;
            end;
        }
        field(6; LineAmount; decimal)
        {
            DataClassification = ToBeClassified;
            editable = false;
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
        salesheader: Record RSalesHeaderTable;
        Lno: record RSalesLineTable;
    begin
        if LineNo = 0 then begin
            lno.reset();
            Lno.setrange(DocumentNo, DocumentNo);
            if lno.findlast() then
                lineno := lno.lineno + 10000
            else
                lineno := 10000;
        end;
        salesheader.Get(DocumentNo);
        if salesheader.Type = salesheader.type::Posted then
            Error('Cannot add line to posted document');
    end;

    trigger OnModify()
    var
        salesheader: Record RSalesHeaderTable;
    begin
        salesheader.Get(DocumentNo);
        if salesheader.Type = salesheader.type::Posted then
            Error('Cannot Modify line in posted document');

    end;

    trigger OnDelete()
    var
        salesheader: Record RSalesHeaderTable;
    begin
        salesheader.Get(DocumentNo);
        if salesheader.Type = salesheader.type::Posted then
            Error('Cannot delete line in posted document');

    end;

    trigger OnRename()
    begin

    end;

}