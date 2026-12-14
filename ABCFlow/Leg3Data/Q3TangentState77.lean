/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-22980980871 : ℚ) / 576460752303423488, (5745245253 : ℚ) / 144115188075855872⟩, ⟨(-30120099465 : ℚ) / 1152921504606846976, (30120099471 : ℚ) / 1152921504606846976⟩, ⟨(-38561884187 : ℚ) / 1152921504606846976, (19280942089 : ℚ) / 576460752303423488⟩], ![⟨(-226163009301 : ℚ) / 576460752303423488, (113081504477 : ℚ) / 288230376151711744⟩, ⟨(-135762964453 : ℚ) / 576460752303423488, (67881482223 : ℚ) / 288230376151711744⟩, ⟨(-86496412227 : ℚ) / 288230376151711744, (86496412223 : ℚ) / 288230376151711744⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state77, box77⟩

end ABCFlow.Leg3Tangent.Q3
