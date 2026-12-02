import * as k from "karabiner_ts";

export const INTERNAL = {
  is_built_in_keyboard: true,
} as const satisfies k.DeviceIdentifier;

export const isAppleInternalKeyboard = k.ifDevice([INTERNAL]);
