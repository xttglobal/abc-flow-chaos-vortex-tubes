/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1993340597 : ℚ) / 1152921504606846976, (1993340959 : ℚ) / 1152921504606846976⟩, ⟨(-98280927 : ℚ) / 144115188075855872, (3071279 : ℚ) / 4503599627370496⟩, ⟨(-640266445 : ℚ) / 1152921504606846976, (640266445 : ℚ) / 1152921504606846976⟩], ![⟨(-97157344983 : ℚ) / 1152921504606846976, (48578671895 : ℚ) / 576460752303423488⟩, ⟨(-2180870073 : ℚ) / 288230376151711744, (4361740141 : ℚ) / 576460752303423488⟩, ⟨(-6643706987 : ℚ) / 1152921504606846976, (6643706989 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state56, box56⟩

end ABCFlow.N0ReturnTangent.Q3
