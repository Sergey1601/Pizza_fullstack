using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace Pracktika1;

public partial class Ingredient
{
    public int IngredientId { get; set; }

    public string? IngredientName { get; set; }
    [JsonIgnore]
    public virtual ICollection<ProductIngredient> ProductIngredients { get; set; } = new List<ProductIngredient>();
    [JsonIgnore]
    public virtual ICollection<Warehouse> Warehouses { get; set; } = new List<Warehouse>();
}
