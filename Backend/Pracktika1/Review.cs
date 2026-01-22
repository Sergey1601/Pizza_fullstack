using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Review
{
    public int ReviewId { get; set; }

    public int? ClientId { get; set; }

    public int? OrderId { get; set; }

    public string? ReviewText { get; set; }

    public int? Rating { get; set; }

    public DateOnly? ReviewDate { get; set; }
    [JsonIgnore]
    public virtual Client? Client { get; set; }
    [JsonIgnore]
    public virtual Order? Order { get; set; }
}
