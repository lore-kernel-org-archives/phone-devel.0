Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949948;
	b=TfR0/cavx9CtqpqxehkLkT5QBMEBtq3wXDEuxRNsuZUxF+1VT3RY3sITbig558uWVg3y
	 v197ZlxOhXhyWNkhlcT70VCUAGN3sT7iIVS3ZgC4j8FGlgj1Dgg0X4FAk95Vlry+JE8gx
	 HViuxljxBR10UO+snDpXQt5GdewTIdYsob+3fg5nkIMB2ICrIUdjTJaGFdEAz4T2x7Ip6
	 v93iXFcwL1j84VwCBk+hakNWb11nbMuxQUT766Xwg4RZvfW3PnV//dW1n29K/ubhfi+6f
	 20An7LvuYzCUvRCBp73nCX6o8IrbWeF9aIGtZUk4fuCrCIg0+Xss7KkQEgqUtjuqWxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cz6qi5TuJJsGKZwDmfizcBUpq84YnGqfq3f4jKJUNkQ=;
	b=hOjV3bcBJVDygojnYiu1/yYQ1U7jVd/PzZdS7smKGjuVjc9JN/ChPQBelaQPmO8c4UJI
	 laJEwmN+F29YtAOdb5OQspAo7LXgL0duyDj3wp1tf+EuALHE/++cdaKuTaG6zzwszusXF
	 LWtJnlMz4JVkWPM8I8ipacf+/880jV87KFvRzZuUkxUZXEEeoL2IWtLBqRSyw8WadeKgS
	 k12TbLgd6gBCgl4tQ5taRkqMK10aVMJQt/ZHyTmZsmNa8WPwmTcI3s/fh2Pvlkz3XUwme
	 RCW3Lxzn0eS4MDET02NelovRlijCp10tcQuC8OH1+s268n3yXDM9ZU4aJAepYWuULpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=HuojQvfH;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F9E606A6BC
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F9E606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=HuojQvfH
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55abbe80d3so135349466b.3
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949946; x=1798554746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cz6qi5TuJJsGKZwDmfizcBUpq84YnGqfq3f4jKJUNkQ=;
        b=HuojQvfH+0L4SoqyV0bazvl85VxOcLUXftTDof7MGA1tz40tR6F1ac2CiYg34oDBiX
         feAatY3C+BWkXyrAJmxA7joJjxueyT1sA133DrAMbOw/Val8oD/AdPP7+e/wcefjsBzl
         AosYY4re9bY0knhT0ytEvTr0+tlrME+QsCXovU0nzIyUN+PAT1aTfMV1PqqVJoz3BsMK
         KPQ7IbDJTAP3RhAxGsa+5p34ledpi3ZGvSsm/kuc/Q6pOilOUc+H+DfdOXjKiOfFslPZ
         bWu4d+zO6d/STbKNolCoBS/94FnS5U3+J8AKS0jSLij/YkLAB55MXJ0olON2x+AmR9ik
         4D2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949946; x=1798554746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cz6qi5TuJJsGKZwDmfizcBUpq84YnGqfq3f4jKJUNkQ=;
        b=ODFPWTfpWJ+aYC0qX9K1ATMX90/+dfM9DVWbvr5AuyapqLfHHBV/maB6K4AVRjRpkM
         YrgwH5Enabi4OOy8SkM2yiC7+1brC1WoYPoEqLXptzRXhQKabcCH4DP4Y4XC7PDNL8/R
         hbxMibO1V8Ca/1Rs8DnOJ2taw/cRZp5PP/tx7LMo//qWacl9Bp7WgYrCyFLx7LifRzpb
         OXMbCT27WKetjXlCSIRBNrNbrV6gy/OOY4WVE51rIR0ETdv7533CeMiKO9UU9141r61V
         q/6MsY21GOybBDm16VNgQtX4DOZRO9vyrlTJNgL376IskHDcW3xGSJ5XWwiWAy9tGBiJ
         isug==
X-Forwarded-Encrypted: i=1; AL+hErEdXeaOG1oFQ1KLpoLvg2vWMweu+bv0qjgZahT6Xk89zC5mG8ypS327+m18ApG502KTC+IKUJbFXwMZnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGV8qX5GOT+yadQ2IUWtxjLXs2qGyLa9KyGwc8X634ENpk1Buve
	aMNLxt8qn1Vxo/WiidX7yU1N4fGqlGznp+Z1j7racwf2cc0TrsTkr4zTthsjPqU/f0o=
X-Gm-Gg: AZFdTZcyXcTA6L78yBDOm39Xanxo8j6LWWgyliDiEG0lkxn1df1D6lliZjWXWeFOeUx
	6ZIvhF/Rz/Y2yX96fU4aArg3qmC750VHzm9BJcdFzqaIXq9OQ+08HBvBp/jach6ErMCgee8UiXZ
	83aP0XCo75N5hfgj0RzNi4dOj323cxUYbkxitUx7JizhNpPkYvY1tK6VieruI3v9IFI8kfAEeaa
	F34TMzVqe44+U+0E5XwU4Ca0rvbKXRlsZq0m2qcc+TA0mYhBAaaWWYP51yfY8jFxH4e4DfHq6mg
	GrMensqw6FEsEuVUhGeGG+0OL2b3Km0nosoqPl8++bF9Vxts2hmd3ckpwYM4Lbqh6XhpsiX6zld
	GaS3AypExYL7nAc4uD9B6cNcQGEg//Oceg8+tQcT1o4xXvTi6fgk6cp8rtoeho4SLMPFHfrUBhC
	HfaoDyl6xF479AT3tV04OvzAH131EweBWR1ADINCqEL47Ttc5tEY/ld5J0NxH2DXVesaMpfI4pi
	cU08xJOIO96B3fkCCUw2q+0ohfHVmmNCXg/QsMapZ9rhwzUoR/eXl25AOCwfPMLPukdccxoTyxF
	ASMJ8EKN8mGENROoFFEDZns+Gtnldvwd+jCF42f/9Sson5CpAOCEIHSE5l4KOuf+f+/ZyoNz5MS
	DNCDtVi/gCfsfN+BFv0BXj8XorkFkkmfO+54uRLgpalKJ2K9wzA==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr162815866b.18.1797949946414;
        Tue, 22 Dec 2026 06:32:26 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:26 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:20 +0100
Subject: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=9129;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=aOGZsl7mpgTx0INMVdSJ4cjNLJTskTbjImT8Ah4NJ3k=;
 b=XsaWlLEt7LRkx8gz4iNrWVyBLk8+fSZpSOdTyIAyKK2hLoPI+wHiyuWFZlXVDonMFneb9Ti1F
 8Q2tFcMvZsUCTBqjnjn9TeHINm2z6zJHc3YUdmhSEZe0ynv2M3o2ZJO
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
and the display panel. It can support lots of functionality for various
kinds of 'display enhancements' and can be controlled via a one-wire
protocol (via the 'wakeup' GPIO) and via I2C for different
functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/bridge/Kconfig             |   8 +
 drivers/gpu/drm/bridge/Makefile            |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++++++++++++
 3 files changed, 236 insertions(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index 43f4e0cc9bd2..e970614e523f 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
 	  The PS8640 is a high-performance and low-power
 	  MIPI DSI to eDP converter
 
+config DRM_PIXELWORKS_PX8618
+	tristate "Pixelworks PX8618 DSI bridge"
+	depends on I2C
+	depends on OF
+	select DRM_KMS_HELPER
+	help
+	  Pixelworks PX8618 DSI bridge chip driver.
+
 config DRM_SAMSUNG_DSIM
 	tristate "Samsung MIPI DSIM bridge driver"
 	depends on COMMON_CLK
diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
index 15cc821d85b7..597c443da235 100644
--- a/drivers/gpu/drm/bridge/Makefile
+++ b/drivers/gpu/drm/bridge/Makefile
@@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
 obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
 obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
 obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
+obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
 obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
 obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
 obj-$(CONFIG_DRM_SII902X) += sii902x.o
diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
new file mode 100644
index 000000000000..eb0ca8941a83
--- /dev/null
+++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
@@ -0,0 +1,227 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
+ */
+
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regulator/consumer.h>
+
+#include <drm/drm_atomic_state_helper.h>
+#include <drm/drm_bridge.h>
+
+struct px8618_bridge {
+	struct drm_bridge bridge;
+	struct device *dev;
+	struct gpio_desc *reset_gpio;
+	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
+	struct gpio_desc *ready_gpio;
+	struct regulator *vdd;
+	struct clk *xin_clk;
+	bool enabled;
+};
+
+static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
+{
+	return container_of(bridge, struct px8618_bridge, bridge);
+}
+
+static int px8618_bridge_attach(struct drm_bridge *bridge,
+				struct drm_encoder *encoder,
+				enum drm_bridge_attach_flags flags)
+{
+	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
+		return -EINVAL;
+
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
+
+	return drm_bridge_attach(encoder, next_bridge, bridge,
+				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+}
+
+/*
+ * Release resources taken by px8618_bridge_atomic_pre_enable().
+ *
+ * Invoked by px8618_bridge_atomic_post_disable() normally, or by devres after
+ * px8618_bridge_remove() in case this happens before atomic_post_disable.
+ */
+static void px8618_bridge_release_resources(void *data)
+{
+	struct px8618_bridge *px = data;
+	int ret;
+
+	px->enabled = false;
+
+	ret = gpiod_set_value_cansleep(px->reset_gpio, 1);
+	if (ret)
+		dev_err(px->dev, "Failed to assert reset GPIO: %d\n", ret);
+
+	clk_disable_unprepare(px->xin_clk);
+
+	ret = regulator_disable(px->vdd);
+	if (ret)
+		dev_err(px->dev, "Failed to disable regulator: %d\n", ret);
+}
+
+static void px8618_bridge_atomic_pre_enable(struct drm_bridge *bridge,
+					    struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int ready_asserted;
+	int ret;
+	int idx;
+
+	if (!drm_bridge_enter(bridge, &idx))
+		return;
+
+	ret = regulator_enable(px->vdd);
+	if (ret) {
+		dev_err(px->dev, "Failed to enable regulator: %d\n", ret);
+		goto err_exit;
+	}
+
+	ret = clk_prepare_enable(px->xin_clk);
+	if (ret) {
+		dev_err(px->dev, "Failed to enable xin clk: %d\n", ret);
+		goto err_disable_reg;
+	}
+
+	fsleep(3000);
+
+	ret = gpiod_direction_output(px->reset_gpio, 0);
+	if (ret) {
+		dev_err(px->dev, "Failed to de-assert reset GPIO: %d\n", ret);
+		goto err_disable_clk;
+	}
+
+	ret = readx_poll_timeout(gpiod_get_value_cansleep,
+				 px->ready_gpio, ready_asserted,
+				 ready_asserted != 0, 500, 20000);
+	if (ready_asserted < 0) {
+		dev_err(px->dev, "Failed to check for ready_gpio assertion: %d\n", ready_asserted);
+		goto err_assert_reset;
+	}
+	if (ret) {
+		dev_err(px->dev, "Waiting for ready_gpio assertion failed: %d\n", ret);
+		goto err_assert_reset;
+	}
+
+	px->enabled = true;
+
+	ret = devm_add_action_or_reset(px->dev, px8618_bridge_release_resources, px);
+	if (ret)
+		dev_err(px->dev, "Failed to register release action: %d\n", ret);
+
+	drm_bridge_exit(idx);
+	return;
+
+err_assert_reset:
+	gpiod_set_value_cansleep(px->reset_gpio, 1);
+err_disable_clk:
+	clk_disable_unprepare(px->xin_clk);
+err_disable_reg:
+	regulator_disable(px->vdd);
+err_exit:
+	drm_bridge_exit(idx);
+}
+
+static void px8618_bridge_atomic_post_disable(struct drm_bridge *bridge,
+					      struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int idx;
+
+	if (!drm_bridge_enter(bridge, &idx))
+		return;
+
+	if (px->enabled)
+		devm_release_action(px->dev, px8618_bridge_release_resources, px);
+
+	drm_bridge_exit(idx);
+}
+
+static const struct drm_bridge_funcs px8618_bridge_funcs = {
+	.attach = px8618_bridge_attach,
+	.atomic_pre_enable = px8618_bridge_atomic_pre_enable,
+	.atomic_post_disable = px8618_bridge_atomic_post_disable,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+};
+
+static int px8618_bridge_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct px8618_bridge *px;
+
+	px = devm_drm_bridge_alloc(dev, struct px8618_bridge, bridge, &px8618_bridge_funcs);
+	if (IS_ERR(px))
+		return PTR_ERR(px);
+
+	px->dev = dev;
+	i2c_set_clientdata(client, px);
+
+	px->xin_clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(px->xin_clk))
+		return dev_err_probe(dev, PTR_ERR(px->xin_clk), "Failed to get xin clock\n");
+
+	/* Don't disturb the reset, keep the continuous splash from the bootloader intact. */
+	px->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
+	if (IS_ERR(px->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->reset_gpio), "Failed to get reset GPIO\n");
+
+	px->wakeup_gpio = devm_gpiod_get(dev, "wakeup", GPIOD_OUT_LOW);
+	if (IS_ERR(px->wakeup_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->wakeup_gpio), "Failed to get wakeup GPIO\n");
+
+	px->ready_gpio = devm_gpiod_get(dev, "ready", GPIOD_IN);
+	if (IS_ERR(px->ready_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->ready_gpio), "Failed to get ready GPIO\n");
+
+	px->vdd = devm_regulator_get(dev, "vdd");
+	if (IS_ERR(px->vdd))
+		return dev_err_probe(dev, PTR_ERR(px->vdd), "Failed to get vdd regulator\n");
+
+	px->bridge.of_node = dev->of_node;
+	px->bridge.pre_enable_prev_first = true;
+
+	return devm_drm_bridge_add(dev, &px->bridge);
+}
+
+static void px8618_bridge_remove(struct i2c_client *client)
+{
+	struct px8618_bridge *px = i2c_get_clientdata(client);
+
+	drm_bridge_unplug(&px->bridge);
+}
+
+static const struct of_device_id px8618_bridge_of_ids[] = {
+	{ .compatible = "pixelworks,px8618" },
+	{ /* sentinel */ }
+};
+
+MODULE_DEVICE_TABLE(of, px8618_bridge_of_ids);
+
+static struct i2c_driver px8618_bridge_driver = {
+	.driver = {
+		.name = "pixelworks-px8618",
+		.of_match_table = px8618_bridge_of_ids,
+	},
+	.probe = px8618_bridge_probe,
+	.remove = px8618_bridge_remove,
+};
+module_i2c_driver(px8618_bridge_driver);
+
+MODULE_AUTHOR("Luca Weiss <luca.weiss@fairphone.com>");
+MODULE_DESCRIPTION("Pixelworks PX8618 bridge driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

