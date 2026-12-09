-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.BinaryDetectionThresholdRefutation

open D5.S3.Quantum.Entanglement.BinaryDetectionThresholdRefutation

private theorem cope2021ResponseIndicator (p : Prop) (d : Decidable p) :
    @ite ℝ p d 1 0 = Set.indicator {u : Unit | p} (fun _ => (1 : ℝ)) () := by
  classical
  by_cases hp : p <;> simp [hp, Set.indicator]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  first
  | exact result
  | simpa only [wishpool_target_prop, claim, cope2021EtaStar, etaStar, cope2021IsNSBox,
      IsNSBox, cope2021Lossy, lossy, cope2021IsLocal, IsLocal, cope2021ResponseIndicator]
      using result
