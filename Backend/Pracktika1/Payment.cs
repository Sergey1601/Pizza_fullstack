using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Payment
{
    public int PaymentId { get; set; }

    public decimal? PaymentAmount { get; set; }

    public DateOnly? PaymentDate { get; set; }

    public int? PaymentMethodId { get; set; }
    [JsonIgnore]
    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
    [JsonIgnore]
    public virtual PaymentMethod? PaymentMethod { get; set; }
}
