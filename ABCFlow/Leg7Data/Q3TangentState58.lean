/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-441614679 : ℚ) / 144115188075855872, (1766458483 : ℚ) / 576460752303423488⟩, ⟨(-770447349 : ℚ) / 576460752303423488, (770447347 : ℚ) / 576460752303423488⟩, ⟨(-1289088225 : ℚ) / 1152921504606846976, (1289088225 : ℚ) / 1152921504606846976⟩], ![⟨(-144441928047 : ℚ) / 1152921504606846976, (144441929703 : ℚ) / 1152921504606846976⟩, ⟨(-8031607283 : ℚ) / 576460752303423488, (16063214573 : ℚ) / 1152921504606846976⟩, ⟨(-6428196661 : ℚ) / 576460752303423488, (12856393323 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state58, box58⟩

end ABCFlow.Leg7Tangent.Q3
