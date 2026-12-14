/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-9891243 : ℚ) / 144115188075855872, (79130155 : ℚ) / 1152921504606846976⟩, ⟨(-20683721 : ℚ) / 1152921504606846976, (10341875 : ℚ) / 576460752303423488⟩, ⟨(-12264239 : ℚ) / 1152921504606846976, (6132119 : ℚ) / 576460752303423488⟩], ![⟨(-4843037857 : ℚ) / 576460752303423488, (2421518983 : ℚ) / 288230376151711744⟩, ⟨(-1551694005 : ℚ) / 1152921504606846976, (1551694031 : ℚ) / 1152921504606846976⟩, ⟨(-138659581 : ℚ) / 288230376151711744, (138659581 : ℚ) / 288230376151711744⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state42, box42⟩

end ABCFlow.Leg7Tangent.Q2
