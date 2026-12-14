/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-39958397 : ℚ) / 576460752303423488, (79916809 : ℚ) / 1152921504606846976⟩, ⟨(-4812235 : ℚ) / 288230376151711744, (2406117 : ℚ) / 144115188075855872⟩, ⟨(-12122867 : ℚ) / 1152921504606846976, (12122867 : ℚ) / 1152921504606846976⟩], ![⟨(-4641494791 : ℚ) / 576460752303423488, (2320747419 : ℚ) / 288230376151711744⟩, ⟨(-159078459 : ℚ) / 144115188075855872, (1272627679 : ℚ) / 1152921504606846976⟩, ⟨(-235307757 : ℚ) / 576460752303423488, (58826939 : ℚ) / 144115188075855872⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state42, box42⟩

end ABCFlow.Leg8Tangent.Q1
