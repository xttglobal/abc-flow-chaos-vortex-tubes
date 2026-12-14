/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-46323669 : ℚ) / 576460752303423488, (92647329 : ℚ) / 1152921504606846976⟩, ⟨(-10425291 : ℚ) / 576460752303423488, (20850581 : ℚ) / 1152921504606846976⟩, ⟨(-14109271 : ℚ) / 1152921504606846976, (14109273 : ℚ) / 1152921504606846976⟩], ![⟨(-2735638679 : ℚ) / 288230376151711744, (10942554763 : ℚ) / 1152921504606846976⟩, ⟨(-160105233 : ℚ) / 144115188075855872, (1280841871 : ℚ) / 1152921504606846976⟩, ⟨(-508220807 : ℚ) / 1152921504606846976, (254110403 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state43, box43⟩

end ABCFlow.N0ReturnTangent.Q0
