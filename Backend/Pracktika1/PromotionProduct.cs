using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class PromotionProduct
{
    public int PromotionProductId { get; set; }

    public int? PromotionId { get; set; }

    public int? ProductId { get; set; }
    [JsonIgnore]
    public virtual Product? Product { get; set; }
    [JsonIgnore]
    public virtual Promotion? Promotion { get; set; }
}
