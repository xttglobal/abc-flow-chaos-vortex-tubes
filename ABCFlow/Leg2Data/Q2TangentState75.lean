/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-2187069575 : ℚ) / 72057594037927936, (17496556923 : ℚ) / 576460752303423488⟩, ⟨(-8207887871 : ℚ) / 288230376151711744, (16415775741 : ℚ) / 576460752303423488⟩, ⟨(-15989392239 : ℚ) / 576460752303423488, (7994696121 : ℚ) / 288230376151711744⟩], ![⟨(-167578457091 : ℚ) / 576460752303423488, (335156914151 : ℚ) / 1152921504606846976⟩, ⟨(-277478689403 : ℚ) / 1152921504606846976, (138739344703 : ℚ) / 576460752303423488⟩, ⟨(-67180437149 : ℚ) / 288230376151711744, (268721748591 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state75, box75⟩

end ABCFlow.Leg2Tangent.Q2
