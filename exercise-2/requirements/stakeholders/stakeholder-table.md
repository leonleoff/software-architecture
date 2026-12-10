# Stakeholders

*Task 2 – draft. Importance and influence are the team's estimates; to be
validated (Task 9).*

## Stakeholder table

| ID | Stakeholder | Description | Main concerns | Conflicts with |
|---|---|---|---|---|
| SH1 | Developer team | Team Vienna, six students who build the system and own its requirements (there is no customer). | A working prototype by January; ready-made components instead of training models; a readable, testable architecture; a fair split of work. | SH2, SH3, SH4, SH5 |
| SH2 | Dance creator | Person who records and uploads the reference dance, e.g. a dance teacher, a friend or the learner. | The dance is captured correctly; simple upload of phone videos; no special equipment; the video is not shared or published. | SH1, SH3 |
| SH3 | Learner | Hobby dancer who practises a routine alone and wants to know what to improve. | Clear feedback shortly after dancing (which body part, when); fair scoring that ignores tracking errors and small timing differences; practice at lower speeds; easy setup; own recordings stay private. | SH1, SH2, SH4, SH5 |
| SH4 | Dance teacher (validator/tester) | Dance expert who tests the system and checks whether its feedback is correct. | No wrong technique is taught; tolerances fit the dance style; feedback is understandable for students; the system supports teaching and does not replace it. | SH1, SH3, SH5 |
| SH5 | Supervisor | SQA group, University of Stuttgart; sets the deliverables and grades the project. | Methodical requirements engineering and architecture (IEEE 830/Volere, ISO/IEC 25010, traceability); complete deliverables on time; justified decisions; responsible AI use. | SH1, SH3, SH4 |

## Importance, influence and priority

Both are rated from 1 (low) to 5 (high).

- **Importance:** how much the success of the system depends on meeting the stakeholder's concerns.
- **Influence:** how much the stakeholder can change the requirements, scope or decisions of the project.

The priority follows the sum of both; on a tie, importance decides. The
stakeholder matrix shows the same values: [stakeholder-matrix.pdf](stakeholder-matrix.pdf).

| Priority | Stakeholder | ID | Importance | Influence | Sum | Quadrant |
|---|---|---|---|---|---|---|
| 1 | Learner | SH3 | 4.4 | 2.5 | 6.9 | Keep involved |
| 2 | Developer team | SH1 | 1.9 | 4.9 | 6.8 | Keep satisfied |
| 3 | Supervisor | SH5 | 3.4 | 3.3 | 6.7 | Manage closely |
| 4 | Dance teacher | SH4 | 2.6 | 3.4 | 6.0 | Keep satisfied |
| 5 | Dance creator | SH2 | 2.1 | 1.8 | 3.9 | Monitor |

Quadrants (split at 3): **manage closely** (high importance, high influence),
**keep involved** (high importance, low influence), **keep satisfied** (low
importance, high influence), **monitor** (low importance, low influence).

## Potential conflicts

| Between | Conflict | How we handle it |
|---|---|---|
| SH3 – SH4 | The learner wants simple, motivating feedback; the dance teacher wants correct and detailed feedback. | One score and a few clear hints; details (body parts, worst stretches) on request. The dance teacher checks the tolerances. |
| SH3 – SH1 | The learner wants many features and high accuracy; the developer team has limited time. | Features are prioritised with the goal model; full technique assessment is out of scope. |
| SH4 – SH1 | The dance teacher expects a judgement of technique; pose tracking can only measure the direction of body parts and the timing. | The system compares with the reference dance only, and its limits are stated clearly. |
| SH2 – SH1 | Precise results need fixed cameras, several angles and good light, which means more effort for the dance creator. | One phone is enough for a 2D comparison; more cameras are optional and give 3D. |
| SH2 – SH3 | The dance creator wants control over the video; the learner may want to keep or share it. | Videos stay on the learner's laptop; there is no sharing feature. |
| SH5 – SH1 | Documentation and process take time the developer team would rather spend on building. | Documentation is planned as part of every milestone. |
| SH5 – SH3, SH4 | Personal data must not be sent to AI tools, but validating with real learners and dance teachers creates such data (videos, interview notes). | Videos and interview notes stay local; only anonymised summaries are used with AI tools. |
