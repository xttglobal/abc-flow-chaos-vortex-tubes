/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-511342840599 : ℚ) / 576460752303423488, (511342841273 : ℚ) / 576460752303423488⟩, ⟨(-125800837365 : ℚ) / 144115188075855872, (251601674729 : ℚ) / 288230376151711744⟩, ⟨(-315145796347 : ℚ) / 576460752303423488, (315145796345 : ℚ) / 576460752303423488⟩], ![⟨(-6794492481183 : ℚ) / 1152921504606846976, (6794492482587 : ℚ) / 1152921504606846976⟩, ⟨(-6362419939395 : ℚ) / 1152921504606846976, (3181209969711 : ℚ) / 576460752303423488⟩, ⟨(-1951953317945 : ℚ) / 576460752303423488, (975976658987 : ℚ) / 288230376151711744⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state116, box116⟩

end ABCFlow.Leg7Tangent.Q2
