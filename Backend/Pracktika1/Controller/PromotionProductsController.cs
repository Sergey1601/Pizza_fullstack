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
    public class PromotionProductsController : ControllerBase
    {
        private readonly PostgresContext _context;

        public PromotionProductsController(PostgresContext context)
        {
            _context = context;
        }

        // GET: api/PromotionProducts
        [HttpGet]
        public async Task<ActionResult<IEnumerable<PromotionProduct>>> GetPromotionProducts()
        {
            return await _context.PromotionProducts.ToListAsync();
        }

        // GET: api/PromotionProducts/5
        [HttpGet("{id}")]
        public async Task<ActionResult<PromotionProduct>> GetPromotionProduct(int id)
        {
            var promotionProduct = await _context.PromotionProducts.FindAsync(id);

            if (promotionProduct == null)
            {
                return NotFound();
            }

            return promotionProduct;
        }

        // POST: api/PromotionProducts
        [HttpPost]
        public async Task<ActionResult<PromotionProduct>> PostPromotionProduct(PromotionProduct promotionProduct)
        {
            _context.PromotionProducts.Add(promotionProduct);
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(GetPromotionProduct), new { id = promotionProduct.PromotionProductId }, promotionProduct);
        }

        // PUT: api/PromotionProducts/5
        [HttpPut("{id}")]
        public async Task<IActionResult> PutPromotionProduct(int id, PromotionProduct promotionProduct)
        {
            if (id != promotionProduct.PromotionProductId)
            {
                return BadRequest();
            }

            _context.Entry(promotionProduct).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!PromotionProductExists(id))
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

        // DELETE: api/PromotionProducts/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeletePromotionProduct(int id)
        {
            var promotionProduct = await _context.PromotionProducts.FindAsync(id);
            if (promotionProduct == null)
            {
                return NotFound();
            }

            _context.PromotionProducts.Remove(promotionProduct);
            await _context.SaveChangesAsync();

            return NoContent();
        }

        private bool PromotionProductExists(int id)
        {
            return _context.PromotionProducts.Any(e => e.PromotionProductId == id);
        }
    }
}
