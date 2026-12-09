-- trureturing-ref: 150fa8326d7ceb83d193426db10090878718f520
import Target
import D5.S3.Quantum.Measurements.DetectorSensorStrictAveragingRefutation

open scoped BigOperators Matrix
open D5.S3.Quantum.Measurements

private theorem detectorSensorError_eq {n : ℕ} (θ : ℝ)
    (ψ : DetectorSensorWord n → ℂ) :
    detectorSensorError θ ψ = DetectorSensorStrictAveragingRefutation.errorProb θ ψ := by
  unfold detectorSensorError DetectorSensorStrictAveragingRefutation.errorProb
    DetectorSensorStrictAveragingRefutation.optSuccess
  apply congrArg (fun success : ℝ => 1 - success)
  unfold iSup
  apply congrArg sSup
  ext success
  constructor
  · rintro ⟨M, rfl⟩
    exact ⟨⟨M.val, M.property.1, M.property.2⟩, rfl⟩
  · rintro ⟨M, rfl⟩
    exact ⟨⟨M.effect, M.positive, M.complete⟩, rfl⟩

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  apply DetectorSensorStrictAveragingRefutation.result
  intro n θ hθ₀ hθπ ψ ψ' hψ hψ' hdiff heq
  by_cases hn : 0 < n
  · have heq' : detectorSensorError θ ψ = detectorSensorError θ ψ' := by
      simpa only [detectorSensorError_eq] using heq
    have improvement := conjecture n hn θ hθ₀ hθπ ψ ψ' hψ hψ' hdiff heq'
    calc
      _ = detectorSensorError θ (detectorSensorAverage ψ ψ') :=
        (detectorSensorError_eq θ _).symm
      _ < detectorSensorError θ ψ' := improvement
      _ = _ := detectorSensorError_eq θ _
  · have hzero : n = 0 := Nat.eq_zero_of_not_pos hn
    subst n
    obtain ⟨x, hx⟩ := hdiff
    have huniv : (Finset.univ : Finset (DetectorSensorWord 0)) = {x} := by
      apply Finset.ext
      intro y
      exact ⟨fun _ => Finset.mem_singleton.mpr (funext fun i => Fin.elim0 i),
        fun _ => Finset.mem_univ y⟩
    simp only [huniv, Finset.sum_singleton] at hψ hψ'
    exact (hx (hψ.trans hψ'.symm)).elim
