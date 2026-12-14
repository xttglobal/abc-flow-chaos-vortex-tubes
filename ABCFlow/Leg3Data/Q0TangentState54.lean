/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-494244585 : ℚ) / 576460752303423488, (494244445 : ℚ) / 576460752303423488⟩, ⟨(-153388973 : ℚ) / 576460752303423488, (76694485 : ℚ) / 288230376151711744⟩, ⟨(-64551107 : ℚ) / 288230376151711744, (64551107 : ℚ) / 288230376151711744⟩], ![⟨(-69574264385 : ℚ) / 1152921504606846976, (69574265343 : ℚ) / 1152921504606846976⟩, ⟨(-1146806453 : ℚ) / 288230376151711744, (4587225825 : ℚ) / 1152921504606846976⟩, ⟨(-3369468043 : ℚ) / 1152921504606846976, (842367011 : ℚ) / 288230376151711744⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state54, box54⟩

end ABCFlow.Leg3Tangent.Q0
