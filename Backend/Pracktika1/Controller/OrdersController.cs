using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Pracktika1;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace Pracktika1.Controller
{
    [Route("api/[controller]")]
    [ApiController]
    public class OrdersController : ControllerBase
    {
        private readonly PostgresContext _context;

        public OrdersController(PostgresContext context)
        {
            _context = context;
        }

        // ✅ Метод: Получить все заказы
        [HttpGet]
        public async Task<ActionResult<IEnumerable<Order>>> GetOrders()
        {
            return await _context.Orders.ToListAsync();
        }

        // ✅ Метод: Получить один заказ по ID
        [HttpGet("{id}")]
        public async Task<ActionResult<Order>> GetOrder(int id)
        {
            var order = await _context.Orders.FindAsync(id);
            if (order == null) return NotFound();
            return order;
        }

        [HttpGet("by-client/{clientId}")]
        public async Task<ActionResult<IEnumerable<object>>> GetOrdersByClient(int clientId)
        {
            var orders = await _context.Orders
                .Where(o => o.ClientId == clientId)
                .Include(o => o.OrderItems)
                    .ThenInclude(oi => oi.Product) // подключаем продукты
                .Select(o => new
                {
                    orderId = o.OrderId,
                    orderDate = o.CreationDate,
                    totalAmount = o.OrderItems.Sum(oi => (decimal?)(oi.Quantity * oi.Product.Price)) ?? 0
                })
                .OrderByDescending(o => o.orderDate)
                .ToListAsync();

            return Ok(orders);
        }


        // ✅ Метод: Добавить заказ
        [HttpPost]
        public async Task<ActionResult<Order>> PostOrder(Order order)
        {
            _context.Orders.Add(order);
            await _context.SaveChangesAsync();
            return CreatedAtAction(nameof(GetOrder), new { id = order.OrderId }, order);
        }

        // ✅ Метод: Обновить заказ
        [HttpPut("{id}")]
        public async Task<IActionResult> PutOrder(int id, Order order)
        {
            if (id != order.OrderId)
                return BadRequest();

            _context.Entry(order).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
            }
            catch (DbUpdateConcurrencyException)
            {
                if (!OrderExists(id)) return NotFound();
                else throw;
            }

            return NoContent();
        }

        // ✅ Метод: Удалить заказ
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteOrder(int id)
        {
            var order = await _context.Orders.FindAsync(id);
            if (order == null) return NotFound();

            _context.Orders.Remove(order);
            await _context.SaveChangesAsync();
            return NoContent();
        }
        [HttpGet("orders")]
        public async Task<IActionResult> GetAllOrders()
        {
            var orders = await _context.Orders
                .Include(o => o.Status)
                .Include(o => o.Client)
                .Include(o => o.Employee)
                .Include(o => o.Delivery)
                .Include(o => o.Payment)
                    .ThenInclude(p => p.PaymentMethod)
                .Include(o => o.OrderItems)
                    .ThenInclude(oi => oi.Product)
                .ToListAsync();

            var result = orders.Select(o => new
            {
                o.OrderId,
                Status = o.Status?.Description,
                o.CreationDate,
                o.CompletionDate,
                Client = o.Client?.FullName,
                Employee = o.Employee?.FullName,
                DeliveryMethod = o.Delivery?.DeliveryId,
                PaymentMethod = o.Payment?.PaymentMethod?.Description,
                Items = o.OrderItems.Select(oi => new
                {
                    oi.Product?.ProductName,
                    oi.Quantity,
                    oi.Product?.Price
                }),
                Total = o.OrderItems.Sum(oi => oi.Quantity * oi.Product?.Price)
            });

            return Ok(result);
        }



        // Проверка на существование заказа
        private bool OrderExists(int id)
        {
            return _context.Orders.Any(e => e.OrderId == id);
        }
    }
}
