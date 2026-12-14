/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-332806167431 : ℚ) / 1152921504606846976, (41600770679 : ℚ) / 144115188075855872⟩, ⟨(-211680570981 : ℚ) / 1152921504606846976, (211680570971 : ℚ) / 1152921504606846976⟩, ⟨(-14293688635 : ℚ) / 144115188075855872, (57174754541 : ℚ) / 576460752303423488⟩], ![⟨(-2988245690479 : ℚ) / 1152921504606846976, (1494122845347 : ℚ) / 576460752303423488⟩, ⟨(-818522442369 : ℚ) / 576460752303423488, (1637044884731 : ℚ) / 1152921504606846976⟩, ⟨(-417646486789 : ℚ) / 576460752303423488, (417646486789 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state106, box106⟩

end ABCFlow.Leg3Tangent.Q2
