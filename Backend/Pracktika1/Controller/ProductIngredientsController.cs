using Microsoft.EntityFrameworkCore;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading.Tasks;
using Pracktika1;
namespace Pracktika1.Controller
{
    [Route("api/[controller]")]
    [ApiController]
    public class ProductIngredientsController : ControllerBase
    {
        private readonly PostgresContext _context;

        public ProductIngredientsController(PostgresContext context)
        {
            _context = context;
        }

        // GET: api/ProductIngredients
        [HttpGet]
        public async Task<ActionResult<IEnumerable<ProductIngredient>>> GetProductIngredients()
        {
            return await _context.ProductIngredients.ToListAsync();
        }

        // GET: api/ProductIngredients/5
        [HttpGet("{id}")]
        public async Task<ActionResult<ProductIngredient>> GetProductIngredient(int id)
        {
            var productIngredient = await _context.ProductIngredients.FindAsync(id);

            if (productIngredient == null)
            {
                return NotFound();
            }

            return productIngredient;
        }

        // POST: api/ProductIngredients
        [HttpPost]
        public async Task<ActionResult<ProductIngredient>> PostProductIngredient(ProductIngredient productIngredient)
        {
            _context.ProductIngredients.Add(productIngredient);
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(GetProductIngredient), new { id = productIngredient.ProductIngredientId }, productIngredient);
        }

        // PUT: api/ProductIngredients/5
        [HttpPut("{id}")]
        public async Task<IActionResult> PutProductIngredient(int id, ProductIngredient productIngredient)
        {
            if (id != productIngredient.ProductIngredientId)
            {
                return BadRequest();
            }

            _context.Entry(productIngredient).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!ProductIngredientExists(id))
                {
                    return NotFound();
                }
                else
                {
                    throw;
                }
            }

            return NoContent();
        }

        // DELETE: api/ProductIngredients/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteProductIngredient(int id)
        {
            var productIngredient = await _context.ProductIngredients.FindAsync(id);
            if (productIngredient == null)
            {
                return NotFound();
            }

            _context.ProductIngredients.Remove(productIngredient);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private bool ProductIngredientExists(int id)
        {
            return _context.ProductIngredients.Any(e => e.ProductIngredientId == id);
        }
    }
}
