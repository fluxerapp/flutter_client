#!/usr/bin/env bash
if [ -z "${BASH_VERSION:-}" ]; then
  exec bash "$0" "$@"
fi
case ":${SHELLOPTS:-}:" in
  *:posix:*)
    exec bash "$0" "$@"
    ;;
esac
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"

TSX_VERSION="4.23.15"
FLUXER_DIR="${ROOT}/fluxer"
APP_DIR="${FLUXER_DIR}/fluxer_app"
OUT_DIR="lib/core/theme"

die() {
  echo "$*" >&2
  exit 1
}

check=false
case "${1:-}" in
  "") ;;
  --check) check=true ;;
  *)
    echo "usage: $0 [--check]" >&2
    exit 64
    ;;
esac

[[ -f "${APP_DIR}/scripts/GenerateColorSystem.ts" ]] \
  || die "fluxer/fluxer_app is missing; run: git submodule update --init fluxer"
command -v npx >/dev/null 2>&1 || die "npx is required; install Node.js"

tmp="$(mktemp -d)"
trap 'rm -rf "${tmp}"' EXIT

cat > "${tmp}/tsconfig.json" <<JSON
{
  "compilerOptions": {
    "paths": {
      "@app/*": ["${APP_DIR}/src/*"],
      "@fluxer/*": ["${FLUXER_DIR}/fluxer_common/js/fluxer-*"]
    }
  }
}
JSON

mkdir -p "${tmp}/upstream/scripts"
cp "${APP_DIR}/scripts/GenerateColorSystem.ts" "${tmp}/upstream/scripts/"
npx --yes "tsx@${TSX_VERSION}" --tsconfig "${tmp}/tsconfig.json" \
  "${tmp}/upstream/scripts/GenerateColorSystem.ts" >/dev/null

cat > "${tmp}/generate_color_themes.ts" <<'TS'
import {mkdirSync, readFileSync, writeFileSync} from 'node:fs';
import {dirname, join} from 'node:path';

type ThemeKey = 'dark' | 'light' | 'coal' | 'darkLegacy';

interface ThemeSpec {
	key: ThemeKey;
	selector: string;
	file: string;
	builder: string;
}

interface Rule {
	selectors: Array<string>;
	declarations: Array<[string, string]>;
}

type ColorNode =
	| {kind: 'hsl'; h: number; s: number; satFactor: boolean; l: number; a: number}
	| {kind: 'rgba'; r: number; g: number; b: number; a: number}
	| {kind: 'ref'; name: string}
	| {kind: 'mix'; space: 'srgb' | 'oklab'; a: ColorNode; b: ColorNode; weightA: number};

const THEMES: ReadonlyArray<ThemeSpec> = [
	{key: 'dark', selector: '.theme-dark', file: 'themes/dark.dart', builder: 'buildDarkColorTheme'},
	{key: 'light', selector: '.theme-light', file: 'themes/light.dart', builder: 'buildLightColorTheme'},
	{key: 'coal', selector: '.theme-coal', file: 'themes/coal.dart', builder: 'buildCoalColorTheme'},
	{
		key: 'darkLegacy',
		selector: '.theme-dark_legacy',
		file: 'themes/dark_legacy.dart',
		builder: 'buildDarkLegacyColorTheme',
	},
];

const ROOT_SELECTORS = new Set([':root', 'html']);

const APP_RULES: ReadonlyArray<Rule> = [
	{
		selectors: [':root'],
		declarations: [
			['--background-floating', 'hsl(258, calc(10% * var(--saturation-factor)), 3%)'],
			['--text-danger', 'var(--status-danger)'],
			['--text-positive', 'var(--status-online)'],
			['--alert-note', 'var(--alert-note-color)'],
			['--alert-tip', 'var(--alert-tip-color)'],
			['--alert-important', 'var(--alert-important-color)'],
			['--alert-warning', 'var(--alert-warning-color)'],
			['--alert-caution', 'var(--alert-caution-color)'],
			['--switch-track-inactive', 'hsl(220, calc(9% * var(--saturation-factor)), 46%)'],
			['--switch-thumb', 'hsl(0, 0%, 100%)'],
			['--switch-thumb-checked-icon', 'var(--brand-primary)'],
			['--switch-thumb-unchecked-icon', 'var(--text-tertiary)'],
			['--menu-danger-text', 'hsl(350, calc(90% * var(--saturation-factor)), 65%)'],
			['--list-item-selected-bg', 'hsla(258, calc(10% * var(--saturation-factor)), 100%, 0.04)'],
			['--list-item-selected-border', 'hsla(258, calc(10% * var(--saturation-factor)), 100%, 0.06)'],
			['--list-item-pressed-bg', 'hsla(258, calc(10% * var(--saturation-factor)), 100%, 0.09)'],
			['--chat-background', 'var(--background-secondary)'],
			['--chat-input-background', 'var(--background-secondary-lighter)'],
			['--server-sidebar-background', 'var(--background-secondary)'],
			['--server-icon-background', 'var(--background-tertiary)'],
			['--server-icon-active', 'var(--brand-primary)'],
			['--channel-sidebar-background', 'var(--background-secondary)'],
			['--member-list-background', 'var(--background-secondary)'],
			['--user-panel-background', 'hsl(258, calc(10% * var(--saturation-factor)), 10%)'],
			['--embed-background', 'var(--background-primary)'],
			['--embed-border', 'var(--border-color)'],
			['--mention-background', 'var(--background-modifier-accent)'],
			['--spoiler-background', 'var(--spoiler-overlay-color)'],
			['--modal-scrim', '#141a1fb3'],
			['--guild-banner-gradient', '#0000004d'],
			['--interactive-normal', 'var(--text-secondary)'],
			['--interactive-hover', 'var(--text-primary)'],
		],
	},
	{
		selectors: ['.theme-light'],
		declarations: [
			['--background-floating', 'hsl(220, calc(10% * var(--saturation-factor)), 80%)'],
			['--list-item-selected-bg', 'hsla(220, calc(10% * var(--saturation-factor)), 10%, 0.06)'],
			['--list-item-selected-border', 'hsla(220, calc(10% * var(--saturation-factor)), 10%, 0.08)'],
			['--list-item-pressed-bg', 'hsla(220, calc(10% * var(--saturation-factor)), 10%, 0.1)'],
			['--user-panel-background', 'hsl(220, calc(10% * var(--saturation-factor)), 90%)'],
			['--embed-background', 'var(--background-secondary-alt)'],
			['--modal-scrim', '#00000066'],
			['--interactive-active', 'hsl(0, 0%, 10%)'],
		],
	},
	{
		selectors: ['.theme-coal'],
		declarations: [
			['--list-item-selected-bg', 'hsla(258, calc(10% * var(--saturation-factor)), 100%, 0.035)'],
			['--list-item-selected-border', 'hsla(258, calc(10% * var(--saturation-factor)), 100%, 0.05)'],
			['--list-item-pressed-bg', 'hsla(258, calc(10% * var(--saturation-factor)), 100%, 0.08)'],
			['--chat-input-background', 'hsl(258, calc(10% * var(--saturation-factor)), 5.31%)'],
			['--embed-background', 'var(--background-secondary-alt)'],
			['--modal-scrim', '#000000b3'],
		],
	},
	{
		selectors: ['.theme-dark_legacy'],
		declarations: [
			['--background-floating', 'hsl(220, calc(13% * var(--saturation-factor)), 3%)'],
			['--list-item-selected-bg', 'hsla(220, calc(13% * var(--saturation-factor)), 100%, 0.04)'],
			['--list-item-selected-border', 'hsla(220, calc(13% * var(--saturation-factor)), 100%, 0.06)'],
			['--list-item-pressed-bg', 'hsla(220, calc(13% * var(--saturation-factor)), 100%, 0.09)'],
			['--user-panel-background', 'hsl(220, calc(13% * var(--saturation-factor)), 10%)'],
			['--interactive-active', 'hsl(0, 0%, 100%)'],
		],
	},
];

const ALIASES: ReadonlyArray<[string, string]> = [
	['--alert-caution-color', 'alertCaution'],
	['--alert-important-color', 'alertImportant'],
	['--alert-note-color', 'alertNote'],
	['--alert-tip-color', 'alertTip'],
	['--alert-warning-color', 'alertWarning'],
	['--bg-primary', 'backgroundPrimary'],
	['--bg-secondary', 'backgroundSecondary'],
	['--bg-tertiary', 'backgroundTertiary'],
	['--form-surface-background', 'buttonSecondaryFill'],
	['--spoiler-overlay-color', 'spoilerBackground'],
];

const HEADER = [
	'// GENERATED CODE - DO NOT MODIFY BY HAND',
	'// Generated by tool/generate_color_themes.sh from fluxer/fluxer_app color-system.css and globals.css.',
	'',
].join('\n');

function stripComments(css: string): string {
	return css.replace(/\/\*[\s\S]*?\*\//g, '');
}

function findClosingBrace(css: string, open: number): number {
	let depth = 0;
	for (let i = open; i < css.length; i++) {
		if (css[i] === '{') depth++;
		else if (css[i] === '}') {
			depth--;
			if (depth === 0) return i;
		}
	}
	throw new Error('Unbalanced braces in CSS');
}

function splitTopLevel(input: string, separator: string): Array<string> {
	const parts: Array<string> = [];
	let depth = 0;
	let start = 0;
	for (let i = 0; i < input.length; i++) {
		const ch = input[i];
		if (ch === '(' || ch === '{') depth++;
		else if (ch === ')' || ch === '}') depth--;
		else if (ch === separator && depth === 0) {
			parts.push(input.slice(start, i));
			start = i + 1;
		}
	}
	parts.push(input.slice(start));
	return parts.map((part) => part.trim()).filter((part) => part.length > 0);
}

function normalizeValue(value: string): string {
	return value
		.replace(/\s+/g, ' ')
		.replace(/\(\s+/g, '(')
		.replace(/\s+\)/g, ')')
		.trim();
}

function parseRules(css: string): Array<Rule> {
	const source = stripComments(css);
	const rules: Array<Rule> = [];
	let cursor = 0;
	while (cursor < source.length) {
		const open = source.indexOf('{', cursor);
		const semicolon = source.indexOf(';', cursor);
		if (open === -1) break;
		if (semicolon !== -1 && semicolon < open) {
			cursor = semicolon + 1;
			continue;
		}
		const prelude = source.slice(cursor, open).trim();
		const close = findClosingBrace(source, open);
		cursor = close + 1;
		if (prelude.startsWith('@')) continue;
		let body = source.slice(open + 1, close);
		while (/\{[^{}]*\}/.test(body)) body = body.replace(/[^;{}]*\{[^{}]*\}/g, ';');
		const declarations: Array<[string, string]> = [];
		for (const statement of splitTopLevel(body, ';')) {
			const match = /^(--[\w-]+)\s*:\s*([\s\S]+)$/.exec(statement);
			if (match) declarations.push([match[1], normalizeValue(match[2])]);
		}
		rules.push({selectors: prelude.split(',').map((selector) => selector.trim()), declarations});
	}
	return rules;
}

function cascade(rules: ReadonlyArray<Rule>, theme: ThemeSpec): Map<string, string> {
	const values = new Map<string, string>();
	for (const rule of rules) {
		if (!rule.selectors.some((selector) => ROOT_SELECTORS.has(selector) || selector === theme.selector)) continue;
		for (const [name, value] of rule.declarations) values.set(name, value);
	}
	return values;
}

function parseFunction(value: string): {name: string; args: Array<string>} | null {
	const match = /^([a-z-]+)\(([\s\S]*)\)$/.exec(value);
	if (!match) return null;
	let depth = 0;
	for (let i = 0; i < match[2].length; i++) {
		if (match[2][i] === '(') depth++;
		else if (match[2][i] === ')') depth--;
		if (depth < 0) return null;
	}
	return {name: match[1], args: splitTopLevel(match[2], ',')};
}

function parsePercent(value: string, context: string): number {
	const match = /^(-?[\d.]+)%$/.exec(value);
	if (!match) throw new Error(`Expected a percentage in ${context}, got "${value}"`);
	return Number(match[1]);
}

function parseNumber(value: string, context: string): number {
	if (!/^-?[\d.]+$/.test(value)) throw new Error(`Expected a number in ${context}, got "${value}"`);
	return Number(value);
}

function parseAlpha(value: string, context: string): number {
	return value.endsWith('%') ? parsePercent(value, context) / 100 : parseNumber(value, context);
}

function parseHex(value: string): ColorNode | null {
	const match = /^#([0-9a-f]{3,8})$/i.exec(value);
	if (!match) return null;
	let hex = match[1];
	if (hex.length === 3 || hex.length === 4) hex = [...hex].map((ch) => ch + ch).join('');
	if (hex.length !== 6 && hex.length !== 8) return null;
	const channel = (index: number) => Number.parseInt(hex.slice(index, index + 2), 16);
	return {kind: 'rgba', r: channel(0), g: channel(2), b: channel(4), a: hex.length === 8 ? channel(6) / 255 : 1};
}

function parseMixStop(value: string, context: string): {color: string; weight: number | null} {
	const match = /^([\s\S]*\S)\s+(-?[\d.]+)%$/.exec(value);
	if (match) return {color: match[1], weight: Number(match[2])};
	if (!value) throw new Error(`Empty color-mix stop in ${context}`);
	return {color: value, weight: null};
}

function parseColor(value: string, defined: ReadonlyMap<string, string>, context: string): ColorNode {
	if (value === 'transparent') return {kind: 'rgba', r: 0, g: 0, b: 0, a: 0};
	if (value === 'white') return {kind: 'rgba', r: 255, g: 255, b: 255, a: 1};
	if (value === 'black') return {kind: 'rgba', r: 0, g: 0, b: 0, a: 1};
	const hex = parseHex(value);
	if (hex) return hex;
	const border = /^[\d.]+px solid (.+)$/.exec(value);
	if (border) return parseColor(border[1], defined, context);
	const fn = parseFunction(value);
	if (!fn) throw new Error(`Unsupported color value in ${context}: "${value}"`);
	switch (fn.name) {
		case 'var': {
			const name = fn.args[0];
			if (defined.has(name)) return {kind: 'ref', name};
			if (fn.args.length > 1) return parseColor(fn.args.slice(1).join(', '), defined, context);
			throw new Error(`Undefined variable ${name} in ${context}`);
		}
		case 'hsl':
		case 'hsla': {
			if (fn.args.length !== 3 && fn.args.length !== 4) throw new Error(`Unsupported hsl() in ${context}: "${value}"`);
			const factor = /^calc\((-?[\d.]+)% \* var\(--saturation-factor\)\)$/.exec(fn.args[1]);
			return {
				kind: 'hsl',
				h: parseNumber(fn.args[0], context),
				s: factor ? Number(factor[1]) : parsePercent(fn.args[1], context),
				satFactor: factor !== null,
				l: parsePercent(fn.args[2], context),
				a: fn.args.length === 4 ? parseAlpha(fn.args[3], context) : 1,
			};
		}
		case 'rgb':
		case 'rgba': {
			if (fn.args.length !== 3 && fn.args.length !== 4) throw new Error(`Unsupported rgb() in ${context}: "${value}"`);
			return {
				kind: 'rgba',
				r: parseNumber(fn.args[0], context),
				g: parseNumber(fn.args[1], context),
				b: parseNumber(fn.args[2], context),
				a: fn.args.length === 4 ? parseAlpha(fn.args[3], context) : 1,
			};
		}
		case 'color-mix': {
			if (fn.args.length !== 3) throw new Error(`Unsupported color-mix() in ${context}: "${value}"`);
			const space = fn.args[0];
			if (space !== 'in srgb' && space !== 'in oklab') {
				throw new Error(`Unsupported color-mix() space in ${context}: "${space}"`);
			}
			const first = parseMixStop(fn.args[1], context);
			const second = parseMixStop(fn.args[2], context);
			let weightA = first.weight;
			let weightB = second.weight;
			if (weightA === null && weightB === null) {
				weightA = 50;
				weightB = 50;
			} else if (weightA === null) {
				weightA = 100 - weightB!;
			} else if (weightB === null) {
				weightB = 100 - weightA;
			}
			const total = weightA + weightB!;
			if (total < 100 - 1e-9) throw new Error(`color-mix() weights below 100% are not supported in ${context}`);
			return {
				kind: 'mix',
				space: space === 'in srgb' ? 'srgb' : 'oklab',
				a: parseColor(first.color, defined, context),
				b: parseColor(second.color, defined, context),
				weightA: weightA / total,
			};
		}
		default:
			throw new Error(`Unsupported color function in ${context}: "${value}"`);
	}
}

function camel(cssName: string): string {
	return cssName.replace(/^--/, '').replace(/-([a-z0-9])/g, (_match, ch: string) => ch.toUpperCase());
}

function kebab(property: string): string {
	return `--${property.replace(/[A-Z]/g, (ch) => `-${ch.toLowerCase()}`)}`;
}

function formatNumber(value: number): string {
	const rounded = Math.round(value * 1e6) / 1e6;
	return String(rounded);
}

function hexByte(value: number): string {
	return Math.max(0, Math.min(255, Math.round(value))).toString(16).padStart(2, '0').toUpperCase();
}

function refs(node: ColorNode, into: Array<string>): Array<string> {
	if (node.kind === 'ref') into.push(node.name);
	else if (node.kind === 'mix') {
		refs(node.a, into);
		refs(node.b, into);
	}
	return into;
}

interface ThemeOutput {
	locals: Array<string>;
	usesMix: boolean;
	usesTone: boolean;
}

function emitTheme(values: ReadonlyMap<string, string>, properties: ReadonlyArray<string>, theme: ThemeSpec): ThemeOutput {
	const nodes = new Map<string, ColorNode>();
	const constant = new Map<string, boolean>();
	const order: Array<string> = [];
	const visiting = new Set<string>();
	let usesMix = false;
	let usesTone = false;

	const visit = (name: string, from: string) => {
		if (nodes.has(name)) return;
		if (visiting.has(name)) throw new Error(`Cycle through ${name} in ${theme.key}`);
		const raw = values.get(name);
		if (raw === undefined) throw new Error(`${name} (needed by ${from}) is not defined for ${theme.key}`);
		visiting.add(name);
		const node = parseColor(raw, values, `${theme.key} ${name}`);
		for (const dep of refs(node, [])) visit(dep, name);
		visiting.delete(name);
		nodes.set(name, node);
		order.push(name);
	};

	const missing = properties.map(kebab).filter((name) => !values.has(name));
	if (missing.length > 0) throw new Error(`Missing ${theme.key} values for: ${missing.join(' ')}`);
	for (const property of properties) visit(kebab(property), property);

	const expr = (node: ColorNode): string => {
		switch (node.kind) {
			case 'ref':
				return camel(node.name);
			case 'rgba':
				return `Color(0x${hexByte(node.a * 255)}${hexByte(node.r)}${hexByte(node.g)}${hexByte(node.b)})`;
			case 'hsl': {
				usesTone = true;
				const saturation =
					node.satFactor && node.s !== 0 ? `${formatNumber(node.s)} * saturationFactor` : formatNumber(node.s);
				const args = [formatNumber(node.h), saturation, formatNumber(node.l)];
				if (node.a !== 1) args.push(formatNumber(node.a));
				return `hsl(${args.join(', ')})`;
			}
			case 'mix': {
				usesMix = true;
				const fn = node.space === 'srgb' ? 'fluxerCssColorMix' : 'fluxerCssColorMixOklab';
				const operand = (child: ColorNode) => (child.kind === 'rgba' ? `const ${expr(child)}` : expr(child));
				return `${fn}(${operand(node.a)}, ${operand(node.b)}, ${formatNumber(node.weightA)})`;
			}
		}
	};

	const locals: Array<string> = [];
	for (const name of order) {
		const node = nodes.get(name)!;
		const isConst = node.kind === 'rgba' || (node.kind === 'ref' && constant.get(node.name) === true);
		constant.set(name, isConst);
		locals.push(`  ${isConst ? 'const' : 'final'} Color ${camel(name)} = ${expr(node)};`);
	}
	return {locals, usesMix, usesTone};
}

function renderTheme(theme: ThemeSpec, output: ThemeOutput, properties: ReadonlyArray<string>): string {
	const imports = [
		output.usesTone ? "import 'package:fluxer_app/core/theme/color_generator.dart';" : null,
		output.usesMix ? "import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';" : null,
		"import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';",
		"import 'package:fluxer_app/material_ui.dart';",
	].filter((line) => line !== null);
	const tone = output.usesTone
		? [
				'  Color hsl(double h, double s, double l, [double a = 1]) =>',
				'      generateTone(hue: h, saturation: s, lightness: l, opacity: a);',
			]
		: [];
	return [
		HEADER,
		...imports,
		'',
		`FluxerColorTheme ${theme.builder}({double saturationFactor = 1.0}) {`,
		...tone,
		...output.locals,
		'  return FluxerColorTheme(',
		...properties.map((property) => `    ${property}: ${camel(kebab(property))},`),
		'  );',
		'}',
		'',
	].join('\n');
}

function renderMapping(properties: ReadonlyArray<string>): string {
	const propertyNames = new Set(properties.map(kebab));
	for (const [name, property] of ALIASES) {
		if (!properties.includes(property)) throw new Error(`Alias ${name} points at unknown property ${property}`);
		if (propertyNames.has(name)) throw new Error(`Alias ${name} shadows the ${camel(name)} property`);
	}
	const entries: Array<[string, string]> = [
		...properties.map((property): [string, string] => [kebab(property), property]),
		...ALIASES,
	].sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0));
	return [
		HEADER,
		"import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';",
		"import 'package:fluxer_app/material_ui.dart';",
		'',
		'const Map<String, String> kThemeCssVariableToProperty = <String, String>{',
		...entries.map(([name, property]) => `  '${name}': '${property}',`),
		'};',
		'',
		'final Map<String, Color Function(FluxerColorTheme)> kThemePropertyColorReaders =',
		'    <String, Color Function(FluxerColorTheme)>{',
		...properties.map((property) => `      '${property}': (FluxerColorTheme t) => t.${property},`),
		'    };',
		'',
		'extension FluxerColorThemeOverrideExtension on FluxerColorTheme {',
		'  FluxerColorTheme applyPropertyOverrides(Map<String, Color> overrides) {',
		'    if (overrides.isEmpty) {',
		'      return this;',
		'    }',
		'    return copyWith(',
		...properties.map((property) => `      ${property}: overrides['${property}'] ?? ${property},`),
		'    );',
		'  }',
		'}',
		'',
	].join('\n');
}

function readProperties(colorThemePath: string): Array<string> {
	const source = readFileSync(colorThemePath, 'utf8');
	const properties = [...source.matchAll(/^ {2}final Color (\w+);$/gm)].map((match) => match[1]);
	if (properties.length === 0) throw new Error(`No color fields found in ${colorThemePath}`);
	return properties;
}

function main() {
	const [outDir, colorThemePath, ...cssPaths] = process.argv.slice(2);
	if (!outDir || !colorThemePath || cssPaths.length === 0) {
		throw new Error('usage: <out-dir> <fluxer_color_theme.dart> <css>...');
	}
	const properties = readProperties(colorThemePath);
	const rules = [...cssPaths.flatMap((path) => parseRules(readFileSync(path, 'utf8'))), ...APP_RULES];
	const themeValues = THEMES.map((theme) => cascade(rules, theme));
	const errors: Array<string> = [];
	THEMES.forEach((theme, index) => {
		try {
			const output = emitTheme(themeValues[index], properties, theme);
			const path = join(outDir, theme.file);
			mkdirSync(dirname(path), {recursive: true});
			writeFileSync(path, renderTheme(theme, output, properties));
		} catch (error) {
			errors.push((error as Error).message);
		}
	});
	if (errors.length > 0) throw new Error(errors.join('\n'));
	writeFileSync(join(outDir, 'theme_variable_mapping.dart'), renderMapping(properties));
}

main();
TS

npx --yes "tsx@${TSX_VERSION}" "${tmp}/generate_color_themes.ts" \
  "${tmp}/out" \
  "${OUT_DIR}/fluxer_color_theme.dart" \
  "${APP_DIR}/src/app/globals.css" \
  "${tmp}/upstream/src/features/theme/styles/generated/color-system.css"
dart format "${tmp}/out" >/dev/null

outputs=()
while IFS= read -r file; do
  outputs+=("${file#./}")
done < <(cd "${tmp}/out" && find . -name '*.dart' | sort)

if [[ "${check}" == false ]]; then
  for file in "${outputs[@]}"; do
    mkdir -p "$(dirname "${OUT_DIR}/${file}")"
    cp "${tmp}/out/${file}" "${OUT_DIR}/${file}"
  done
  exit 0
fi

stale=false
for file in "${outputs[@]}"; do
  status=0
  diff -u "${OUT_DIR}/${file}" "${tmp}/out/${file}" || status=$?
  case "${status}" in
    0) ;;
    1) stale=true ;;
    *) die "diff failed with exit code ${status}" ;;
  esac
done
if [[ "${stale}" == true ]]; then
  die "Generated color themes are out of date with fluxer/fluxer_app; run: bash tool/generate_color_themes.sh"
fi
echo "Generated color themes are up to date."
