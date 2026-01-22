using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Cart
{
    public int CartId { get; set; }

    public int? ClientId { get; set; }

    public DateOnly? CreationDate { get; set; }
    [JsonIgnore]
    public virtual ICollection<CartProduct> CartProducts { get; set; } = new List<CartProduct>();
    [JsonIgnore]
    public virtual Client? Client { get; set; }
}
