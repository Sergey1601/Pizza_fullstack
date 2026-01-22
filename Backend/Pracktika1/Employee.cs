using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text.Json.Serialization;

namespace Pracktika1
{
    public partial class Employee
    {
        public int EmployeeId { get; set; }

        public string? FullName { get; set; }

        public string? ContactPhone { get; set; }

        public string? Email { get; set; }
        [Column("username")]
        public string? Username { get; set; }  // Логин сотрудника

        [Column("password_hash")]
        public string? PasswordHash { get; set; }  // Хэш пароля (не сериализуем)

        [JsonIgnore]
        public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
    }
}
