/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-672299265 : ℚ) / 288230376151711744, (1344598475 : ℚ) / 576460752303423488⟩, ⟨(-1156329839 : ℚ) / 1152921504606846976, (1156329843 : ℚ) / 1152921504606846976⟩, ⟨(-1051334053 : ℚ) / 1152921504606846976, (262833513 : ℚ) / 288230376151711744⟩], ![⟨(-15040715121 : ℚ) / 288230376151711744, (30081430259 : ℚ) / 576460752303423488⟩, ⟨(-9216414005 : ℚ) / 576460752303423488, (2304103501 : ℚ) / 144115188075855872⟩, ⟨(-16780155619 : ℚ) / 1152921504606846976, (4195038905 : ℚ) / 288230376151711744⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state77, box77⟩

end ABCFlow.Leg6Tangent.Q3
