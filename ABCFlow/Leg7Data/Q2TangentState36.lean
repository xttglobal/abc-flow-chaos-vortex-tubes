/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-2505815 : ℚ) / 144115188075855872, (20046599 : ℚ) / 1152921504606846976⟩, ⟨(-4375681 : ℚ) / 576460752303423488, (2187849 : ℚ) / 288230376151711744⟩, ⟨(-411579 : ℚ) / 144115188075855872, (3292631 : ℚ) / 1152921504606846976⟩], ![⟨(-801702197 : ℚ) / 288230376151711744, (3206808871 : ℚ) / 1152921504606846976⟩, ⟨(-583709001 : ℚ) / 576460752303423488, (583709015 : ℚ) / 576460752303423488⟩, ⟨(-145542167 : ℚ) / 576460752303423488, (291084333 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state36, box36⟩

end ABCFlow.Leg7Tangent.Q2
