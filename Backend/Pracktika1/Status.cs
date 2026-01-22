using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Status
{
    public int StatusId { get; set; }

    public string? Description { get; set; }
    [JsonIgnore]
    public virtual ICollection<Delivery> Deliveries { get; set; } = new List<Delivery>();
    [JsonIgnore]
    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
