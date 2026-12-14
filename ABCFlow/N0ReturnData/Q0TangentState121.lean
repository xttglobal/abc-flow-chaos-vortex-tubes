/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-2692812980467 : ℚ) / 1152921504606846976, (1346406490229 : ℚ) / 576460752303423488⟩, ⟨(-993570139447 : ℚ) / 1152921504606846976, (993570139421 : ℚ) / 1152921504606846976⟩, ⟨(-338519742211 : ℚ) / 1152921504606846976, (338519742197 : ℚ) / 1152921504606846976⟩], ![⟨(-4368349218829 : ℚ) / 288230376151711744, (17473396875529 : ℚ) / 1152921504606846976⟩, ⟨(-6318860221601 : ℚ) / 1152921504606846976, (6318860221631 : ℚ) / 1152921504606846976⟩, ⟨(-264825916173 : ℚ) / 144115188075855872, (2118607329397 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state121, box121⟩

end ABCFlow.N0ReturnTangent.Q0
