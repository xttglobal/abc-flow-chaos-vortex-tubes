/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-667979305571 : ℚ) / 576460752303423488, (1335958609091 : ℚ) / 1152921504606846976⟩, ⟨(-508507470843 : ℚ) / 576460752303423488, (254253735417 : ℚ) / 288230376151711744⟩, ⟨(-576864545345 : ℚ) / 1152921504606846976, (288432272663 : ℚ) / 576460752303423488⟩], ![⟨(-8742681748397 : ℚ) / 1152921504606846976, (2185670437151 : ℚ) / 288230376151711744⟩, ⟨(-3201745525535 : ℚ) / 576460752303423488, (6403491051083 : ℚ) / 1152921504606846976⟩, ⟨(-1782611749377 : ℚ) / 576460752303423488, (3565223498769 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state117, box117⟩

end ABCFlow.Leg7Tangent.Q1
