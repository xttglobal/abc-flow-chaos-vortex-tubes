/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-71191 : ℚ) / 288230376151711744, (284765 : ℚ) / 1152921504606846976⟩, ⟨(-198525 : ℚ) / 1152921504606846976, (198523 : ℚ) / 1152921504606846976⟩, ⟨(-100437 : ℚ) / 1152921504606846976, (25109 : ℚ) / 288230376151711744⟩], ![⟨(-71907939 : ℚ) / 1152921504606846976, (71907935 : ℚ) / 1152921504606846976⟩, ⟨(-6283015 : ℚ) / 144115188075855872, (25132059 : ℚ) / 576460752303423488⟩, ⟨(-25482515 : ℚ) / 1152921504606846976, (25482515 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state14, box14⟩

end ABCFlow.Leg2Tangent.Q1
