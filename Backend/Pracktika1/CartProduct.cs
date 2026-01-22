using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using Pracktika1;

namespace Pracktika1;

public partial class CartProduct
{
    public int CartProductId { get; set; }

    public int? ProductId { get; set; }

    public int? CartId { get; set; }

    public int? Quantity { get; set; }
    [JsonIgnore]
    public virtual Cart? Cart { get; set; }
    [JsonIgnore]
    public virtual Product? Product { get; set; }
}
