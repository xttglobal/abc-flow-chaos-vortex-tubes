/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-713043341 : ℚ) / 1152921504606846976, (713043543 : ℚ) / 1152921504606846976⟩, ⟨(-94677093 : ℚ) / 576460752303423488, (189354197 : ℚ) / 1152921504606846976⟩, ⟨(-164994845 : ℚ) / 1152921504606846976, (164994843 : ℚ) / 1152921504606846976⟩], ![⟨(-50359215887 : ℚ) / 1152921504606846976, (25179607609 : ℚ) / 576460752303423488⟩, ⟨(-1536623777 : ℚ) / 576460752303423488, (384155943 : ℚ) / 144115188075855872⟩, ⟨(-1074959959 : ℚ) / 576460752303423488, (1074959959 : ℚ) / 576460752303423488⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state52, box52⟩

end ABCFlow.N0ReturnTangent.Q3
