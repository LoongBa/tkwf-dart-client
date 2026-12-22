/// Scenario identifiers for the offline SDK lab.
///
/// The transport backend reads the *current* scenario on every request, so a
/// page (or a test) can switch behaviour without rebuilding the host.
enum LabScenario {
  normal('Normal', 'Happy path responses.'),
  emptyPage('Empty page', 'Connection with no nodes.'),
  bigPage('Big page', '1000 nodes for decode/resource checks.'),
  authRequired401(
      '401 AUTH_REQUIRED', 'HTTP 401 body {errorCode:AUTH_REQUIRED}.'),
  authExpired401('401 plain', 'HTTP 401 without a body → AUTH_EXPIRED.'),
  invalidCredentials401(
    '401 INVALID_CREDENTIALS',
    'HTTP 401 body {errorCode:INVALID_CREDENTIALS}.',
  ),
  authFailedGraphQL(
    'GraphQL AUTH_FAILED',
    'GraphQL errors[0].extensions.code=AUTH_FAILED (must not alias AUTH_EXPIRED).',
  ),
  forbidden403('403 FORBIDDEN', 'HTTP 403.'),
  rateLimited429('429 RATE_LIMITED', 'HTTP 429 with Retry-After: 2.'),
  badRequest400(
      '400 INVALID_ARGUMENT', 'ProblemDetails body with envelope metadata.'),
  serverError500(
      '500 SERVER_ERROR', 'HTTP 500 (retryable for queries in wire mode).'),
  networkError('Network error', 'Transport-level failure → NETWORK_ERROR.'),
  slowResponse(
      'Slow response', 'Delayed response for cancel/timeout scenarios.'),
  malformedBody('Malformed body', 'Non-JSON 200 body → INVALID_ARGUMENT.'),
  partialSelect('Partial fields',
      'Nodes omit non-selected fields → strict decode fails.'),
  eventEnvelope('Events', 'Response carries extensions.tkwf.events.');

  const LabScenario(this.label, this.description);

  final String label;
  final String description;
}
