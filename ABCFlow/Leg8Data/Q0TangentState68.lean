/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-15635308361 : ℚ) / 1152921504606846976, (7817653955 : ℚ) / 576460752303423488⟩, ⟨(-1237269617 : ℚ) / 72057594037927936, (9898156935 : ℚ) / 576460752303423488⟩, ⟨(-4509959781 : ℚ) / 288230376151711744, (18039839121 : ℚ) / 1152921504606846976⟩], ![⟨(-99676960747 : ℚ) / 576460752303423488, (199353924077 : ℚ) / 1152921504606846976⟩, ⟨(-18191426827 : ℚ) / 144115188075855872, (4547856707 : ℚ) / 36028797018963968⟩, ⟨(-131813207387 : ℚ) / 1152921504606846976, (131813207387 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state68, box68⟩

end ABCFlow.Leg8Tangent.Q0
