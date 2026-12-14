/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIRawHigherPacket
import ABCFlow.KAMSelectedHigherOnly

/-! Reduce the original core-II twist to nominal framed jets and finite gates.
The selected linear/multiplier bounds and compact flux are proved inputs.
The new packet's higher inclusions and numerator sign remain explicit. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreIINominalTwist

open OrientedEllipticBasis NormalForm CanonicalPacketBounds

theorem actual_twist_ne_zero {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000))
    (hS : AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox)
    (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    (Znom : SourceJet3Box)
    (hNominal : Znom.Mem KAMCoreIIC0.Family.state199.remainderFrame
      (SourceJet3.actual (KAMCoreIIC0.Family.centerTime : ℝ)
        (Real.pi • chart .ii m) (e₁ .ii) (e₂ .ii)))
    (P : Packet) (hAeq : P.A = SelectedNumerator.P.A)
    (hH : ∀ j i, (CoreIIRawHigherPacket.hessians Znom j i).Included (P.H j i))
    (hK : ∀ j i, (CoreIIRawHigherPacket.cubics Znom j i).Included (P.K j i))
    (I : RationalInterval)
    (hI : (SharedNumeratorCore.evaluate (SharedNumeratorCore.mkContext .ii CompactFlux.boxes)
      P SelectedNumerator.Z).numerator.Included I)
    (hsign : 0 < I.lo ∨ I.hi < 0)
    (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hn : ‖z‖ = 1) (hs : 0 < sigma N.areaDerivativeMatrix z) :
    twistExpression z (N.normalizedCoefficients z) ≠ 0 := by
  obtain ⟨hA,hZ⟩ := SelectedLinear.selected_data N hm hT hS
  have hAP : ∀ j, FluxJetBounds.Mem (N.rawColumn j) (P.A j) := by
    rw [hAeq]
    exact hA
  have hP := CoreIIRawHigherPacket.packet_mem hm hT N hJ hclose Znom hNominal P hAP hH hK
  apply SharedNumeratorCore.actual_twist_ne_zero N hm hS.return_analytic
    (CompactFlux.values_mem hm) hP (hZ z he hn hs) hI hsign hS.area_det he hs hn
  intro j
  exact matrix_denominator_ne_zero core_ii_gap_gate N.areaDerivativeMatrix
    hS.area_det hS.trace_mem z he j

end ABCFlow.KAM.CoreIINominalTwist

