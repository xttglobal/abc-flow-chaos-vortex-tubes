/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-210147288483 : ℚ) / 576460752303423488, (26268411013 : ℚ) / 72057594037927936⟩, ⟨(-15890497763 : ℚ) / 288230376151711744, (63561991035 : ℚ) / 1152921504606846976⟩, ⟨(-18964667901 : ℚ) / 576460752303423488, (18964667907 : ℚ) / 576460752303423488⟩], ![⟨(-1961767434963 : ℚ) / 576460752303423488, (1961767436333 : ℚ) / 576460752303423488⟩, ⟨(-563874927405 : ℚ) / 1152921504606846976, (35242182963 : ℚ) / 72057594037927936⟩, ⟨(-334501929029 : ℚ) / 1152921504606846976, (83625482257 : ℚ) / 288230376151711744⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state92, box92⟩

end ABCFlow.Leg3Tangent.Q0
