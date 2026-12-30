import { OneLine } from "../sides/line.tsx";
import { Codes, Filling, Undo } from "./Everyday.tsx";
import { Get } from "./Get.tsx";
import { Devices, Sharing, Words } from "./Others.tsx";
import { Secret } from "./Secret.tsx";
import { Server } from "./Server.tsx";

export const Landing = () => (
  <OneLine>
    <Secret />
    <Filling />
    <Codes />
    <Undo />
    <Sharing />
    <Devices />
    <Words />
    <Server />
    <Get />
  </OneLine>
);
