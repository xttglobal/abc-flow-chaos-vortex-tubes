/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-1125592975 : ℚ) / 144115188075855872, (9004742219 : ℚ) / 1152921504606846976⟩, ⟨(-5379662337 : ℚ) / 1152921504606846976, (5379662329 : ℚ) / 1152921504606846976⟩, ⟨(-3165119867 : ℚ) / 576460752303423488, (6330239731 : ℚ) / 1152921504606846976⟩], ![⟨(-12522514245 : ℚ) / 72057594037927936, (100180113705 : ℚ) / 576460752303423488⟩, ⟨(-21952351499 : ℚ) / 576460752303423488, (43904702991 : ℚ) / 1152921504606846976⟩, ⟨(-25474479985 : ℚ) / 576460752303423488, (1592154999 : ℚ) / 36028797018963968⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state62, box62⟩

end ABCFlow.Leg8Tangent.Q2
