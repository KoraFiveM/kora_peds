# kora_peds

Kora android fox add-on peds for FiveM, each with an animated tail.

![Kora peds](.workspace/docs/preview.gif)

| Model | Ped | Test command (`Config.Debug`) |
|---|---|---|
| `kora_ped` | Female | `/koraped` |
| `kora_ped_male` | Male | `/korapedmale` |

## Install

1. Put the `kora_peds` folder in your server's `resources`.
2. Add `ensure kora_peds` to `server.cfg`.
3. Use the model names above in your clothing, character or ped menu.

## Config (`config.lua`)

- `Debug` - `true` registers the test commands above (restricted: admins with the command ACE, e.g. `group.admin`).
- `Tails` - `false` turns the tails off.
- `TailScan` / `TailRange` - how often (ms) and how close (m) tails are checked and spawned.

Tails are local props attached to the pelvis and play a looping sway clip.

## Credits

Created by **Crowley** - **MRC Scripts**

- [Store](https://mrcscripts.tebex.io)
- [GitHub](https://github.com/gononono64)

This credits section must stay in this README in every copy, fork and redistribution. See [LICENSE](LICENSE).

## Licence: third-party assets, licence not yet confirmed for redistribution

This resource is not Kora-authored. It is covered by the Crowley - MRC Scripts licence in [LICENSE](LICENSE), which permits use, copying, modification and redistribution only while the Credits section above stays intact. Kora has not changed this licence. Redistribution terms for the bundled stream assets are not yet confirmed.
