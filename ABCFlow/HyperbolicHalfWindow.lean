/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicHalfTrace
import ABCFlow.ScaledTrigInterval
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.HyperbolicHalf
open Set HyperbolicOrbit
def finalBox : JetChecker.Box := ![⟨(-6887164210572904990792575635775192279790995900599 : ℚ) / 2923003274661805836407369665432566039311865085952, (-6887164210572305813737001683330389681644666091337 : ℚ) / 2923003274661805836407369665432566039311865085952⟩, ⟨(4670475228758713753081040858615661599702587180375 : ℚ) / 2923003274661805836407369665432566039311865085952, (4670475228759636601641581037331636908874349247145 : ℚ) / 2923003274661805836407369665432566039311865085952⟩, ⟨(9143369403242564913806009968823126973685696083283 : ℚ) / 1461501637330902918203684832716283019655932542976, (9143369403242694107519621563948359801056770083501 : ℚ) / 1461501637330902918203684832716283019655932542976⟩]
def delta : ℚ := (1 : ℚ) / 1000000000
def tightDelta : ℚ := (3444053341345032685569646497798603841661519626527246875175964771181 : ℚ) / 1483945843211496967566827290626956544748501190307896046387200000000000000000000
def eventConstant : ℚ := (-283266265358917709 : ℚ) / 1152921504606846976
def residualBox : RationalInterval := DoubletonObservable.enclosure state127 normalRow piHat
  eventConstant (fun _ => 0) sourceParameters

def coarseBox : JetChecker.Box := ![⟨(-13451492610193186601789428337089710177062749959419394867 : ℚ) / 5708990770823839524233143877797980545530986496000000000, (-13451492587356053250807402364288379591366277368580605133 : ℚ) / 5708990770823839524233143877797980545530986496000000000⟩, ⟨(9122021919751381257338728878517426306323154495607948883 : ℚ) / 5708990770823839524233143877797980545530986496000000000, (9122021942589146779228892012004641093241174464392051117 : ℚ) / 5708990770823839524233143877797980545530986496000000000⟩, ⟨(17858143359999143826453523696124525992681894617131122879 : ℚ) / 2854495385411919762116571938898990272765493248000000000, (17858143371417377699573100391319784114236984614868877121 : ℚ) / 2854495385411919762116571938898990272765493248000000000⟩]
def coarseWinding : Fin 3 → ℤ := ![-1, 0, 1]
def coarseReflect : Fin 3 → Bool := ![true, true, false]
def coarseSin : Fin 3 → ScaledInterval := ![⟨-854839648203800584141711, -854839641798055812081224⟩, ⟨1208483943025797902626269, 1208483954863882980205254⟩, ⟨-32683063375451821288926, -32683058537873939158259⟩]
def coarseCos : Fin 3 → ScaledInterval := ![⟨-854839647101515371136643, -854839642900665086075171⟩, ⟨-32683066360648075774857, -32683055555439120522573⟩, ⟨1208483948879494284911569, 1208483949010261280067753⟩]
def coarseField : JetChecker.Box := ![⟨(-65366129736099897063783 : ℚ) / 1208925819614629174706176, (-1021345532708016557513 : ℚ) / 18889465931478580854784⟩, ⟨(176822150337846850384929 : ℚ) / 604462909807314587353088, (353644307212205467986529 : ℚ) / 1208925819614629174706176⟩, ⟨(176822147962141265744813 : ℚ) / 604462909807314587353088, (353644311963217894130083 : ℚ) / 1208925819614629174706176⟩]
theorem coarse_sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (coarseBox i) (coarseWinding i) (coarseReflect i)).Included
      ((coarseSin i).toRational 1208925819614629174706176) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (coarseBox i) (coarseWinding i)
    (coarseReflect i) (coarseSin i) (by decide +kernel : 0 < 1208925819614629174706176)).mpr
  fin_cases i <;> decide +kernel
theorem coarse_cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (coarseBox i) (coarseWinding i) (coarseReflect i)).Included
      ((coarseCos i).toRational 1208925819614629174706176) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (coarseBox i) (coarseWinding i)
    (coarseReflect i) (coarseCos i) (by decide +kernel : 0 < 1208925819614629174706176)).mpr
  fin_cases i <;> decide +kernel
theorem coarse_field_mem {x : Space} (hx : ∀ i, x i ∈ coarseBox i) :
    ∀ i, field x i ∈ coarseField i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (coarse_sin_included j)
    (TrigInterval.reducedSin_mem 32 (hx j) (coarseWinding j) (coarseReflect j))
  have hc (j : Fin 3) := RationalInterval.mem_of_included (coarse_cos_included j)
    (TrigInterval.reducedCos_mem 32 (hx j) (coarseWinding j) (coarseReflect j))
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

def tightBox : JetChecker.Box := ![⟨(-33023178433470949003644199011871334677277609892019078313783211195739514573456077812319805073119101779 : ℚ) / 14015472224751413833230358967246643705817718926046055307240502190253900145518182400000000000000000000, (-33023178433337963360481155119688160604516515794036459386078131734665209713700965387680194926880898221 : ℚ) / 14015472224751413833230358967246643705817718926046055307240502190253900145518182400000000000000000000⟩, ⟨(22394403869575122225689408005062594201838797341071996780634225821935247806383843632080791545533241971 : ℚ) / 14015472224751413833230358967246643705817718926046055307240502190253900145518182400000000000000000000, (22394403869709659837345652610575264788618726537881268407838499428209496566839580367919208454466758029 : ℚ) / 14015472224751413833230358967246643705817718926046055307240502190253900145518182400000000000000000000⟩, ⟨(43841428787492519571371859234611541209006898580538901147180653283013481470416883745279048955750019423 : ℚ) / 7007736112375706916615179483623321852908859463023027653620251095126950072759091200000000000000000000, (43841428787558195368967804891878785909241216641938789639498016333505974977950937054720951044249980577 : ℚ) / 7007736112375706916615179483623321852908859463023027653620251095126950072759091200000000000000000000⟩]
def tightWinding : Fin 3 → ℤ := ![-1, 0, 1]
def tightReflect : Fin 3 → Bool := ![true, true, false]
def tightSin : Fin 3 → ScaledInterval := ![⟨-854839645008525414742828, -854839644993330984899796⟩, ⟨1208483948930637015918080, 1208483948959043871748113⟩, ⟨-32683060962329916695451, -32683060950995843882470⟩]
def tightCos : Fin 3 → ScaledInterval := ![⟨-854839645006072439817436, -854839644996108020814068⟩, ⟨-32683060971007773204967, -32683060945079423223214⟩, ⟨1208483948944724596401984, 1208483948945030973411461⟩]
def tightField : JetChecker.Box := ![⟨(-32683060966668844950209 : ℚ) / 604462909807314587353088, (-16341530474018816776421 : ℚ) / 302231454903657293676544⟩, ⟨(88411075984049795414789 : ℚ) / 302231454903657293676544, (353644303951699988511665 : ℚ) / 1208925819614629174706176⟩, ⟨(88411075981141144025161 : ℚ) / 302231454903657293676544, (353644303962935850934045 : ℚ) / 1208925819614629174706176⟩]
theorem tight_sin_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tightBox i) (tightWinding i) (tightReflect i)).Included
      ((tightSin i).toRational 1208925819614629174706176) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tightBox i) (tightWinding i)
    (tightReflect i) (tightSin i) (by decide +kernel : 0 < 1208925819614629174706176)).mpr
  fin_cases i <;> decide +kernel
theorem tight_cos_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tightBox i) (tightWinding i) (tightReflect i)).Included
      ((tightCos i).toRational 1208925819614629174706176) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tightBox i) (tightWinding i)
    (tightReflect i) (tightCos i) (by decide +kernel : 0 < 1208925819614629174706176)).mpr
  fin_cases i <;> decide +kernel
theorem tight_field_mem {x : Space} (hx : ∀ i, x i ∈ tightBox i) :
    ∀ i, field x i ∈ tightField i := by
  have hs (j : Fin 3) := RationalInterval.mem_of_included (tight_sin_included j)
    (TrigInterval.reducedSin_mem 32 (hx j) (tightWinding j) (tightReflect j))
  have hc (j : Fin 3) := RationalInterval.mem_of_included (tight_cos_included j)
    (TrigInterval.reducedCos_mem 32 (hx j) (tightWinding j) (tightReflect j))
  intro i
  fin_cases i
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 2) (hc 1))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 0) (hc 2))
  · exact RationalInterval.mem_of_included (by decide +kernel) (RationalInterval.add_mem (hs 1) (hc 0))

def speedBox : RationalInterval := rationalRowBox normalRow coarseField
def tightSpeedBox : RationalInterval := rationalRowBox normalRow tightField

theorem final_box_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) :
    ∀ i, coverFlow (centerTime : ℝ) (source u) i ∈ finalBox i := by
  intro i
  fin_cases i
  · have h := projected_mem u hu ![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1] 0 sourceParameters (parameters_mem hu)
    apply RationalInterval.mem_of_included (by decide +kernel) (I :=
      DoubletonObservable.enclosure state127 ![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1] piHat 0 (fun _ => 0) sourceParameters)
    simpa [rationalRow_apply,Fin.sum_univ_three] using h
  · have h := projected_mem u hu ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1] 0 sourceParameters (parameters_mem hu)
    apply RationalInterval.mem_of_included (by decide +kernel) (I :=
      DoubletonObservable.enclosure state127 ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1] piHat 0 (fun _ => 0) sourceParameters)
    simpa [rationalRow_apply,Fin.sum_univ_three] using h
  · have h := projected_mem u hu ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1] 0 sourceParameters (parameters_mem hu)
    apply RationalInterval.mem_of_included (by decide +kernel) (I :=
      DoubletonObservable.enclosure state127 ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1] piHat 0 (fun _ => 0) sourceParameters)
    simpa [rationalRow_apply,Fin.sum_univ_three] using h

theorem coarse_window_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)) :
    ∀ i, coverFlow t (source u) i ∈ coarseBox i := by
  have hd : |t-(centerTime : ℝ)| ≤ (delta : ℝ) := abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩
  intro i
  exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel)
    (coverFlow_time_pad_mem (source u) i hd (final_box_mem u hu i))

theorem tight_window_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : |t-(centerTime : ℝ)| ≤ (tightDelta : ℝ)) :
    ∀ i, coverFlow t (source u) i ∈ tightBox i := by
  intro i
  exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel)
    (coverFlow_time_pad_mem (source u) i ht (final_box_mem u hu i))

theorem event_constant : -(level)=Real.pi*(eventConstant : ℝ) := by
  norm_num [level,event,normalRow,target,rationalRow_apply,eventConstant,Fin.sum_univ_three,
    Matrix.cons_val_zero,Matrix.cons_val_one,Matrix.cons_val_two,
    Matrix.vecHead,Matrix.vecTail,Function.comp_apply]
  ring

theorem residual_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) :
    event (coverFlow (centerTime : ℝ) (source u))-level ∈ residualBox := by
  have h := projected_mem u hu normalRow eventConstant sourceParameters (parameters_mem hu)
  simpa only [residualBox,event,sub_eq_add_neg,event_constant] using! h

theorem speed_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)) :
    event (field (coverFlow t (source u))) ∈ speedBox :=
  rationalRowBox_mem normalRow (coarse_field_mem (coarse_window_mem u hu t ht))

theorem crossing (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) :
    ∃! t, t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta) ∧
      event (coverFlow t (source u))=level := by
  apply coverFlow_functional_centered_crossing (source u) event
    (centerTime : ℝ) (delta : ℝ) level (speedBox.lo : ℝ)
  · exact_mod_cast (show 0 ≤ delta by decide +kernel)
  · exact_mod_cast (show 0 < speedBox.lo by decide +kernel)
  · have h := TrigInterval.abs_le_magnitude (residual_mem u hu)
    exact h.trans (by exact_mod_cast (show TrigInterval.magnitude residualBox ≤ speedBox.lo*delta by decide +kernel))
  · intro t ht
    exact (speed_mem u hu t ht).1

theorem event_delta_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : event (coverFlow t (source u))=level) :
    t-(centerTime : ℝ) ∈ residualBox.neg.dividePositive speedBox := by
  have hd : (0 : ℝ) ≤ delta := by exact_mod_cast (show 0 ≤ delta by decide +kernel)
  exact coverFlow_functional_event_delta_mem (source u) event
    (show (centerTime : ℝ) ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta)
      from ⟨by linarith,by linarith⟩) ht he (residual_mem u hu)
    (fun r hr => speed_mem u hu r hr) (by decide +kernel)

theorem event_tight (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : event (coverFlow t (source u))=level) :
    |t-(centerTime : ℝ)| ≤ (tightDelta : ℝ) := by
  exact (TrigInterval.abs_le_magnitude (event_delta_mem u hu t ht he)).trans
    (by exact_mod_cast (show TrigInterval.magnitude (residualBox.neg.dividePositive speedBox) ≤ tightDelta by decide +kernel))

theorem period_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) (t : ℝ)
    (ht : t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta))
    (he : event (coverFlow t (source u))=level) :
    2*t ∈ (⟨1582797345328/100000000000,1582797345334/100000000000⟩ : RationalInterval) := by
  have h := RationalInterval.mul_mem (RationalInterval.mem_point (2 : ℚ))
    (RationalInterval.add_mem (RationalInterval.mem_point centerTime) (event_delta_mem u hu t ht he))
  have hi : ((RationalInterval.point 2).mul ((RationalInterval.point centerTime).add
      (residualBox.neg.dividePositive speedBox))).Included
      (⟨1582797345328/100000000000,1582797345334/100000000000⟩ : RationalInterval) := by decide +kernel
  convert! RationalInterval.mem_of_included hi h using 1 <;> push_cast <;> ring

end ABCFlow.HyperbolicHalf
