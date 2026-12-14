/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-2966671945 : ℚ) / 1152921504606846976, (2966671839 : ℚ) / 1152921504606846976⟩, ⟨(-685373095 : ℚ) / 576460752303423488, (685373097 : ℚ) / 576460752303423488⟩, ⟨(-581180699 : ℚ) / 576460752303423488, (1162361397 : ℚ) / 1152921504606846976⟩], ![⟨(-31847551429 : ℚ) / 576460752303423488, (63695102891 : ℚ) / 1152921504606846976⟩, ⟨(-682808393 : ℚ) / 36028797018963968, (10924934287 : ℚ) / 576460752303423488⟩, ⟨(-18548314731 : ℚ) / 1152921504606846976, (18548314733 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state78, box78⟩

end ABCFlow.Leg6Tangent.Q3
