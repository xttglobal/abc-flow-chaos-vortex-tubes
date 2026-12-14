/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State145
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box145 : Fin 2 → JetChecker.Box := ![![⟨(-1223029520377 : ℚ) / 1152921504606846976, (1223029523437 : ℚ) / 1152921504606846976⟩, ⟨(-269254299831 : ℚ) / 1152921504606846976, (134627149961 : ℚ) / 576460752303423488⟩, ⟨(-91081402199 : ℚ) / 576460752303423488, (182162804409 : ℚ) / 1152921504606846976⟩], ![⟨(-13102373972897 : ℚ) / 1152921504606846976, (13102373969719 : ℚ) / 1152921504606846976⟩, ⟨(-1778423327453 : ℚ) / 1152921504606846976, (55575728981 : ℚ) / 36028797018963968⟩, ⟨(-285671771257 : ℚ) / 288230376151711744, (571343542511 : ℚ) / 576460752303423488⟩]]

def state145 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state145, box145⟩

end ABCFlow.Leg6Tangent.Q1
