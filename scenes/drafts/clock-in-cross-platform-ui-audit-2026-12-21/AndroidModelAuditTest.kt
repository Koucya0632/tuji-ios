package app.tuji.android.core.scenes
import java.io.File
import kotlinx.serialization.json.*
import org.junit.Assert.*
import org.junit.Test

class TemporaryClockInAuditTest {
 @Test fun sourceDerivedGateAndReview() {
  val raw=File(requireNotNull(System.getenv("TUJI_AUDIT_FIXTURE"))).readText()
  assertThrows(Exception::class.java) { SceneFixture.scene(raw) }
  val root=Json.parseToJsonElement(raw).jsonObject
  val questions=root.getValue("questions").jsonArray
  fun missing(qs: JsonArray)=qs.filter { "wordIds" !in it.jsonObject }.map { it.jsonObject.getValue("id").jsonPrimitive.content }.toSet()
  val expected=setOf("au-first-shift.break", "au-first-shift.closing", "au-first-shift.help")
  assertEquals(expected, missing(questions))
  val negative=JsonArray(questions.map { e -> val q=e.jsonObject; if(q.getValue("id").jsonPrimitive.content=="au-first-shift.clock-in") JsonObject(q-"wordIds") else q })
  assertNotEquals(expected, missing(negative))
  val filled=JsonArray(questions.map { e -> val q=e.jsonObject; if ("wordIds" in q) q else JsonObject(q + ("wordIds" to JsonArray(emptyList()))) })
  val restored=JsonObject(root + ("questions" to JsonArray(filled.map { e -> val q=e.jsonObject; if(q.getValue("id").jsonPrimitive.content in expected) JsonObject(q-"wordIds") else q })))
  assertEquals(root, restored)
  val patched=JsonObject(root + ("questions" to filled)).toString()
  val scene=SceneFixture.scene(patched); val q=scene.questions.first { it.id.raw=="au-first-shift.clock-in" }
  assertEquals(ScreenMock.Interaction.ContextOnly,q.phrasings[0].screen?.interaction)
  assertNull(q.phrasings[1].screen);assertNull(q.phrasings[2].screen)
  assertEquals(q.goal,q.beforeQuestion);assertTrue(q.hasProtectedPreview);assertTrue(q.publicWordIds.isEmpty())
  assertEquals("Tap Clock in on the app when you start.",q.phrasings[0].spoken?.text);assertNotNull(q.response.action)
  val directory=kotlin.io.path.createTempDirectory().toFile()
  try {
  val store=SceneProgressStore(directory);store.use("audit")
  val session=ScenePracticeSession(scene,store)
  val token=session.currentAttempt
  assertEquals(q.id,session.currentQuestion?.id);session.answer(token,"a"); assertTrue((session.phase.value as ScenePracticeSession.Phase.Practising).question is ScenePracticeSession.QuestionPhase.Presenting)
  assertTrue(session.confirmBeforeQuestion(token));session.answer(token,"b")
  assertTrue((session.phase.value as ScenePracticeSession.Phase.Practising).question is ScenePracticeSession.QuestionPhase.AnsweredWrong)
  session.answer(token,"a");assertTrue((session.phase.value as ScenePracticeSession.Phase.Practising).question is ScenePracticeSession.QuestionPhase.Revealed)
  } finally { check(directory.deleteRecursively()) }
 }
}
