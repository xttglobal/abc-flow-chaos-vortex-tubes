/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-9485297299 : ℚ) / 1152921504606846976, (9485293889 : ℚ) / 1152921504606846976⟩, ⟨(-209964641 : ℚ) / 36028797018963968, (839858563 : ℚ) / 144115188075855872⟩, ⟨(-7098500815 : ℚ) / 1152921504606846976, (7098500815 : ℚ) / 1152921504606846976⟩], ![⟨(-236756103705 : ℚ) / 1152921504606846976, (236756105943 : ℚ) / 1152921504606846976⟩, ⟨(-30396215311 : ℚ) / 576460752303423488, (60792430623 : ℚ) / 1152921504606846976⟩, ⟨(-7953871859 : ℚ) / 144115188075855872, (7953871859 : ℚ) / 144115188075855872⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state64, box64⟩

end ABCFlow.Leg4Tangent.Q3
