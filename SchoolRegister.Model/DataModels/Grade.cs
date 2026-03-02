using System;
namespace SchoolRegister.Model.DataModels;
public class Grade {
    public int Id { get; set; }
    public GradeValue Value { get; set; }
    public DateTime Date { get; set; } = DateTime.Now;
    public int StudentId { get; set; }
    public virtual Student? Student { get; set; }
    public int SubjectId { get; set; }
    public virtual Subject? Subject { get; set; }
}
