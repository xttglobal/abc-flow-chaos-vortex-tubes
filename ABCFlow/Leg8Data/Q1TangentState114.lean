/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-642315425323 : ℚ) / 1152921504606846976, (642315425401 : ℚ) / 1152921504606846976⟩, ⟨(-93239559605 : ℚ) / 144115188075855872, (745916476843 : ℚ) / 1152921504606846976⟩, ⟨(-483701360095 : ℚ) / 1152921504606846976, (483701360107 : ℚ) / 1152921504606846976⟩], ![⟨(-4107465216165 : ℚ) / 1152921504606846976, (2053732608353 : ℚ) / 576460752303423488⟩, ⟨(-2235250449441 : ℚ) / 576460752303423488, (2235250449439 : ℚ) / 576460752303423488⟩, ⟨(-708379182143 : ℚ) / 288230376151711744, (708379182149 : ℚ) / 288230376151711744⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state114, box114⟩

end ABCFlow.Leg8Tangent.Q1
