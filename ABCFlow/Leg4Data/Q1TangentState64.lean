/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-294435183 : ℚ) / 36028797018963968, (9421929107 : ℚ) / 1152921504606846976⟩, ⟨(-3341453231 : ℚ) / 576460752303423488, (3341453235 : ℚ) / 576460752303423488⟩, ⟨(-3524229695 : ℚ) / 576460752303423488, (3524229695 : ℚ) / 576460752303423488⟩], ![⟨(-58832523781 : ℚ) / 288230376151711744, (235330090969 : ℚ) / 1152921504606846976⟩, ⟨(-30147179623 : ℚ) / 576460752303423488, (60294359239 : ℚ) / 1152921504606846976⟩, ⟨(-3937605085 : ℚ) / 72057594037927936, (63001681359 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state64, box64⟩

end ABCFlow.Leg4Tangent.Q1
