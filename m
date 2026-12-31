Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704855;
	b=dPO3c9TjrBrKFIc0ScyiPf9dHc/GW8Y/xvxK4lIvzyDTwBV064xFfdjsWxGP9zHxqLHR
	 7Fuc0B+Kh5ZbxQ2BE0xpSs+8GwiGXKLNbCylBNi4F88w/nyWKlSwCIt/wHRA0kvlYHlzY
	 eCkF52aYAWC5fM8+1G+iwIn6B+Cg25nLt6X2fj7+Lmv9bhNCHN7F5w62TSW+5QcoIDOZ6
	 TF0/yagkjiECk8OobC6MgXp6kIW9pI1fnYZldZJfXMNZ/CTS61jrf20iYaovOavdPHqkr
	 awuwDpSyJSJb28MPQCBUUBXVCbNyJGFiQZI9FD56BARuHthhOr3yuJebWRzgp8VNckA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=r1sMaQI0158XPBBbUWaFljoujlqdDRi9CnStDPk5QRc=;
	b=jsjoFxeI1ycir7BkQj0C3TTJ9vtsl0UNqkzuBwxdrhr1Sl8HEeAYNdj83I6qPUyZn+Qw
	 GmG7/C40bxvzRzauIaH9pZ6GAkVZUXlPj7MrLcArHW2XEqE6Hou7JqVYg0Eb7/dmhHEe8
	 f5A5oL8HyCW8d5dZyH2bnTYMDHXIHQR08E3Ci6v96TX8xpd+c46phXdBn7q5AWoXiOnBG
	 +9n7+NuWs+rrONU3mfZtPAviHEvZ42k7iOfn4h8Huew2gRCzCax/cKmL06onFsdZKp/Gt
	 hDLybaKp+GEzbNz+D5wNB9VjEOP0etBYX3NfInwGvUeTE8W6eGTn9GV/dO0GGcz42qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=YXsZ91ju;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0C6606A6B8
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0C6606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=YXsZ91ju
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so9604038a12.3
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704853; x=1799309653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1sMaQI0158XPBBbUWaFljoujlqdDRi9CnStDPk5QRc=;
        b=YXsZ91ju51WmarVKL63hC25bHmt1ek9ySXJt7TH/BMBH49jMOVrAK4WWrMOnTUpCoa
         tdgDjE/TCMsj2RqBk9lgvXZ7DMCRjBUSaVLVcsSRzzXbjsR3qtUQXfCGd2K77rNG02mH
         4UJmjOfTOgxAa/olo6u4yM0Wblt7BgIlFHhkmyPknjv7exUuzaedP9RIhsfYAFi/8s26
         XSvqUbo2oNg8t+MdXhyPx5risO7eXrf4p64UWbxIjkeD0tnFfUOAUjC2TQfPfSnfWPf6
         ia1WNgz6B/EiWBOVYsycXXN+lZdi7QTiQAAiaebGEfolNO4KBoMrFHEPGrwGS1+X68W6
         L+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704853; x=1799309653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1sMaQI0158XPBBbUWaFljoujlqdDRi9CnStDPk5QRc=;
        b=G+guzjvTNLjUo52LmhkipgDENBoRVBe0EZ66hvYTz4ME+dT1LKDN0BKUXDNgZy5yCl
         6YOv8QStzVzdYo5j+E2TRgYQfcgarsKleh5fY4kPii8974CgD4uK80nn2IyrRIKWfNnX
         qTbsIdDJXYWZtlpkg+px0IGbDUcpUM2YYhXOSjJ25Af8PL8GaTEPdJMa1P93VsqTaLeg
         5hPyT8Er1L6s74rJzyX4iYmuBYVQnDHfvQJw+KnFpR4Z3FD5dLDPeM7SqL2t4sC94aVk
         XMBer2jTW94TDGrh+5ilCWbg9pGAOwCe0jweNMm7svoWKlJ0Gi9G71rhK73+3pfsBYwf
         bSvg==
X-Forwarded-Encrypted: i=1; AL+hErELxW4FdRaDWDED0AlK4HSGyfDnqL+fxQFjZuhGLrPwyVqSTBeVVJjsoC8UYqng8ypTCeoZwS8KntVZcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEi68aRYAFnZC7q5GS0vB96VY6g5hAVq4+4tYIcYUUDvK3dPu38
	Ac3RPeZs3Cy6J/h9CxInFMent24J8wNycgB6hXIm6uhlbbVxOSA1Wd0nLmjIWUQco7I=
X-Gm-Gg: AZFdTZe/laigjwiXffvSTBNTGe9RI9gHEIVrrn8kpPsD28oePRo4Oqn2xj2ZPqUtmUP
	Ycjy8MhMUqGYQOJRg9s/Yj8unvPRbIky6Ja+dTgeWXWk9W0mWJ4HgxKyMXN9XJQ7/tNR7RUjAsF
	3yqS7n7nlmXjkQl9lVmyd0J4W90QyeUeW7uJy03P0BcwTJbWGZNjQuSY5vDHx22mM9G1PdTDd/m
	wqOQpi43LJrJPcVmEocuH4YX7q93KjIysJtlz87niGaX5HR3bLzmoO8qkeT1SxYgAoXv2L6gxTb
	B57aNbpLMXnsuPQwp3Diiwa6sSc4MMehjl6WkLSzbZK15zMTv7ZwrNciP1pLYm4NT7j/kDub0Fc
	FBfHdnx0YjlzawYR0fT2vkggphLcgN3qD+Z0VcwJeArSrkykN+rcSeGqQiieJDYE7JuyaJ+SfCY
	soRRv5bfZeGe0m3oV339ig2XNWpgl5me09G4P1nhl8r0IpTwhRu7fNdkBxyddfJ3gPn+RUGugPy
	mhMx5Lp84iBs/T9J2Aumr9ZdYTYS78DV7Z063QMVs/dWAzzsSOG3D6iid/Eyx9xdiU/TWVPjfNr
	doE6zvhl8WJqDF+wJ7zB2jiY9gYy07Opm4YCtkCHQSjHQ88ZrsfJ4iyfEnbGe/epNM2smEp1zkt
	oOK7trtkvqatE/uNEtsw7Es9AoN7TV1Elrn9MeVo/AhgMb0wDS6GqRt+dx1z2IV7NO5nWlUMAZW
	kXAO3Sc9tTbwaA1Hbv
X-Received: by 2002:a05:6402:4598:b0:6d4:c1fc:201c with SMTP id 4fb4d7f45d1cf-6d4c1fc2387mr12148311a12.2.1798704853558;
        Thu, 31 Dec 2026 00:14:13 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:13 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:03 +0100
Subject: [PATCH v3 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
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
Message-Id: <20261231-px8618-v3-5-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=9128;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=miWAs1e3m3hDCltuYr/mrnwZmUwCJfXwKULiBQLRX4A=;
 b=c4cV65gSzl/yqsZOm3He3u8zWYmmSkDC59teLbZeYtpro4nGdwSSf1D4RKt+nIY2HJpZeNoIQ
 +AnHdt/sLaQC37tv9qr8H4+Ko1OmWAQFNkwEaY/X6HKSaNWpb2WXjs/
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
 drivers/gpu/drm/bridge/pixelworks-px8618.c | 229 +++++++++++++++++++++++++++++
 3 files changed, 238 insertions(+)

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
index 000000000000..4c750e4ebfb0
--- /dev/null
+++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
@@ -0,0 +1,229 @@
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
+	drm_bridge_add(&px->bridge);
+
+	return 0;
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
2.98.0

