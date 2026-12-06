namespace TeamProject.Services;

public class WorkoutRulesService
{
    // Чистая функция 1: проверка бизнес-правил профиля тренировки
    public static string? ValidateProfile(string title, int rounds, int workSeconds, int restSeconds, int typeId)
    {
        if (string.IsNullOrWhiteSpace(title)) return "Введите название профиля.";
        if (typeId <= 0) return "Выберите тип тренировки.";
        if (rounds is < 1 or > 99) return "Количество раундов должно быть от 1 до 99.";
        if (workSeconds <= 0) return "Рабочее время должно быть больше нуля.";
        if (restSeconds < 0) return "Время отдыха не может быть отрицательным.";
        return null;
    }

    // Чистая функция 2: бизнес-правило журнала (выполненные раунды не больше запланированных)
    public static string? ValidateHistory(int profileId, int completedRounds, int plannedRounds)
    {
        if (profileId <= 0) return "Выберите профиль тренировки.";
        if (completedRounds <= 0) return "Количество выполненных раундов должно быть больше нуля.";
        if (plannedRounds <= 0 || completedRounds > plannedRounds) return "Выполненные раунды не могут превышать план профиля.";
        return null;
    }

    // Чистая функция 3: расчёт общей длительности тренировки (без отдыха после последнего раунда)
    public static int CalculateTotalSeconds(int rounds, int workSeconds, int restSeconds)
    {
        if (rounds <= 0 || workSeconds <= 0) return 0;
        return (workSeconds * rounds) + (Math.Max(0, restSeconds) * Math.Max(0, rounds - 1));
    }
}
