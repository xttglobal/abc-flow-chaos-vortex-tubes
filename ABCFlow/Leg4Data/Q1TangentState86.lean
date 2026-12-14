/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-203643659243 : ℚ) / 1152921504606846976, (203643661117 : ℚ) / 1152921504606846976⟩, ⟨(-72443558917 : ℚ) / 1152921504606846976, (72443558921 : ℚ) / 1152921504606846976⟩, ⟨(-33029336533 : ℚ) / 576460752303423488, (8257334133 : ℚ) / 144115188075855872⟩], ![⟨(-1751198898653 : ℚ) / 1152921504606846976, (1751198896285 : ℚ) / 1152921504606846976⟩, ⟨(-36949150229 : ℚ) / 72057594037927936, (591186403659 : ℚ) / 1152921504606846976⟩, ⟨(-134642158525 : ℚ) / 288230376151711744, (269284317053 : ℚ) / 576460752303423488⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state86, box86⟩

end ABCFlow.Leg4Tangent.Q1
