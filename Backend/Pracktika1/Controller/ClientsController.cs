using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace Pracktika1
{
    [Route("api/[controller]")]
    [ApiController]
    public class ClientsController : ControllerBase
    {
        private readonly PostgresContext _context;

        public ClientsController(PostgresContext context)
        {
            _context = context;
        }

        // Регистрация клиента
        [HttpPost("register")]
        public async Task<IActionResult> Register([FromBody] RegisterRequest request)
        {
            if (await _context.Clients.AnyAsync(c => c.PhoneNumber == request.PhoneNumber))
                return BadRequest("Клиент с таким номером телефона уже существует.");

            var hashedPassword = BCrypt.Net.BCrypt.HashPassword(request.Password);

            var client = new Client
            {
                FullName = request.FullName,
                Email = request.Email,
                PhoneNumber = request.PhoneNumber,
                PasswordHash = hashedPassword
            };

            _context.Clients.Add(client);
            await _context.SaveChangesAsync();

            return Ok("Регистрация прошла успешно.");
        }

        // Вход клиента
        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] ClientLoginRequest request)
        {
            var client = await _context.Clients
                .FirstOrDefaultAsync(c => c.PhoneNumber == request.PhoneNumber);

            if (client == null || !BCrypt.Net.BCrypt.Verify(request.Password, client.PasswordHash))
                return Unauthorized("Неверный номер телефона или пароль.");

            return Ok(new
            {
                client.ClientId,
                client.FullName,
                client.Email,
                client.PhoneNumber
            });
        }

        // Получить всех клиентов (без паролей)
        [HttpGet]
        public async Task<ActionResult<IEnumerable<object>>> GetClients()
        {
            var clients = await _context.Clients
                .Select(c => new
                {
                    c.ClientId,
                    c.FullName,
                    c.Email,
                    c.PhoneNumber
                })
                .ToListAsync();

            return Ok(clients);
        }

        // Получить одного клиента по ID (без пароля)
        [HttpGet("{id}")]
        public async Task<IActionResult> GetClient(int id)
        {
            var client = await _context.Clients
                .Where(c => c.ClientId == id)
                .Select(c => new
                {
                    c.ClientId,
                    c.FullName,
                    c.Email,
                    c.PhoneNumber
                })
                .FirstOrDefaultAsync();

            if (client == null)
                return NotFound("Клиент не найден.");

            return Ok(client);
        }

        // Обновление клиента
        [HttpPut("{id}")]
        public async Task<IActionResult> PutClient(int id, [FromBody] Client update)
        {
            if (id != update.ClientId)
                return BadRequest("ID клиента не совпадает.");

            var client = await _context.Clients.FindAsync(id);
            if (client == null)
                return NotFound("Клиент не найден.");

            client.FullName = update.FullName;
            client.Email = update.Email;
            client.PhoneNumber = update.PhoneNumber;

            _context.Entry(client).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
                return NoContent();
            }
            catch (DbUpdateConcurrencyException)
            {
                return StatusCode(500, "Ошибка при обновлении клиента.");
            }
        }

        // Удаление клиента
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteClient(int id)
        {
            var client = await _context.Clients.FindAsync(id);
            if (client == null)
                return NotFound("Клиент не найден.");

            _context.Clients.Remove(client);
            await _context.SaveChangesAsync();

            return NoContent();
        }
    }
}
