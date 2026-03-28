using System.Net.Security;

NegotiateAuthentication auth = new(new NegotiateAuthenticationClientOptions() { TargetName = "target" });

try
{
    auth.GetOutgoingBlob([], out _);
}
catch (TypeInitializationException) { }
