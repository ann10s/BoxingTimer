using System.ComponentModel.DataAnnotations;

namespace TeamProject.Data;

public class WorkoutType
{
    public int Id { get; set; }

    [Required, MaxLength(50)]
    public string Name { get; set; } = "";

    public List<WorkoutProfile> Profiles { get; set; } = new();
}

public class WorkoutProfile
{
    public int Id { get; set; }
    [MaxLength(450)]
    public string? OwnerId { get; set; }


    public int TypeId { get; set; }
    public WorkoutType Type { get; set; } = null!;

    [Required, MaxLength(100)]
    public string Title { get; set; } = "";

    public int RoundsCount { get; set; }
    public int WorkSeconds { get; set; }
    public int RestSeconds { get; set; }
    public bool IsPreset { get; set; }

    public List<WorkoutHistory> History { get; set; } = new();
}

public class WorkoutHistory
{
    public int Id { get; set; }

    public int ProfileId { get; set; }
    public WorkoutProfile Profile { get; set; } = null!;

    public int CompletedRounds { get; set; }
    public DateTime FinishedAt { get; set; } = DateTime.UtcNow;
}
