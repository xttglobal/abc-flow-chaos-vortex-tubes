/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-639564155289 : ℚ) / 1152921504606846976, (159891038879 : ℚ) / 288230376151711744⟩, ⟨(-41306844031 : ℚ) / 576460752303423488, (20653422015 : ℚ) / 288230376151711744⟩, ⟨(-27211747943 : ℚ) / 576460752303423488, (3401468493 : ℚ) / 72057594037927936⟩], ![⟨(-5458421757935 : ℚ) / 1152921504606846976, (2729210879229 : ℚ) / 576460752303423488⟩, ⟨(-333565862249 : ℚ) / 576460752303423488, (166782931127 : ℚ) / 288230376151711744⟩, ⟨(-435731279627 : ℚ) / 1152921504606846976, (217865639811 : ℚ) / 576460752303423488⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state95, box95⟩

end ABCFlow.Leg4Tangent.Q2
