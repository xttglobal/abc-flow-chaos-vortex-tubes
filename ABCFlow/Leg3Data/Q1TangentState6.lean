/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-10737 : ℚ) / 288230376151711744, (21475 : ℚ) / 576460752303423488⟩, ⟨(-33707 : ℚ) / 1152921504606846976, (16853 : ℚ) / 576460752303423488⟩, ⟨(-9075 : ℚ) / 288230376151711744, (36299 : ℚ) / 1152921504606846976⟩], ![⟨(-5677595 : ℚ) / 576460752303423488, (1419399 : ℚ) / 144115188075855872⟩, ⟨(-8961849 : ℚ) / 1152921504606846976, (4480925 : ℚ) / 576460752303423488⟩, ⟨(-9663617 : ℚ) / 1152921504606846976, (9663619 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state6, box6⟩

end ABCFlow.Leg3Tangent.Q1
