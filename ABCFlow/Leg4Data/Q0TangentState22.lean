/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-394577 : ℚ) / 576460752303423488, (197289 : ℚ) / 288230376151711744⟩, ⟨(-320007 : ℚ) / 576460752303423488, (160001 : ℚ) / 288230376151711744⟩, ⟨(-31493 : ℚ) / 288230376151711744, (62985 : ℚ) / 576460752303423488⟩], ![⟨(-110320193 : ℚ) / 576460752303423488, (110320193 : ℚ) / 576460752303423488⟩, ⟨(-89559909 : ℚ) / 576460752303423488, (179119815 : ℚ) / 1152921504606846976⟩, ⟨(-32906715 : ℚ) / 1152921504606846976, (32906715 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state22, box22⟩

end ABCFlow.Leg4Tangent.Q0
