/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1589039512273 : ℚ) / 1152921504606846976, (397259877823 : ℚ) / 288230376151711744⟩, ⟨(-987720586981 : ℚ) / 1152921504606846976, (493860293491 : ℚ) / 576460752303423488⟩, ⟨(-188599287213 : ℚ) / 576460752303423488, (377198574421 : ℚ) / 1152921504606846976⟩], ![⟨(-5210340636367 : ℚ) / 576460752303423488, (5210340636557 : ℚ) / 576460752303423488⟩, ⟨(-6311922140017 : ℚ) / 1152921504606846976, (6311922140007 : ℚ) / 1152921504606846976⟩, ⟨(-2370013118077 : ℚ) / 1152921504606846976, (296251639759 : ℚ) / 144115188075855872⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state118, box118⟩

end ABCFlow.N0ReturnTangent.Q2
