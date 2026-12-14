/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4806247 : ℚ) / 1152921504606846976, (4806203 : ℚ) / 1152921504606846976⟩, ⟨(-427333 : ℚ) / 144115188075855872, (3418627 : ℚ) / 1152921504606846976⟩, ⟨(-843699 : ℚ) / 1152921504606846976, (843699 : ℚ) / 1152921504606846976⟩], ![⟨(-952766203 : ℚ) / 1152921504606846976, (3721743 : ℚ) / 4503599627370496⟩, ⟨(-324788723 : ℚ) / 576460752303423488, (81197181 : ℚ) / 144115188075855872⟩, ⟨(-15766389 : ℚ) / 144115188075855872, (126131111 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state30, box30⟩

end ABCFlow.Leg7Tangent.Q1
