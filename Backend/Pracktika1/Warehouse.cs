using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Warehouse
{
    public int WarehouseId { get; set; }

    public int? IngredientId { get; set; }

    public int? SupplierId { get; set; }

    public int? Quantity { get; set; }

    public int? UnitId { get; set; }
    [JsonIgnore]
    public virtual Ingredient? Ingredient { get; set; }
    [JsonIgnore]
    public virtual Supplier? Supplier { get; set; }
    [JsonIgnore]
    public virtual Unit? Unit { get; set; }
}
