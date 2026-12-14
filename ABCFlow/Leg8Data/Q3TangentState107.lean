/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-437070093349 : ℚ) / 1152921504606846976, (437070093721 : ℚ) / 1152921504606846976⟩, ⟨(-39563639659 : ℚ) / 144115188075855872, (316509117291 : ℚ) / 1152921504606846976⟩, ⟨(-103093373007 : ℚ) / 576460752303423488, (12886671625 : ℚ) / 72057594037927936⟩], ![⟨(-1567151495191 : ℚ) / 576460752303423488, (1567151495497 : ℚ) / 576460752303423488⟩, ⟨(-987482146433 : ℚ) / 576460752303423488, (1974964292859 : ℚ) / 1152921504606846976⟩, ⟨(-1216202090073 : ℚ) / 1152921504606846976, (1216202090081 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state107, box107⟩

end ABCFlow.Leg8Tangent.Q3
