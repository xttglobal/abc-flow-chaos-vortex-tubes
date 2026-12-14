/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State70
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-54818360173 : ℚ) / 576460752303423488, (13704589913 : ℚ) / 144115188075855872⟩, ⟨(-113333558443 : ℚ) / 1152921504606846976, (56666779219 : ℚ) / 576460752303423488⟩, ⟨(-51502645575 : ℚ) / 576460752303423488, (103005291155 : ℚ) / 1152921504606846976⟩], ![⟨(-80017180929 : ℚ) / 36028797018963968, (1280274894019 : ℚ) / 576460752303423488⟩, ⟨(-60215308595 : ℚ) / 72057594037927936, (481722468759 : ℚ) / 576460752303423488⟩, ⟨(-432791061865 : ℚ) / 576460752303423488, (865582123725 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨M0QuadraticTrace.state70, box70⟩

end ABCFlow.M0QuadraticTangentTrace
