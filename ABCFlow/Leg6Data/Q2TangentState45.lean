/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-104915003 : ℚ) / 576460752303423488, (52457501 : ℚ) / 288230376151711744⟩, ⟨(-56465759 : ℚ) / 1152921504606846976, (28232877 : ℚ) / 576460752303423488⟩, ⟨(-110866851 : ℚ) / 1152921504606846976, (55433421 : ℚ) / 576460752303423488⟩], ![⟨(-3124063439 : ℚ) / 576460752303423488, (195253965 : ℚ) / 36028797018963968⟩, ⟨(-1696802959 : ℚ) / 1152921504606846976, (424200739 : ℚ) / 288230376151711744⟩, ⟨(-53786811 : ℚ) / 18014398509481984, (3442355899 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state45, box45⟩

end ABCFlow.Leg6Tangent.Q2
