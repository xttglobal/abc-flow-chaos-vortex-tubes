/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-4614470483 : ℚ) / 72057594037927936, (36915763485 : ℚ) / 576460752303423488⟩, ⟨(-16308420541 : ℚ) / 576460752303423488, (2038552567 : ℚ) / 72057594037927936⟩, ⟨(-25787533569 : ℚ) / 576460752303423488, (25787533571 : ℚ) / 576460752303423488⟩], ![⟨(-352518470637 : ℚ) / 576460752303423488, (705036941353 : ℚ) / 1152921504606846976⟩, ⟨(-292894028721 : ℚ) / 1152921504606846976, (36611753589 : ℚ) / 144115188075855872⟩, ⟨(-230973503577 : ℚ) / 576460752303423488, (230973503579 : ℚ) / 576460752303423488⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state80, box80⟩

end ABCFlow.Leg3Tangent.Q2
