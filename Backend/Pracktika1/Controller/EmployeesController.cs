using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace Pracktika1
{
    [Route("api/[controller]")]
    [ApiController]
    public class EmployeesController : ControllerBase
    {
        private readonly PostgresContext _context;

        public EmployeesController(PostgresContext context)
        {
            _context = context;
        }

        // Регистрация сотрудника
        [HttpPost("register")]
        public async Task<IActionResult> Register([FromBody] Employee employee)
        {
            if (string.IsNullOrWhiteSpace(employee.Username) || string.IsNullOrWhiteSpace(employee.PasswordHash))
                return BadRequest("Логин и пароль обязательны.");

            if (await _context.Employees.AnyAsync(e => e.Username == employee.Username))
                return BadRequest("Сотрудник с таким логином уже существует.");

            employee.PasswordHash = BCrypt.Net.BCrypt.HashPassword(employee.PasswordHash);

            _context.Employees.Add(employee);
            await _context.SaveChangesAsync();

            return Ok("Регистрация прошла успешно.");
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] EmployeeLoginRequest request)
        {
            if (string.IsNullOrWhiteSpace(request.Username) || string.IsNullOrWhiteSpace(request.Password))
                return BadRequest("Логин и пароль обязательны.");

            var employee = await _context.Employees
                .FirstOrDefaultAsync(e => e.Username == request.Username);

            if (employee == null || !BCrypt.Net.BCrypt.Verify(request.Password, employee.PasswordHash))
                return Unauthorized("Неверный логин или пароль.");

            return Ok(new
            {
                employee.EmployeeId,
                employee.FullName,
                employee.Email,
                employee.ContactPhone,
                employee.Username
            });
        }


        // Получить всех сотрудников (без пароля)
        [HttpGet]
        public async Task<ActionResult<IEnumerable<object>>> GetEmployees()
        {
            var employees = await _context.Employees
                .Select(e => new
                {
                    e.EmployeeId,
                    e.FullName,
                    e.Email,
                    e.ContactPhone,
                    e.Username
                })
                .ToListAsync();

            return Ok(employees);
        }

        // Получить одного сотрудника по ID (без пароля)
        [HttpGet("{id}")]
        public async Task<IActionResult> GetEmployee(int id)
        {
            var employee = await _context.Employees
                .Where(e => e.EmployeeId == id)
                .Select(e => new
                {
                    e.EmployeeId,
                    e.FullName,
                    e.Email,
                    e.ContactPhone,
                    e.Username
                })
                .FirstOrDefaultAsync();

            if (employee == null)
                return NotFound("Сотрудник не найден.");

            return Ok(employee);
        }

        // Обновление сотрудника
        [HttpPut("{id}")]
        public async Task<IActionResult> PutEmployee(int id, [FromBody] Employee update)
        {
            if (id != update.EmployeeId)
                return BadRequest("ID сотрудника не совпадает.");

            var employee = await _context.Employees.FindAsync(id);
            if (employee == null)
                return NotFound("Сотрудник не найден.");

            employee.FullName = update.FullName;
            employee.Email = update.Email;
            employee.ContactPhone = update.ContactPhone;
            employee.Username = update.Username;

            _context.Entry(employee).State = EntityState.Modified;

            try
            {
                await _context.SaveChangesAsync();
                return NoContent();
            }
            catch (DbUpdateConcurrencyException)
            {
                return StatusCode(500, "Ошибка при обновлении сотрудника.");
            }
        }

        // Удаление сотрудника
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteEmployee(int id)
        {
            var employee = await _context.Employees.FindAsync(id);
            if (employee == null)
                return NotFound("Сотрудник не найден.");

            _context.Employees.Remove(employee);
            await _context.SaveChangesAsync();

            return NoContent();
        }
    }
}
