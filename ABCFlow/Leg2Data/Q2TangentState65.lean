/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-5235247229 : ℚ) / 576460752303423488, (2617624061 : ℚ) / 288230376151711744⟩, ⟨(-2494339791 : ℚ) / 288230376151711744, (9977359165 : ℚ) / 1152921504606846976⟩, ⟨(-1090768643 : ℚ) / 144115188075855872, (8726149147 : ℚ) / 1152921504606846976⟩], ![⟨(-202284643569 : ℚ) / 1152921504606846976, (202284643487 : ℚ) / 1152921504606846976⟩, ⟨(-10951627455 : ℚ) / 144115188075855872, (87613019639 : ℚ) / 1152921504606846976⟩, ⟨(-76231350557 : ℚ) / 1152921504606846976, (76231350553 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state65, box65⟩

end ABCFlow.Leg2Tangent.Q2
