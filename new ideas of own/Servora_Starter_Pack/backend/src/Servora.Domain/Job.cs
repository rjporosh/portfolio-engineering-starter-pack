namespace Servora.Domain;

public sealed class Job
{
    private static readonly IReadOnlyDictionary<JobStatus, JobStatus[]> Allowed =
        new Dictionary<JobStatus, JobStatus[]>
        {
            [JobStatus.Requested] = [JobStatus.Triaged, JobStatus.Cancelled],
            [JobStatus.Triaged] = [JobStatus.Assigned, JobStatus.Cancelled],
            [JobStatus.Assigned] = [JobStatus.Accepted, JobStatus.Triaged, JobStatus.Cancelled],
            [JobStatus.Accepted] = [JobStatus.EnRoute, JobStatus.RescheduleRequired],
            [JobStatus.EnRoute] = [JobStatus.Arrived, JobStatus.NoAccess, JobStatus.RescheduleRequired],
            [JobStatus.Arrived] = [JobStatus.InProgress, JobStatus.NoAccess],
            [JobStatus.InProgress] = [JobStatus.Paused, JobStatus.AwaitingCustomerApproval, JobStatus.WorkCompleted],
            [JobStatus.Paused] = [JobStatus.InProgress, JobStatus.RescheduleRequired],
            [JobStatus.AwaitingCustomerApproval] = [JobStatus.InProgress, JobStatus.WorkCompleted, JobStatus.Disputed],
            [JobStatus.WorkCompleted] = [JobStatus.AdminReview, JobStatus.Disputed],
            [JobStatus.AdminReview] = [JobStatus.Closed, JobStatus.Disputed, JobStatus.InProgress]
        };

    public Guid Id { get; private set; } = Guid.NewGuid();
    public Guid CustomerId { get; private set; }
    public Guid? AssignedTechnicianId { get; private set; }
    public JobStatus Status { get; private set; } = JobStatus.Requested;
    public long Version { get; private set; }

    private Job() { }
    public Job(Guid customerId)
    {
        if (customerId == Guid.Empty) throw new ArgumentException("Customer is required.");
        CustomerId = customerId;
    }

    public void Assign(Guid technicianId)
    {
        if (technicianId == Guid.Empty) throw new ArgumentException("Technician is required.");
        if (Status is not (JobStatus.Triaged or JobStatus.Assigned))
            throw new InvalidOperationException("Job must be triaged before assignment.");
        AssignedTechnicianId = technicianId;
        Status = JobStatus.Assigned;
        Version++;
    }

    public void Transition(JobStatus next)
    {
        if (!Allowed.TryGetValue(Status, out var nextStates) || !nextStates.Contains(next))
            throw new InvalidOperationException($"Transition from {Status} to {next} is not allowed.");
        Status = next;
        Version++;
    }
}
