/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State150
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box150 : Fin 2 → JetChecker.Box := ![![⟨(-2322669921965 : ℚ) / 1152921504606846976, (2322669929447 : ℚ) / 1152921504606846976⟩, ⟨(-282262969681 : ℚ) / 1152921504606846976, (282262969753 : ℚ) / 1152921504606846976⟩, ⟨(-133569065205 : ℚ) / 1152921504606846976, (8348066575 : ℚ) / 72057594037927936⟩], ![⟨(-24197769053623 : ℚ) / 1152921504606846976, (24197769058149 : ℚ) / 1152921504606846976⟩, ⟨(-910897129827 : ℚ) / 576460752303423488, (1821794259697 : ℚ) / 1152921504606846976⟩, ⟨(-412807646247 : ℚ) / 576460752303423488, (825615292495 : ℚ) / 1152921504606846976⟩]]

def state150 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state150, box150⟩

end ABCFlow.Leg6Tangent.Q2
