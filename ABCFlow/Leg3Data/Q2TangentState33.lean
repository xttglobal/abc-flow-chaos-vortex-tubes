/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-8188681 : ℚ) / 1152921504606846976, (4094323 : ℚ) / 576460752303423488⟩, ⟨(-541167 : ℚ) / 144115188075855872, (4329313 : ℚ) / 1152921504606846976⟩, ⟨(-671125 : ℚ) / 576460752303423488, (1342249 : ℚ) / 1152921504606846976⟩], ![⟨(-858390675 : ℚ) / 576460752303423488, (107298835 : ℚ) / 72057594037927936⟩, ⟨(-403960527 : ℚ) / 576460752303423488, (807921049 : ℚ) / 1152921504606846976⟩, ⟨(-85868349 : ℚ) / 576460752303423488, (42934175 : ℚ) / 288230376151711744⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state33, box33⟩

end ABCFlow.Leg3Tangent.Q2
