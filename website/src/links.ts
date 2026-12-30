export const repository = "https://github.com/purplenoodlesoop/ownsecret";
export const specification = `${repository}/blob/main/SPEC.md`;
export const licence = `${repository}/blob/main/LICENSE`;
export const sickle = "https://github.com/purplenoodlesoop/sickle";

const newest = `${repository}/releases/latest/download`;

export const apps = {
  mac: `${newest}/ownsecret-macos.zip`,
  android: `${newest}/ownsecret.apk`,
} as const;
