/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-798937829571 : ℚ) / 1152921504606846976, (399468913747 : ℚ) / 576460752303423488⟩, ⟨(-10298625803 : ℚ) / 288230376151711744, (5149312901 : ℚ) / 144115188075855872⟩, ⟨(-14639515353 : ℚ) / 576460752303423488, (29279030705 : ℚ) / 1152921504606846976⟩], ![⟨(-12649311553845 : ℚ) / 1152921504606846976, (6324655776649 : ℚ) / 576460752303423488⟩, ⟨(-399540366599 : ℚ) / 1152921504606846976, (399540366577 : ℚ) / 1152921504606846976⟩, ⟨(-190564470017 : ℚ) / 1152921504606846976, (744392461 : ℚ) / 4503599627370496⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state124, box124⟩

end ABCFlow.Leg6Tangent.Q3
