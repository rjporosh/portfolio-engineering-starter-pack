namespace Servora.Domain;
public enum JobStatus
{
    Requested, Triaged, Assigned, Accepted, EnRoute, Arrived,
    InProgress, Paused, AwaitingCustomerApproval, WorkCompleted,
    AdminReview, Closed, Cancelled, NoAccess, RescheduleRequired, Disputed
}
