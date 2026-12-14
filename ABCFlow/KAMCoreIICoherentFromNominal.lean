/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIINominalTwist
import ABCFlow.KAMCoherentNonzeroModel

/-! One certified core-II witness with a coherent nonzero-twist model,
conditional only on uniform nominal jets and explicit fresh finite gates.
The selected core, return neighborhood and radial model are each chosen once. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM

theorem core_ii_coherent_of_nominal
    (Znom : SourceJet3Box)
    (hNominal : ∀ m ∈ recordedFixedBox .ii,
      Znom.Mem KAMCoreIIC0.Family.state199.remainderFrame
        (SourceJet3.actual (KAMCoreIIC0.Family.centerTime : ℝ)
          (Real.pi • chart .ii m) (e₁ .ii) (e₂ .ii)))
    (P : CanonicalPacketBounds.Packet) (hAeq : P.A = SelectedNumerator.P.A)
    (hH : ∀ j i, (CoreIIRawHigherPacket.hessians Znom j i).Included (P.H j i))
    (hK : ∀ j i, (CoreIIRawHigherPacket.cubics Znom j i).Included (P.K j i))
    (I : RationalInterval)
    (hI : (SharedNumeratorCore.evaluate (SharedNumeratorCore.mkContext .ii CompactFlux.boxes)
      P SelectedNumerator.Z).numerator.Included I)
    (hsign : 0 < I.lo ∨ I.hi < 0) :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0 < T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        Nonempty (LocalDiscReturnNeighborhood N) ∧ CoherentNonzeroModel N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad,hSec,hDisc⟩ :=
    core_ii_disc_return_exists
  refine ⟨m,hm,T,hT,hp,hclose,N,hDisc,?_⟩
  apply coherentNonzeroModel_of_radial N (recordedFixedBox_subset_fluxBox .ii hm) hRad
  intro z he hn hs
  exact CoreIINominalTwist.actual_twist_ne_zero N hm hT hS hJ hclose
    Znom (hNominal m hm) P hAeq hH hK I hI hsign z he hn hs

end ABCFlow.KAM

