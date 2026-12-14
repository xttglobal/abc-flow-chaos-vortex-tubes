/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-25553153631 : ℚ) / 576460752303423488, (25553153937 : ℚ) / 576460752303423488⟩, ⟨(-8197412101 : ℚ) / 288230376151711744, (16394824201 : ℚ) / 576460752303423488⟩, ⟨(-42582298313 : ℚ) / 1152921504606846976, (21291149161 : ℚ) / 576460752303423488⟩], ![⟨(-117173535951 : ℚ) / 288230376151711744, (234347071887 : ℚ) / 576460752303423488⟩, ⟨(-276669292747 : ℚ) / 1152921504606846976, (276669292751 : ℚ) / 1152921504606846976⟩, ⟨(-357659829473 : ℚ) / 1152921504606846976, (44707478683 : ℚ) / 144115188075855872⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state77, box77⟩

end ABCFlow.Leg2Tangent.Q2
