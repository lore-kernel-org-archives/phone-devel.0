Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611997;
	b=QDw3LuAaV3gQWPux0EmvwAADh5K1oB0PHZ9BxFnyHwLlRy1jrDKp5uDrsMQgA4pwEP3s
	 TXf36ekGmewpMcwSjS8EEIrrSjMdXMAlUPJCHmxFCn4xfyb2M430VMDzNcukjyKzcdXOb
	 pO5Qo0UsiUhULEdG/jJNMx74qAI0Fv+nve40VIT7hljmjZ3/ciTg3ASrRhKT9bY6IZnG9
	 m1X7vsjmqTN0jYOKV6zjj407kVC9YiKpOLb9m+RCwjLsE689EjaVs90p59V5v5GeEhOnd
	 EsSNlZDJuRvXZ1fmamcye/0RSQSBduCAYLNs78dWP3mG4or5OZ3kwQjXHZ96an4yQJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1G8fpLDFX8ICrcMJUhjkDHj13rUECj10MKzs+4EzMzM=;
	b=yw4mfZygqVe/GPOmo+Z9/Sl/iUa4XeAaTi2xoo2ZRYn6mTPPWod3JG8C1ZFm+ui0IzbE
	 fdmmOpY034MchvfBnKk6/ZYzGLha90Ds9oCArdOl2R7acG4e7aGrqQPh9s7DpmGSsNSXz
	 v0Hc4fUv+WYaon9W8TX8EbIrwbtvd8rjYgk0Mkrd8apgsOve+4SSvn77WKGgUtg4hXBhC
	 mGKqwry32eUaud2kQIvweKRBtpMs7CMrprwps/Ytch4CNsC563IljFREO4/2jflSg/3tH
	 3+38x+nLiMBTVfFxrgcyI9FaHbsbX4MahlezcJa7MIroowDsDCv5zdMgmfuCDNAHN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=kxkahKtU;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F5960A2617
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F5960A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=kxkahKtU
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559930c761so304662066b.2
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611995; x=1798216795; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1G8fpLDFX8ICrcMJUhjkDHj13rUECj10MKzs+4EzMzM=;
        b=kxkahKtUPyK+khB8HZIfU4aiysv1SL8aqP+j6YVplPz5MjnuKtTAKIbyeZHwZL7LIF
         AJiJsFioaGwYYOIN3Qcnr3nWP2bdJj0VBPQEI9SxUQ7NbxXA75TwqZlCpMDWp7tcR1x6
         c8ZkWz7b6LTALNw8AAhbN6BKZ+lA1w6Z1aYMHC62JXoucvNNKDL1D7/J+kyjaRksqrH9
         xY7E+L9pNNPWMi1x8GLsG074xyCU5t8gHgMA/orLHVm0HqZAkPJyCRr7jL03AOEYOsTS
         bwAFYqMHQWkCUpXBgzAr0ttogMBqePktmPpZM943onb2jIpHAsDpXkL0DjJJhxve+JpT
         kBGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611995; x=1798216795;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1G8fpLDFX8ICrcMJUhjkDHj13rUECj10MKzs+4EzMzM=;
        b=ApD8FIXEQwNvQG0Zpf9VDC1U1SXbr+CSbM1IIi+OAfdQiLjD2ZhpFe7xgfc7syIWHM
         nHlHeg+CImXuJ9H82A0KVgJKNNyPpgKUf9i+H1VxCr/JyImPhX1nop+2nk90jw1ChTPi
         4peEtlBEOeo2Gvi/jocrbpXymFj995ajq4dfqSoAfi/AlKL73C7pjje5sXRST7inscwk
         YHw4bSSqojkzJgr5KKacqXM7u7EPVvWhA7FfUIPRdQocmHDWHTBw4l2Ai/NrOgAHkmnQ
         GoHygK6V9vQYh5Ou0q4ETVGeNx9iNGnWq19T6xDtbK9bbnH/oDdT750WOr4PReonDSGp
         wgBw==
X-Forwarded-Encrypted: i=1; AL+hErGXoZ9ShqEBtRRWOEPsE9dI1ozifwyY3WZnkssTMFtCWt/79fJnW/6E2GWel8Wt+vGlR58u2JM26CwEuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDrsZdohHpWa7+c2NLqnNuFwIorCzA1r7R5vT3ti684R/j7ymZ
	5QWMfnZ9YCReF/MZk0BOWOESCH8LxVzcBfUYHCA9rcz1C0Cspc8lvjGh8uPxT5BlCKA=
X-Gm-Gg: AZFdTZekJpNeYEUIlLsbOAXTHVFzDJZ6BJkJBSfWS47RRzBO3J9DliMH6l/wUfSB6Mu
	WMH6hUyP9J9w0HBp6J0CV/3h5IQNGHapdlkuClKeDp/YESq1EBEu1sAOUhFfyOm0kJUla6v7DyR
	JrDOJCbnKvhGdFbei+u/6vr8D5eNqpE+duk6gFSG0jJaAay7icEVyJMJyFOwJQp1WK8QUm5jIkF
	bDNrJR2Ciwd4VVoMUpFRZl47RXE+amzQOh1DjyDunYnHLLzBYxbO61XCiNRt/XW6nQGsfcd5mt9
	MzEz7Y1/OSX28E8mGpd5f829FDU4WK5mKjtko6RnsaTQvdhV6knQJSe2JQef0oMgYNNYSp/hgiY
	kClhPSOgPr20Jd00Jgn0ebSA9x++r1OH5K+ae8VdUSLcT2Q6EGubLXZKqGCDm1TQvtqYBMOQz+0
	lx8S6M4xcjAZH6+J4Y7HXRzH54x/9actX2BL57Nejt48UD4urW/Sq9jPVpZj7vGcY3GfxdFDRzW
	kwuq/ELptgxNjO0bGHY+JblT/iINFJAArMHbNyuJBdyDSD0JXax5/x1x8fWU6C14bZIMQl7Vp7g
	qwpe541bK4UeczMX1gFOlb1YAqmISKj0mnx6rEpqbRsLDA8n/Dy+V2xTFZyq6Ah3R2V2EWKcfRT
	YKwLu5d3jdtPBHPKPy16Fos2UM4Gf
X-Received: by 2002:a17:906:d550:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c56a307d6afmr467043566b.0.1797611995091;
        Fri, 18 Dec 2026 08:39:55 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:54 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:43 +0100
Subject: [PATCH 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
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
Message-Id: <20261218-px8618-v1-5-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=7580;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=ZFnu/pZ1bTedrI1WbKUvVqYsCCtw+bPmDwBZBDtGh7o=;
 b=n315ixPxWBtGuvlaZtyDHKnn0IFweWBMu/WX7K0mdgEHuLoWE6oarmJa8fG+eqYFFM4uk8r7a
 Bcfyh37IXLyA/BJ1crZ3FZyD97gYsvR7eXIe9yb2Q1J0FvSYXoq6YQK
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
 drivers/gpu/drm/bridge/Kconfig             |   8 ++
 drivers/gpu/drm/bridge/Makefile            |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c | 163 +++++++++++++++++++++++++++++
 3 files changed, 172 insertions(+)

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
index 000000000000..eaed9daf2416
--- /dev/null
+++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
@@ -0,0 +1,163 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
+ */
+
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
+#include <drm/drm_of.h>
+
+struct px8618_bridge {
+	struct drm_bridge bridge;
+	struct device *dev;
+	struct gpio_desc *reset_gpio;
+	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
+	struct gpio_desc *ready_gpio;
+	struct regulator *vdd;
+	struct clk *xin_clk;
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
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+
+	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
+		return -EINVAL;
+
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_get_bridge_by_endpoint(px->dev->of_node, 1, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
+
+	return drm_bridge_attach(encoder, next_bridge, bridge,
+				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+}
+
+static void px8618_bridge_atomic_pre_enable(struct drm_bridge *bridge,
+					    struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int ready_asserted;
+	int ret;
+
+	ret = regulator_enable(px->vdd);
+	if (ret)
+		dev_err(px->dev, "Failed to enable regulator: %d\n", ret);
+
+	ret = clk_prepare_enable(px->xin_clk);
+	if (ret)
+		dev_err(px->dev, "Failed to enable xin clk: %d\n", ret);
+
+	fsleep(3000);
+
+	ret = gpiod_direction_output(px->reset_gpio, 0);
+	if (ret)
+		dev_err(px->dev, "Failed to de-assert reset GPIO: %d\n", ret);
+
+	ret = readx_poll_timeout(gpiod_get_value_cansleep,
+				 px->ready_gpio, ready_asserted,
+				 ready_asserted > 0, 500, 20000);
+	if (ret)
+		dev_err(px->dev, "Waiting for ready_gpio assertion failed: %d\n", ret);
+}
+
+static void px8618_bridge_atomic_post_disable(struct drm_bridge *bridge,
+					      struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int ret;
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
+static const struct drm_bridge_funcs px8618_bridge_funcs = {
+	.attach = px8618_bridge_attach,
+	.atomic_pre_enable = px8618_bridge_atomic_pre_enable,
+	.atomic_post_disable = px8618_bridge_atomic_post_disable,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+};
+
+static int px8618_bridge_probe(struct i2c_client *i2c)
+{
+	struct device *dev = &i2c->dev;
+	struct px8618_bridge *px;
+
+	px = devm_drm_bridge_alloc(dev, struct px8618_bridge, bridge, &px8618_bridge_funcs);
+	if (IS_ERR(px))
+		return PTR_ERR(px);
+
+	px->dev = dev;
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
+};
+module_i2c_driver(px8618_bridge_driver);
+
+MODULE_AUTHOR("Luca Weiss <luca.weiss@fairphone.com>");
+MODULE_DESCRIPTION("Pixelworks PX8618 bridge driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

