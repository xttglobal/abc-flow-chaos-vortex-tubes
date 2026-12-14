/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-71166785707 : ℚ) / 288230376151711744, (284667141003 : ℚ) / 1152921504606846976⟩, ⟨(-38748447071 : ℚ) / 576460752303423488, (77496894139 : ℚ) / 1152921504606846976⟩, ⟨(-25913692749 : ℚ) / 576460752303423488, (6478423187 : ℚ) / 144115188075855872⟩], ![⟨(-288381525417 : ℚ) / 144115188075855872, (1153526102009 : ℚ) / 576460752303423488⟩, ⟨(-37523534643 : ℚ) / 72057594037927936, (300188277141 : ℚ) / 576460752303423488⟩, ⟨(-200545736085 : ℚ) / 576460752303423488, (200545736087 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state87, box87⟩

end ABCFlow.N0ReturnTangent.Q2
