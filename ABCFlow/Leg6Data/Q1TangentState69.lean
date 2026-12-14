/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-1427688877 : ℚ) / 576460752303423488, (1427688861 : ℚ) / 576460752303423488⟩, ⟨(-108075057 : ℚ) / 288230376151711744, (216150113 : ℚ) / 576460752303423488⟩, ⟨(-256786941 : ℚ) / 576460752303423488, (513573875 : ℚ) / 1152921504606846976⟩], ![⟨(-40077498835 : ℚ) / 576460752303423488, (40077498755 : ℚ) / 576460752303423488⟩, ⟨(-7187204547 : ℚ) / 1152921504606846976, (7187204555 : ℚ) / 1152921504606846976⟩, ⟨(-4277333949 : ℚ) / 576460752303423488, (66833343 : ℚ) / 9007199254740992⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state69, box69⟩

end ABCFlow.Leg6Tangent.Q1
