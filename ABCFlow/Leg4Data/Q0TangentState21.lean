/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-664089 : ℚ) / 1152921504606846976, (166023 : ℚ) / 288230376151711744⟩, ⟨(-539421 : ℚ) / 1152921504606846976, (134853 : ℚ) / 288230376151711744⟩, ⟨(-110897 : ℚ) / 1152921504606846976, (55447 : ℚ) / 576460752303423488⟩], ![⟨(-23363121 : ℚ) / 144115188075855872, (186904967 : ℚ) / 1152921504606846976⟩, ⟨(-37994651 : ℚ) / 288230376151711744, (18997325 : ℚ) / 144115188075855872⟩, ⟨(-29541433 : ℚ) / 1152921504606846976, (29541433 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state21, box21⟩

end ABCFlow.Leg4Tangent.Q0
