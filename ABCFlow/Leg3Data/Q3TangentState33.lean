/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-8187631 : ℚ) / 1152921504606846976, (8187645 : ℚ) / 1152921504606846976⟩, ⟨(-2166305 : ℚ) / 576460752303423488, (4332619 : ℚ) / 1152921504606846976⟩, ⟨(-83929 : ℚ) / 72057594037927936, (1342865 : ℚ) / 1152921504606846976⟩], ![⟨(-429188425 : ℚ) / 288230376151711744, (1716753667 : ℚ) / 1152921504606846976⟩, ⟨(-404372859 : ℚ) / 576460752303423488, (101093211 : ℚ) / 144115188075855872⟩, ⟨(-42979113 : ℚ) / 288230376151711744, (171916453 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state33, box33⟩

end ABCFlow.Leg3Tangent.Q3
