/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIC1.Column0.Consumer
import ABCFlow.KAMCoreIIC1.Column1.Consumer
import ABCFlow.KAMCoreIIReturnTrace
set_option autoImplicit false
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIIC1
open Set KAM
open KAMCoreIIC0

def traceBox : RationalInterval := ⟨98/100,126/100⟩
def expressionBox : RationalInterval :=
  ((Column0.paddedBox 1).neg.add (Column1.paddedBox 2)).add
    ((((Family.fieldBox 1).mul (rationalRowBox Family.eventRow Column0.paddedBox)).add
      (((Family.fieldBox 2).mul (rationalRowBox Family.eventRow Column1.paddedBox)).neg)).dividePositive
        Family.speedBox)
theorem scalar_gate : expressionBox.Included traceBox ∧ -2<traceBox.lo ∧ traceBox.hi<2 := by
  decide +kernel

theorem trace_expression_mem (v : Plane) (hv : v ∈ PlanarLoop.cube (Fin 2)) (t : ℝ)
    (ht : t ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta)) :
    coreIITraceExpression (field (coverFlow t (coreIIStart v)))
      (flowDerivative t (coreIIStart v) (e₁ .ii))
      (flowDerivative t (coreIIStart v) (e₂ .ii)) ∈ traceBox := by
  have hU := Column0.padded_mem v hv t ht
  have hV := Column1.padded_mem v hv t ht
  have hF := Family.field_mem v hv t ht
  have hEU := rationalRowBox_mem Family.eventRow hU
  have hEV := rationalRowBox_mem Family.eventRow hV
  have hN := RationalInterval.add_mem (RationalInterval.mul_mem (hF 1) hEU)
    (RationalInterval.neg_mem (RationalInterval.mul_mem (hF 2) hEV))
  have hQ := RationalInterval.dividePositive_mem (by decide +kernel : 0 < Family.speedBox.lo)
    hN (Family.speed_mem v hv t ht)
  have h := RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.neg_mem (hU 1)) (hV 2)) hQ
  apply RationalInterval.mem_of_included scalar_gate.1
  simpa only [expressionBox,coreIITraceExpression,Family.event_eq,sub_eq_add_neg] using h

end ABCFlow.KAMCoreIIC1
