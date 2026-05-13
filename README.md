# kitty-cherry-blossom

Consumer flake for `kitty-extended-keys` with a light cherry-blossom theme.

## Preview

![Cherry blossom kitty theme screenshot](./assets/screenshot.png)

Theme direction:

- white background
- pink / purple / peach accents
- more transparent background than the previous version here
- off-white random background rotation with a stronger visible tint

## Usage

Build the wrapped kitty package:

```sh
nix build .#default
```

Run it:

```sh
nix run .
```

Inspect the generated config file:

```sh
nix build .#config-file
cat result
```

## Notes

- This flake consumes `github:sergioahp/kitty-extended-keys`.
- It enables `base`, `extendedKeys`, and `randomBackground`.
- The static base background is `#fff2f7`.
- Randomized backgrounds stay near white but now have a much stronger tint.
- Background opacity is set to `0.88`.
