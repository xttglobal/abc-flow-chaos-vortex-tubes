/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-423807 : ℚ) / 1152921504606846976, (211905 : ℚ) / 576460752303423488⟩, ⟨(-320185 : ℚ) / 1152921504606846976, (320189 : ℚ) / 1152921504606846976⟩, ⟨(-98305 : ℚ) / 1152921504606846976, (3 : ℚ) / 35184372088832⟩], ![⟨(-106614867 : ℚ) / 1152921504606846976, (106614869 : ℚ) / 1152921504606846976⟩, ⟨(-80612601 : ℚ) / 1152921504606846976, (80612599 : ℚ) / 1152921504606846976⟩, ⟨(-6129441 : ℚ) / 288230376151711744, (12258883 : ℚ) / 576460752303423488⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state17, box17⟩

end ABCFlow.Leg2Tangent.Q2
