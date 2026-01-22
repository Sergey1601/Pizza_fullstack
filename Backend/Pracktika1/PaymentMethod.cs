using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class PaymentMethod
{
    public int PaymentMethodId { get; set; }

    public string? Description { get; set; }
    [JsonIgnore]
    public virtual ICollection<Payment> Payments { get; set; } = new List<Payment>();
}
