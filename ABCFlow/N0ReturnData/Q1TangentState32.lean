/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-7360397 : ℚ) / 1152921504606846976, (7360409 : ℚ) / 1152921504606846976⟩, ⟨(-4334029 : ℚ) / 1152921504606846976, (4334043 : ℚ) / 1152921504606846976⟩, ⟨(-1243515 : ℚ) / 1152921504606846976, (621757 : ℚ) / 576460752303423488⟩], ![⟨(-692472487 : ℚ) / 576460752303423488, (692472495 : ℚ) / 576460752303423488⟩, ⟨(-371851525 : ℚ) / 576460752303423488, (92962883 : ℚ) / 144115188075855872⟩, ⟨(-150871081 : ℚ) / 1152921504606846976, (150871081 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state32, box32⟩

end ABCFlow.N0ReturnTangent.Q1
