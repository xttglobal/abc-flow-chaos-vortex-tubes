/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-814355790967 : ℚ) / 288230376151711744, (25448618449 : ℚ) / 9007199254740992⟩, ⟨(-1447260830177 : ℚ) / 1152921504606846976, (723630415073 : ℚ) / 576460752303423488⟩, ⟨(-69762839707 : ℚ) / 144115188075855872, (279051358819 : ℚ) / 576460752303423488⟩], ![⟨(-10428857703211 : ℚ) / 576460752303423488, (20857715406643 : ℚ) / 1152921504606846976⟩, ⟨(-9079406708129 : ℚ) / 1152921504606846976, (9079406708151 : ℚ) / 1152921504606846976⟩, ⟨(-1723391977491 : ℚ) / 576460752303423488, (1723391977499 : ℚ) / 576460752303423488⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state121, box121⟩

end ABCFlow.Leg7Tangent.Q1
