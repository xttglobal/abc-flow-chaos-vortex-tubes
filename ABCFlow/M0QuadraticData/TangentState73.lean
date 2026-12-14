/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State73
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-109402623377 : ℚ) / 1152921504606846976, (109402622349 : ℚ) / 1152921504606846976⟩, ⟨(-56954241221 : ℚ) / 576460752303423488, (113908482437 : ℚ) / 1152921504606846976⟩, ⟨(-13034018841 : ℚ) / 144115188075855872, (52136075367 : ℚ) / 576460752303423488⟩], ![⟨(-2538853197359 : ℚ) / 1152921504606846976, (317356649461 : ℚ) / 144115188075855872⟩, ⟨(-967009602041 : ℚ) / 1152921504606846976, (120876200255 : ℚ) / 144115188075855872⟩, ⟨(-6835224805 : ℚ) / 9007199254740992, (109363596879 : ℚ) / 144115188075855872⟩]]

def state73 : QuadraticTangentState := ⟨M0QuadraticTrace.state73, box73⟩

end ABCFlow.M0QuadraticTangentTrace
