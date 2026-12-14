/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-39739528291 : ℚ) / 1152921504606846976, (19869764241 : ℚ) / 576460752303423488⟩, ⟨(-4664482101 : ℚ) / 144115188075855872, (37315856823 : ℚ) / 1152921504606846976⟩, ⟨(-18169348385 : ℚ) / 576460752303423488, (567792137 : ℚ) / 18014398509481984⟩], ![⟨(-350190588785 : ℚ) / 1152921504606846976, (350190588177 : ℚ) / 1152921504606846976⟩, ⟨(-291606198935 : ℚ) / 1152921504606846976, (291606198915 : ℚ) / 1152921504606846976⟩, ⟨(-141189756559 : ℚ) / 576460752303423488, (141189756559 : ℚ) / 576460752303423488⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state75, box75⟩

end ABCFlow.N0ReturnTangent.Q3
