package com.ultrawidefocus;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.keybinding.v1.KeyBindingHelper;
import net.minecraft.client.MinecraftClient;
import net.minecraft.client.option.KeyBinding;
import net.minecraft.client.util.InputUtil;
import net.minecraft.text.Text;
import org.lwjgl.glfw.GLFW;
import org.lwjgl.glfw.GLFWVidMode;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class UltrawideFocusMod implements ClientModInitializer {

    public static final String MOD_ID = "ultrawidefocus";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    // --- Configuration : résolution cible (équivalent 27-32" QHD) ---
    private static final int TARGET_WIDTH  = 2560;
    private static final int TARGET_HEIGHT = 1440;

    private static KeyBinding focusModeKey;
    private static boolean focusModeActive = false;
    private static boolean wasPressed = false;

    @Override
    public void onInitializeClient() {
        LOGGER.info("[UltrawideFocus] Mod chargé !");

        focusModeKey = KeyBindingHelper.registerKeyBinding(new KeyBinding(
                "key.ultrawidefocus.toggle",
                InputUtil.Type.KEYSYM,
                GLFW.GLFW_KEY_F6,
                "category.ultrawidefocus"
        ));

        ClientTickEvents.END_CLIENT_TICK.register(client -> {
            if (focusModeKey.isPressed()) {
                if (!wasPressed) {
                    wasPressed = true;
                    toggleFocusMode(client);
                }
            } else {
                wasPressed = false;
            }
        });
    }

    private void toggleFocusMode(MinecraftClient client) {
        if (client.getWindow() == null) return;
        long windowHandle = client.getWindow().getHandle();
        if (!focusModeActive) {
            enableFocusMode(client, windowHandle);
        } else {
            disableFocusMode(client, windowHandle);
        }
    }

    private void enableFocusMode(MinecraftClient client, long windowHandle) {
        long monitor = GLFW.glfwGetPrimaryMonitor();
        GLFWVidMode vidMode = GLFW.glfwGetVideoMode(monitor);
        if (vidMode == null) return;

        int winW = Math.min(TARGET_WIDTH, vidMode.width());
        int winH = Math.min(TARGET_HEIGHT, vidMode.height());
        int posX = (vidMode.width()  - winW) / 2;
        int posY = (vidMode.height() - winH) / 2;

        GLFW.glfwSetWindowMonitor(windowHandle, 0, posX, posY, winW, winH, GLFW.GLFW_DONT_CARE);
        client.getWindow().setFullscreen(false);
        client.options.getFullscreen().setValue(false);

        focusModeActive = true;
        LOGGER.info("[UltrawideFocus] Mode focus activé : {}x{} à ({}, {})", winW, winH, posX, posY);

        if (client.player != null) {
            client.player.sendMessage(
                Text.literal("§a[UltrawideFocus] §fMode focus activé §7(" + winW + "×" + winH + ")"), true);
        }
    }

    private void disableFocusMode(MinecraftClient client, long windowHandle) {
        long monitor = GLFW.glfwGetPrimaryMonitor();
        GLFWVidMode vidMode = GLFW.glfwGetVideoMode(monitor);
        if (vidMode == null) return;

        GLFW.glfwSetWindowMonitor(windowHandle, monitor, 0, 0,
                vidMode.width(), vidMode.height(), vidMode.refreshRate());
        client.getWindow().setFullscreen(true);
        client.options.getFullscreen().setValue(true);

        focusModeActive = false;
        LOGGER.info("[UltrawideFocus] Retour en plein écran.");

        if (client.player != null) {
            client.player.sendMessage(
                Text.literal("§c[UltrawideFocus] §fPlein écran restauré"), true);
        }
    }
}
