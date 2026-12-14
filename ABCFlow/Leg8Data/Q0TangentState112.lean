/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-441363081205 : ℚ) / 1152921504606846976, (55170385109 : ℚ) / 144115188075855872⟩, ⟨(-275169771527 : ℚ) / 576460752303423488, (550339543053 : ℚ) / 1152921504606846976⟩, ⟨(-14249940343 : ℚ) / 36028797018963968, (227999045481 : ℚ) / 576460752303423488⟩], ![⟨(-2938208282577 : ℚ) / 1152921504606846976, (2938208284385 : ℚ) / 1152921504606846976⟩, ⟨(-3324446287803 : ℚ) / 1152921504606846976, (3324446287809 : ℚ) / 1152921504606846976⟩, ⟨(-1333879171865 : ℚ) / 576460752303423488, (2667758343737 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state112, box112⟩

end ABCFlow.Leg8Tangent.Q0
