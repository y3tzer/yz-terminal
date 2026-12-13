# Contributing to YZ Terminal

Contributions, new animated themes, custom prompt styles, and distro fixes are very welcome!

## Adding a New Animated Theme

1. Open `bin/yzfetch` and add a new entry inside `THEMES`:
   ```python
   "my-theme": {
       "stops": [(r, g, b), ...],
       "accent": (r, g, b),
       "label": (r, g, b),
       "bar": (r, g, b),
       "dots": [(r, g, b), ...],
   }
   ```
2. Register the theme metadata in `bin/yzconfig` under `THEMES_META`.
3. Test live with `yzfetch --theme my-theme --loop`.

## Adding a New Shell Prompt Style

1. Add `templates/starship-<name>.toml` (ensure `starship prompt` runs with zero config warnings).
2. Add `<name>` to `PROMPT_STYLES` in `bin/yzconfig`.
3. Open a Pull Request with a screenshot of your theme/prompt!
