/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicObservable8
import ABCFlow.FramedCubicObservableTrace
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIICubicInitial
open FramedCubicObservable
def bound_k000 : RationalInterval := ⟨(-125612527881057313122415886951/1267650600228229401496703205376),(-125612501689123346637226107445/1267650600228229401496703205376)⟩
theorem gate_k000 : (FrameJetLinearCarry.linearBox KAMCoreIIJetStep8.input.k000
    (fun j => RationalInterval.point (∑ i, KAMCoreIICubicObservable8.prior_k000 i *
      KAMCoreIIC0.Family.state8.remainderFrame j i))).Included bound_k000 := by decide +kernel
def bound_k001 : RationalInterval := ⟨(-2327383574821593526247420178095/1267650600228229401496703205376),(-2327383337014766326962749565063/1267650600228229401496703205376)⟩
theorem gate_k001 : (FrameJetLinearCarry.linearBox KAMCoreIIJetStep8.input.k001
    (fun j => RationalInterval.point (∑ i, KAMCoreIICubicObservable8.prior_k001 i *
      KAMCoreIIC0.Family.state8.remainderFrame j i))).Included bound_k001 := by decide +kernel
def bound_k011 : RationalInterval := ⟨(1257230565216199274151212152251/158456325028528675187087900672),(10057845329475094674154664778917/1267650600228229401496703205376)⟩
theorem gate_k011 : (FrameJetLinearCarry.linearBox KAMCoreIIJetStep8.input.k011
    (fun j => RationalInterval.point (∑ i, KAMCoreIICubicObservable8.prior_k011 i *
      KAMCoreIIC0.Family.state8.remainderFrame j i))).Included bound_k011 := by decide +kernel
def bound_k111 : RationalInterval := ⟨(-33882307915307020562015382830483/1267650600228229401496703205376),(-16941153430222768949830137206915/633825300114114700748351602688)⟩
theorem gate_k111 : (FrameJetLinearCarry.linearBox KAMCoreIIJetStep8.input.k111
    (fun j => RationalInterval.point (∑ i, KAMCoreIICubicObservable8.prior_k111 i *
      KAMCoreIIC0.Family.state8.remainderFrame j i))).Included bound_k111 := by decide +kernel
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state8.MemAt ξ (coverFlow (1/2) y) ∧
    KAMCoreIIJetStep8.input.Mem KAMCoreIIC0.Family.state8.remainderFrame (SourceJet3.actual (1/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow KAMCoreIICubicObservable8.prior_k000 (SourceJet3.actual (1/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound_k000 ∧
    rationalRow KAMCoreIICubicObservable8.prior_k001 (SourceJet3.actual (1/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound_k001 ∧
    rationalRow KAMCoreIICubicObservable8.prior_k011 (SourceJet3.actual (1/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound_k011 ∧
    rationalRow KAMCoreIICubicObservable8.prior_k111 (SourceJet3.actual (1/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound_k111 := by
  have h := KAMCoreIIJetBlockFiveSeven.actual_point_and_jets_mem hy
  obtain ⟨hu,hv,h00,h01,h11,h000,h001,h011,h111⟩ := h.2
  refine ⟨h.1,h.2,?_,?_,?_,?_⟩
  · exact RationalInterval.mem_of_included gate_k000
      (frame_mem KAMCoreIICubicObservable8.prior_k000 _ h000)
  · exact RationalInterval.mem_of_included gate_k001
      (frame_mem KAMCoreIICubicObservable8.prior_k001 _ h001)
  · exact RationalInterval.mem_of_included gate_k011
      (frame_mem KAMCoreIICubicObservable8.prior_k011 _ h011)
  · exact RationalInterval.mem_of_included gate_k111
      (frame_mem KAMCoreIICubicObservable8.prior_k111 _ h111)
end ABCFlow.KAMCoreIICubicInitial
