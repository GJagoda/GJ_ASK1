using System.Collections.Generic;
using System.Linq;
namespace SchoolRegister.Model.DataModels;
public class Student : User {
    public int SchoolClassId { get; set; }
    public virtual SchoolClass? SchoolClass { get; set; }
    public virtual ICollection<Grade>? Grades { get; set; }
    public double AverageGrade => Grades?.Any() == true ? Grades.Average(g => (int)g.Value) : 0.0;
}
