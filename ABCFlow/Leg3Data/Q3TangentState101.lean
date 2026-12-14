/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-525978302211 : ℚ) / 1152921504606846976, (525978303589 : ℚ) / 1152921504606846976⟩, ⟨(-14936324977 : ℚ) / 144115188075855872, (119490599829 : ℚ) / 1152921504606846976⟩, ⟨(-57866684179 : ℚ) / 1152921504606846976, (57866684171 : ℚ) / 1152921504606846976⟩], ![⟨(-2417147935377 : ℚ) / 576460752303423488, (604286983401 : ℚ) / 144115188075855872⟩, ⟨(-479603623007 : ℚ) / 576460752303423488, (59950452877 : ℚ) / 72057594037927936⟩, ⟨(-110012198507 : ℚ) / 288230376151711744, (440048794015 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state101, box101⟩

end ABCFlow.Leg3Tangent.Q3
