package app.tuji.android.scenes
import androidx.compose.runtime.*
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.createComposeRule
import androidx.test.platform.app.InstrumentationRegistry
import app.tuji.android.core.design.TujiTheme
import app.tuji.android.core.model.UiLanguage
import app.tuji.android.core.scenes.*
import kotlinx.serialization.json.*
import java.io.File
import org.junit.Assert.*
import org.junit.Rule
import org.junit.Test

class TemporaryClockInUiAuditTest {
 @get:Rule val rule=createComposeRule()
 private fun runFlow(review: Int, language: UiLanguage) {
  val context=InstrumentationRegistry.getInstrumentation().targetContext
  val bytes=InstrumentationRegistry.getInstrumentation().context.assets.open("temporary-clockin-audit.json").readBytes()
  assertEquals("3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293", java.security.MessageDigest.getInstance("SHA-256").digest(bytes).joinToString("") { "%02x".format(it) })
  val root=Json.parseToJsonElement(bytes.toString(Charsets.UTF_8)).jsonObject
  val qs=root.getValue("questions").jsonArray
  fun missing(items: JsonArray)=items.filter { "wordIds" !in it.jsonObject }.map { it.jsonObject.getValue("id").jsonPrimitive.content }.toSet()
  val expected=setOf("au-first-shift.break", "au-first-shift.closing", "au-first-shift.help")
  assertEquals(expected,missing(qs))
  val negative=JsonArray(qs.map { e -> val q=e.jsonObject; if(q.getValue("id").jsonPrimitive.content=="au-first-shift.clock-in") JsonObject(q-"wordIds") else q })
  assertNotEquals(expected,missing(negative))
  val filled=JsonArray(qs.map { val q=it.jsonObject;if ("wordIds" in q) q else JsonObject(q+("wordIds" to JsonArray(emptyList()))) })
  val restored=JsonObject(root+("questions" to JsonArray(filled.map { val q=it.jsonObject;if(q.getValue("id").jsonPrimitive.content in expected) JsonObject(q-"wordIds") else q })))
  assertEquals(root,restored)
  val fixed=JsonObject(root+("questions" to filled))
  val scene=SceneCatalog.decode(SceneId("au-first-shift")){fixed.toString()}
  val store=SceneProgressStore(File(context.cacheDir,"clock-audit-${System.nanoTime()}"));store.use("test")
  if(review>0) store.update { b -> b.copy(questions=scene.questions.associate { q -> q.id to QuestionProgress(QuestionStage.AwaitingReview(LocalDay.of(2020,1,1)),if(review==2) setOf(PhrasingId("${q.id.raw}.p2")) else emptySet(), if(review==2) 1 else 0) }) }
  val session=ScenePracticeSession(scene,store)
  assertEquals("au-first-shift.clock-in",session.currentQuestion?.id?.raw)
  assertEquals("au-first-shift.clock-in.p${review+1}",session.currentStep?.phrasing?.id?.raw)
  val scenes=Scenes(context,lazy { error("no audio") },object:SceneRemote { override suspend fun index():RemoteSceneIndex=error("network"); override suspend fun file(name:String,base:String,anyNetwork:Boolean):ByteArray=error("network") },object:SceneNetwork { override val online=false;override val allowsAutoDownload=false },File(context.cacheDir,"clock-pack-${System.nanoTime()}"))
  val audio=scenes.audio(null)
  rule.setContent { TujiTheme { val phase by session.phase.collectAsState();val now=phase as? ScenePracticeSession.Phase.Practising
   if(now!=null) key(now.step) { val step=session.steps[now.step];val q=scene.questions[step.questionIndex];StagedQuestion(scenes,audio,session,scene,now.step,step,q,null,now.question,null,true,language,emptyList(),{}, {_,_,_->}, {}) }
  } }
  val pre=if(language==UiLanguage.ZhHant) "你已登入虛構 app；可選 Clock in、Roster 或 Help。" else "你已登录虚构 app；可选 Clock in、Roster 或 Help。"
  rule.onNodeWithText(pre).assertExists();rule.onNodeWithText("Clock in").assertDoesNotExist()
  rule.onNodeWithTag("scene-confirm-context").performClick()
  if(review==0) { rule.onNodeWithText("Clock in").performScrollTo().assertExists().assertHasNoClickAction();rule.onNodeWithText("Roster").assertExists();rule.onNodeWithText("Help").assertExists() } else rule.onNodeWithText("Clock in").assertDoesNotExist()
  val token=session.currentAttempt
  rule.runOnIdle { session.answer(token,"b") }
  if(review==0) rule.onNodeWithText(context.getString(app.tuji.android.R.string.scene_context_example_selected,"Clock in")).assertDoesNotExist()
  rule.runOnIdle { session.answer(token,"a") }
  if(review==0) rule.onNodeWithText(context.getString(app.tuji.android.R.string.scene_context_example_selected,"Clock in")).performScrollTo().assertExists().assertHasNoClickAction()
  val action=if(language==UiLanguage.ZhHant) "點選 Clock in。" else "点击 Clock in。"
  rule.onNodeWithText(action).performScrollTo().assertExists()
 }
 @Test fun firstTraditional()=runFlow(0,UiLanguage.ZhHant)
 @Test fun reviewSimplified()=runFlow(1,UiLanguage.ZhHans)
 @Test fun fastReviewTraditional()=runFlow(2,UiLanguage.ZhHant)
}
