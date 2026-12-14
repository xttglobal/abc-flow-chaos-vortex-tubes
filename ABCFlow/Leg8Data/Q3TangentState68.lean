/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-15847862549 : ℚ) / 1152921504606846976, (15847862865 : ℚ) / 1152921504606846976⟩, ⟨(-19996705273 : ℚ) / 1152921504606846976, (19996705279 : ℚ) / 1152921504606846976⟩, ⟨(-18256762055 : ℚ) / 1152921504606846976, (18256762053 : ℚ) / 1152921504606846976⟩], ![⟨(-25263385611 : ℚ) / 144115188075855872, (202107085383 : ℚ) / 1152921504606846976⟩, ⟨(-147569252339 : ℚ) / 1152921504606846976, (18446156543 : ℚ) / 144115188075855872⟩, ⟨(-133920690221 : ℚ) / 1152921504606846976, (133920690225 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state68, box68⟩

end ABCFlow.Leg8Tangent.Q3
