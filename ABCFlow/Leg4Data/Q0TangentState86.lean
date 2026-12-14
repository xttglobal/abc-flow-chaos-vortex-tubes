/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-25342788695 : ℚ) / 144115188075855872, (101371154215 : ℚ) / 576460752303423488⟩, ⟨(-18016649313 : ℚ) / 288230376151711744, (36033298619 : ℚ) / 576460752303423488⟩, ⟨(-65662840923 : ℚ) / 1152921504606846976, (65662840935 : ℚ) / 1152921504606846976⟩], ![⟨(-870679798971 : ℚ) / 576460752303423488, (1741359597381 : ℚ) / 1152921504606846976⟩, ⟨(-587255262721 : ℚ) / 1152921504606846976, (18351726961 : ℚ) / 36028797018963968⟩, ⟨(-133640557261 : ℚ) / 288230376151711744, (534562229005 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state86, box86⟩

end ABCFlow.Leg4Tangent.Q0
