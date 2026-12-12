-- trureturing-ref: d1008b868ae445029307205e4417a40fcc9a7dbe
import Target
import D5.S0.Certificates.Polynomials.GreenfieldCBRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S0.Certificates.Polynomials.GreenfieldCBRefutation.claim
  exact D5.S0.Certificates.Polynomials.GreenfieldCBRefutation.result
