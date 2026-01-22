using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Supplier
{
    public int SupplierId { get; set; }

    public string? SupplierName { get; set; }

    public string? ContactPhone { get; set; }

    public string? Address { get; set; }
    [JsonIgnore]
    public virtual ICollection<Warehouse> Warehouses { get; set; } = new List<Warehouse>();
}
