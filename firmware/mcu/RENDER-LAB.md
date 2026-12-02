# ESP32 Render Lab

The optional `render-lab.patch` adds an eight-second benchmark to the MCU console. The ESP32 draws an animated hovercraft run with an integer perspective road, layered mountains, projected gates, and animated sprites. Each frame uses the normal 160 × 144 RGB565 OSD buffer and the existing quad-SPI DMA route to the FPGA.

With the Render Lab build running, open the Chromatic's system menu and enter `renderlab run` at the USB serial console. Watch the scene on the handheld. After about eight seconds, the system menu returns. Enter `renderlab status` for the result. Close the system menu or enter `renderlab stop` to end the run early.

The console reports:

| Field | Measurement |
| --- | --- |
| `elapsed_us` | Wall time from the first scheduled frame through the run and any wait for the final SPI transfer |
| `rendered`, `render_mean_us`, `render_max_us` | CPU-generated frames and elapsed time spent rendering them, including task preemption |
| `spi_completed`, `spi_fps` | Frames whose last SPI DMA transaction completed, and their average rate over the measured run |
| `spi_mean_us`, `spi_max_us` | Time from the start of frame submission through the final SPI transaction's interrupt |
| `missed_slots`, `late_transfers` | 60 Hz slots where rendering could not start and submitted frames whose last transfer finished after their slot deadline |
| `result`, `restoring` | End reason and whether the normal menu still awaits display ownership |

The 60 Hz target is the submission cadence. LCD scanout and the number of distinct frames displayed need a separate physical or FPGA-side measurement.
