using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Order
{
    public int OrderId { get; set; }

    public int? StatusId { get; set; }

    public DateOnly? CreationDate { get; set; }

    public DateOnly? CompletionDate { get; set; }

    public int? ClientId { get; set; }

    public int? DeliveryId { get; set; }

    public int? PaymentId { get; set; }

    public int? EmployeeId { get; set; }
    [JsonIgnore]
    public virtual Client? Client { get; set; }
    [JsonIgnore]
    public virtual Delivery? Delivery { get; set; }
    [JsonIgnore]
    public virtual Employee? Employee { get; set; }

    public virtual ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();
    [JsonIgnore]
    public virtual Payment? Payment { get; set; }
    [JsonIgnore]
    public virtual ICollection<Review> Reviews { get; set; } = new List<Review>();

    public virtual Status? Status { get; set; }
}
