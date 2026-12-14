/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State38
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-414102087 : ℚ) / 1152921504606846976, (103525509 : ℚ) / 288230376151711744⟩, ⟨(-16400579 : ℚ) / 144115188075855872, (131204617 : ℚ) / 1152921504606846976⟩, ⟨(-62620693 : ℚ) / 1152921504606846976, (62620693 : ℚ) / 1152921504606846976⟩], ![⟨(-35605436229 : ℚ) / 576460752303423488, (71210872375 : ℚ) / 1152921504606846976⟩, ⟨(-8400162599 : ℚ) / 576460752303423488, (8400162595 : ℚ) / 576460752303423488⟩, ⟨(-4964472537 : ℚ) / 1152921504606846976, (620559067 : ℚ) / 144115188075855872⟩]]

def state38 : QuadraticTangentState := ⟨M0QuadraticTrace.state38, box38⟩

end ABCFlow.M0QuadraticTangentTrace
