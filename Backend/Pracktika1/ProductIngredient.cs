using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class ProductIngredient
{
    public int ProductIngredientId { get; set; }

    public int? IngredientId { get; set; }

    public int? ProductId { get; set; }
    [JsonIgnore]
    public virtual Ingredient? Ingredient { get; set; }
    [JsonIgnore]
    public virtual Product? Product { get; set; }
}
