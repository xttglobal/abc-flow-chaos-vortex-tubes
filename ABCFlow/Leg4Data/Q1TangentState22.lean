/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-789119 : ℚ) / 1152921504606846976, (789119 : ℚ) / 1152921504606846976⟩, ⟨(-319977 : ℚ) / 576460752303423488, (19999 : ℚ) / 36028797018963968⟩, ⟨(-62991 : ℚ) / 576460752303423488, (125983 : ℚ) / 1152921504606846976⟩], ![⟨(-220633077 : ℚ) / 1152921504606846976, (220633073 : ℚ) / 1152921504606846976⟩, ⟨(-179108103 : ℚ) / 1152921504606846976, (179108087 : ℚ) / 1152921504606846976⟩, ⟨(-2057131 : ℚ) / 72057594037927936, (32914095 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state22, box22⟩

end ABCFlow.Leg4Tangent.Q1
