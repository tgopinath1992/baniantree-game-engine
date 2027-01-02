# Changelog

## 0.5.0 - 2027-01-02
- BTShell has no autopilot any more: no button, no `_auto`, `_big` or `auto_buy`, and pop-ups stay open until the player closes them. Games are played by hand. The goals and the speed button stay.
- The texts `auto.on`, `auto.off` and `auto.label` are not needed any more.

## 0.4.2 - 2027-01-02
- `human()` in `tools/models_common.py`: simple people made of few clear shapes, with hair styles, hats, aprons and tools. Game characters are people from now on, not animals.

## 0.4.1 - 2027-01-02
Project check: knows `assets/models.bin` and looks inside it. 0.4.0 refused it.

## 0.4.0 - 2027-01-02
- `BTStage3D`: a real 3D scene that the player turns by dragging, with pinch or wheel to come closer. Games fill it every frame like a drawing, and write words over it.
- Slow devices get fewer points first and then no shadows, so the picture keeps moving.
- `tools/modelkit.py` and `tools/models_common.py`: 3D models made by code in Blender, with soft edges, baked shade and moving parts. No outside models are used.
- One shader for all models: walking legs, wings, wheels, swaying leaves, and windows that light up at night.

## 0.3.0 - 2027-01-02
- BTShell: set `lively` for a strip with endless goals, an autopilot and a speed button, cards that fade in, and a layer of movement over the stage.
- BTLively: drifting leaves, bubbles, sparks and light, coins that fly to the purse, and a golden surprise to catch.
- BTGoals: one small goal after another, without an end.
- A goal that does not move for three minutes makes way for another one.
- The autopilot takes the next big step (`_big`) when the player leaves it for ten seconds, and closes pop-ups that only say something.
- `BTLively.bend` draws pictures that sway or swim.
- Messages and pop-ups keep their own pace when the game runs faster.

## 0.2.0 - 2027-01-02
- `BTShell`: the stage, tab sheet, cards, pop-ups, settings and saving that small games share.

## 0.1.4 - 2027-01-01
Cloud setup: read export templates with our own small downloader. 0.1.3 did not fix this.

## 0.1.3 - 2027-01-01
Cloud setup: fetch export templates in a way GitHub's download server supports.

## 0.1.2 - 2027-01-01
Game CI: import twice, so a clean checkout is not reported as broken.

## 0.1.1 - 2027-01-01
Project check: accept `.gitkeep` placeholders in asset folders.

## 0.1.0 - 2027-01-01
First version, built together with Deep Earth.
