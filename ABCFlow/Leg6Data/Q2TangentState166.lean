/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State166
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box166 : Fin 2 → JetChecker.Box := ![![⟨(-604417021663 : ℚ) / 288230376151711744, (604417023383 : ℚ) / 288230376151711744⟩, ⟨(-1015512569199 : ℚ) / 1152921504606846976, (1015512569277 : ℚ) / 1152921504606846976⟩, ⟨(-110643040455 : ℚ) / 288230376151711744, (221286080905 : ℚ) / 576460752303423488⟩], ![⟨(-11816871894325 : ℚ) / 576460752303423488, (23633743792815 : ℚ) / 1152921504606846976⟩, ⟨(-2732584134323 : ℚ) / 576460752303423488, (5465168268699 : ℚ) / 1152921504606846976⟩, ⟨(-1097239346989 : ℚ) / 576460752303423488, (2194478693977 : ℚ) / 1152921504606846976⟩]]

def state166 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state166, box166⟩

end ABCFlow.Leg6Tangent.Q2
