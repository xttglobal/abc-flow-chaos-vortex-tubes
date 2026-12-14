/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State163
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box163 : Fin 2 → JetChecker.Box := ![![⟨(-1653166977949 : ℚ) / 576460752303423488, (3306333952837 : ℚ) / 1152921504606846976⟩, ⟨(-89476230737 : ℚ) / 144115188075855872, (44738115369 : ℚ) / 72057594037927936⟩, ⟨(-317333780625 : ℚ) / 1152921504606846976, (317333780629 : ℚ) / 1152921504606846976⟩], ![⟨(-33003034272457 : ℚ) / 1152921504606846976, (33003034271771 : ℚ) / 1152921504606846976⟩, ⟨(-3950638975649 : ℚ) / 1152921504606846976, (1975319487817 : ℚ) / 576460752303423488⟩, ⟨(-1603799226205 : ℚ) / 1152921504606846976, (1603799226205 : ℚ) / 1152921504606846976⟩]]

def state163 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state163, box163⟩

end ABCFlow.Leg6Tangent.Q3
