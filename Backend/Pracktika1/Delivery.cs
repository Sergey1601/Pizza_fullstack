using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Delivery
{
    public int DeliveryId { get; set; }

    public string? DeliveryAddress { get; set; }

    public int? StatusId { get; set; }

    public DateOnly? DeliveryDate { get; set; }
    [JsonIgnore]
    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
    [JsonIgnore]
    public virtual Status? Status { get; set; }
}
