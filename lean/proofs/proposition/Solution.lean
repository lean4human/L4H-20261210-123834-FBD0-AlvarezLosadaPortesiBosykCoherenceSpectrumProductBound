-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Information.CoherenceVectorSpectrumProductBound

open scoped ComplexOrder

theorem wishpool_solution : wishpool_target_prop := by
  intro d hd ρ hρ ν hν
  have hd' : 1 ≤ d := by omega
  have hHerm : ρ.IsHermitian := hρ.1.isHermitian
  have hupper : D5.S3.Quantum.Information.CoherenceVectorSpectrumProductBound.IsMajorizationUpperBound ρ ν :=
    hν.1
  have hbound :=
    D5.S3.Quantum.Information.CoherenceVectorSpectrumProductBound.result d hd' ρ hρ ν hupper
  simpa only [D5.S3.Quantum.Information.CoherenceVectorSpectrumProductBound.maxEigenvalue,
    dite_eq_left hHerm, AlvarezLosadaPortesiBosyk.largestEigenvalue,
    D5.S3.Quantum.Measurement.AdvantageQuantumNonSimulability.aqGreatestEigenvalue] using hbound
