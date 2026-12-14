/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-94248266181 : ℚ) / 288230376151711744, (376993066541 : ℚ) / 1152921504606846976⟩, ⟨(-63202230331 : ℚ) / 1152921504606846976, (7900278791 : ℚ) / 144115188075855872⟩, ⟨(-37012199829 : ℚ) / 1152921504606846976, (37012199833 : ℚ) / 1152921504606846976⟩], ![⟨(-110166543461 : ℚ) / 36028797018963968, (3525329392629 : ℚ) / 1152921504606846976⟩, ⟨(-562573337441 : ℚ) / 1152921504606846976, (281286668721 : ℚ) / 576460752303423488⟩, ⟨(-41003894729 : ℚ) / 144115188075855872, (41003894729 : ℚ) / 144115188075855872⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state91, box91⟩

end ABCFlow.Leg3Tangent.Q1
