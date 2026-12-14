/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-15857643 : ℚ) / 1152921504606846976, (15857647 : ℚ) / 1152921504606846976⟩, ⟨(-767341 : ℚ) / 144115188075855872, (3069361 : ℚ) / 576460752303423488⟩, ⟨(-2434095 : ℚ) / 1152921504606846976, (2434093 : ℚ) / 1152921504606846976⟩], ![⟨(-1566298349 : ℚ) / 576460752303423488, (1566298353 : ℚ) / 576460752303423488⟩, ⟨(-977610733 : ℚ) / 1152921504606846976, (122201341 : ℚ) / 144115188075855872⟩, ⟨(-122369691 : ℚ) / 576460752303423488, (61184845 : ℚ) / 288230376151711744⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state36, box36⟩

end ABCFlow.Leg4Tangent.Q2
