/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-118489307 : ℚ) / 288230376151711744, (473957277 : ℚ) / 1152921504606846976⟩, ⟨(-109743871 : ℚ) / 1152921504606846976, (109743867 : ℚ) / 1152921504606846976⟩, ⟨(-2982125 : ℚ) / 36028797018963968, (2982125 : ℚ) / 36028797018963968⟩], ![⟨(-36157303743 : ℚ) / 1152921504606846976, (36157304075 : ℚ) / 1152921504606846976⟩, ⟨(-2236898087 : ℚ) / 1152921504606846976, (559224523 : ℚ) / 288230376151711744⟩, ⟨(-704073183 : ℚ) / 576460752303423488, (704073183 : ℚ) / 576460752303423488⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state50, box50⟩

end ABCFlow.Leg8Tangent.Q1
