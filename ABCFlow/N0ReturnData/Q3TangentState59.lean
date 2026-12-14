/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-4225546121 : ℚ) / 1152921504606846976, (4225546621 : ℚ) / 1152921504606846976⟩, ⟨(-2090522961 : ℚ) / 1152921504606846976, (2090522965 : ℚ) / 1152921504606846976⟩, ⟨(-984006147 : ℚ) / 576460752303423488, (1968012293 : ℚ) / 1152921504606846976⟩], ![⟨(-147880545159 : ℚ) / 1152921504606846976, (18485067939 : ℚ) / 144115188075855872⟩, ⟨(-20445783835 : ℚ) / 1152921504606846976, (1277861489 : ℚ) / 72057594037927936⟩, ⟨(-18813236477 : ℚ) / 1152921504606846976, (9406618239 : ℚ) / 576460752303423488⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state59, box59⟩

end ABCFlow.N0ReturnTangent.Q3
