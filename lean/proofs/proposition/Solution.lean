-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S0.Certificates.JacoExponentialDominationRefutation

open D5.S0.Certificates.JacoExponentialDominationRefutation

private theorem kokJacoEndpointTablesAgree (n : ℕ) :
    kokJacoEndpoints n = endpointTable n := by
  induction n with
  | zero =>
      change List.toArray [0] = endpointTable 0
      rfl
  | succ n ih => simp only [kokJacoEndpoints, endpointTable, extendEndpoints, ih]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply result
  simpa only [dominationClause, Dominates, exponentialVertices, Adj, jacoRight,
    kokJacoDominates, kokJacoA000149, kokJacoAdjacent, kokJacoRight, kokJacoEndpointTablesAgree]
    using h.1
