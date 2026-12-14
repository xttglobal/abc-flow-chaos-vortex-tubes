/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-198867973529 : ℚ) / 288230376151711744, (198867971939 : ℚ) / 288230376151711744⟩, ⟨(-25247691479 : ℚ) / 288230376151711744, (100990765921 : ℚ) / 1152921504606846976⟩, ⟨(-71718297771 : ℚ) / 1152921504606846976, (71718297769 : ℚ) / 1152921504606846976⟩], ![⟨(-210503650561 : ℚ) / 36028797018963968, (421007301377 : ℚ) / 72057594037927936⟩, ⟨(-767388049349 : ℚ) / 1152921504606846976, (383694024677 : ℚ) / 576460752303423488⟩, ⟨(-131676926789 : ℚ) / 288230376151711744, (263353853577 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state100, box100⟩

end ABCFlow.Leg4Tangent.Q3
