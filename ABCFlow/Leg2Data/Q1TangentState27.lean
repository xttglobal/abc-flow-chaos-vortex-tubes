/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2362303 : ℚ) / 1152921504606846976, (295287 : ℚ) / 144115188075855872⟩, ⟨(-1783445 : ℚ) / 1152921504606846976, (222929 : ℚ) / 144115188075855872⟩, ⟨(-46365 : ℚ) / 144115188075855872, (370919 : ℚ) / 1152921504606846976⟩], ![⟨(-136635331 : ℚ) / 288230376151711744, (136635329 : ℚ) / 288230376151711744⟩, ⟨(-50772235 : ℚ) / 144115188075855872, (101544469 : ℚ) / 288230376151711744⟩, ⟨(-70763623 : ℚ) / 1152921504606846976, (70763621 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state27, box27⟩

end ABCFlow.Leg2Tangent.Q1
