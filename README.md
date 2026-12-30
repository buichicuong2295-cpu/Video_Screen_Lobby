# Video nền lobby iCá: Đảo Thường

Bốn đoạn video nhân vật tiên cá học sinh chạy sau UI ở màn lobby.

| Đoạn | Video gốc | Dài | Khi nào phát | ogv | mp4 |
|---|---|---|---|---|---|
| A. Chào | `video_can.mp4` | 6 giây | 1 lần khi vào lobby | 702 KB | 373 KB |
| B. Chờ chính | `video_cho_1.mp4` | 24 giây | Sau A, lặp lại | 1.266 KB | 717 KB |
| C. Ngủ gật | `video_cho_2.mp4` | 10 giây | Sau 2 phút không chạm, rồi về B | 694 KB | 330 KB |
| D. Thoát game | `video_out.mp4` | 1,67 giây (đã cắt) | Khi xác nhận thoát game | 360 KB | 194 KB |

Xem nhanh: `demo/demo_team_lobby_event.mp4` (dữ liệu trong demo là giả).

## Thư mục
- `anh_goc`: ảnh CẬN (Greeting), ảnh CHỜ (Noc_Nemo), khung UI
- `video_goc`: 4 đoạn gốc từ Kling, 480p, còn logo bản preview
- `video_da_nen`: bản nhẹ để gắn vào game (`ogv` cho Godot, `mp4` cho engine đọc được H.264)
- `demo`: video demo
- `cong_cu_nen`: script nén 4 đoạn
- `cong_cu_demo`: script quay demo, chỉ chạy được khi có project game (không nằm trong repo này)

Repo này không chứa code game.

## Quy trình
1. Tạo ảnh CẬN và ảnh CHỜ.
2. Tạo 4 đoạn bằng Kling: dọc 9:16, một cảnh, tắt âm thanh. A: CẬN → CHỜ. B và C: CHỜ → CHỜ. D: bắt đầu từ CHỜ, không đặt khung cuối.
3. Nén (cần cài ffmpeg có libtheora, libx264, libwebp):

```powershell
powershell -ExecutionPolicy Bypass -File cong_cu_nen\nen_video.ps1 -In video_goc -Out ban_nen_moi -Width 480
```

   Nguồn 1080p thì dùng `-Width 640`. Video D mới thì chỉnh `-ExitStart`, `-ExitLen`, `-ExitSpeed` theo lúc nhân vật bắt đầu bơi.

4. Gắn vào game, thử, quay demo.

## Còn lại
- [ ] Thay bằng bản 1080p không logo
- [ ] Thử trên điện thoại
- [ ] Video cho các đảo khác

## Prompt Kling

### A. Chào
```text
2D anime, vertical 9:16, 6 seconds, one continuous shot, locked camera. Keep the exact character design, colors and background from the images.
0-1.5s: the cheerful high school student mermaid, fresh and youthful, is close to the screen. She taps the glass twice with one finger and gives a soft smile with happy closed eyes, inviting the player to come to school with her.
1.5-4s: she turns gracefully and swims toward the center. Her long pink hair flows and her lavender tail fin sweeps slowly past the screen in soft curves.
4-6s: she settles upright in the center, floating, holding her notebook and pen, matching the last frame. The small clownfish and round green pufferfish join her sides.
Smooth, gentle motion. No cuts, no text, no watermark, no human legs.
```

### B. Chờ chính
```text
2D anime mobile game lobby loop, vertical 9:16, 24 seconds, one continuous shot, locked camera. Keep the exact character design, colors and background from the image.
The high school student mermaid floats upright in the same spot the whole time. Calm, small motions only.
0-5s: gentle breathing, slow blinking, tail swaying softly; the clownfish swims one slow circle around her.
5-10s: she touches the pen to her lips, looking up, thinking.
10-15s: she writes a note in her notebook and smiles.
15-20s: the green pufferfish swims a slow circle and stops by her cheek; she pokes it gently and giggles.
20-24s: she and both fish return smoothly to their exact starting positions.
The last frame matches the first frame. No zoom, no cuts, no turning around, no fast movement, no text, no watermark.
```

### C. Ngủ gật
```text
2D anime mobile game lobby loop, vertical 9:16, 10 seconds, one continuous shot, locked camera. Keep the exact character design, colors and background from the image.
The high school student mermaid stays in the same spot.
0-3s: she yawns softly, covering her mouth.
3-6s: she dozes off, hugging her notebook, tail swaying slowly, tiny bubbles rising.
6-8s: the green pufferfish nudges her cheek; she wakes with a shy smile.
8-10s: she returns to the exact starting pose.
The last frame matches the first frame. Gentle motion only, no zoom, no cuts, no text, no watermark.
```

### D. Thoát game
```text
2D anime mobile game lobby exit animation, vertical 9:16, one continuous shot, locked camera. Keep the exact character design, colors and background from the image.
The high school student mermaid leaves the screen quickly. The action starts on the very first frame, with no pause.
0-0.3s: she closes her notebook, gives a quick wink and turns her body toward the upper right.
0.3-1.2s: one strong tail kick; she dashes diagonally up and out past the upper right edge. Her pink hair streams behind her and her large lavender tail fin sweeps across the screen.
1.2-2s: her tail fin leaves the frame last, followed by a burst of bubbles. The clownfish and green pufferfish dart out right after her.
After 2s: she and both fish are completely gone. Only the empty underwater school background remains, with a few bubbles drifting up.
Fast, energetic, smooth motion. She does not come back. No zoom, no camera movement, no cuts, no text, no watermark, no human legs.
```
