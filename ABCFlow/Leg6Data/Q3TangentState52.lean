/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-608292861 : ℚ) / 1152921504606846976, (152073201 : ℚ) / 288230376151711744⟩, ⟨(-15937117 : ℚ) / 288230376151711744, (63748471 : ℚ) / 1152921504606846976⟩, ⟨(-126058191 : ℚ) / 1152921504606846976, (31514545 : ℚ) / 288230376151711744⟩], ![⟨(-18416322995 : ℚ) / 1152921504606846976, (9208161505 : ℚ) / 576460752303423488⟩, ⟨(-1935229917 : ℚ) / 1152921504606846976, (967614959 : ℚ) / 576460752303423488⟩, ⟨(-3896003529 : ℚ) / 1152921504606846976, (3896003533 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state52, box52⟩

end ABCFlow.Leg6Tangent.Q3
