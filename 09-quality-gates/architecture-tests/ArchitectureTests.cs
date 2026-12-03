// Starter architecture tests using NetArchTest.Rules + xUnit.
// TODO: replace "MyApp.*" namespaces and the marker types with the project's own.
using NetArchTest.Rules;
using Xunit;

namespace MyApp.ArchitectureTests;

public class ArchitectureTests
{
    private static readonly System.Reflection.Assembly DomainAssembly =
        typeof(MyApp.Domain.AssemblyMarker).Assembly;

    private static readonly System.Reflection.Assembly ApplicationAssembly =
        typeof(MyApp.Application.AssemblyMarker).Assembly;

    [Fact]
    public void Domain_should_not_depend_on_other_layers()
    {
        var result = Types.InAssembly(DomainAssembly)
            .ShouldNot()
            .HaveDependencyOnAny("MyApp.Application", "MyApp.Infrastructure", "MyApp.Api")
            .GetResult();

        Assert.True(result.IsSuccessful, Failures(result));
    }

    [Fact]
    public void Application_should_not_depend_on_infrastructure_or_api()
    {
        var result = Types.InAssembly(ApplicationAssembly)
            .ShouldNot()
            .HaveDependencyOnAny("MyApp.Infrastructure", "MyApp.Api")
            .GetResult();

        Assert.True(result.IsSuccessful, Failures(result));
    }

    private static string Failures(TestResult result) =>
        result.FailingTypeNames is null
            ? string.Empty
            : "Violations: " + string.Join(", ", result.FailingTypeNames);
}
