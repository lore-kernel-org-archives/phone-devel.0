Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854986;
	b=ICL4LFfkCehQQ2H9evemNIr2Q2lnVTs4pBDAO27nhyziPMYJFZkbdUyIVulXxo2fvBhR
	 Q4+h895xcie2dGiPHxGfEI1X3iRfigwxLF/s5n4SXinERscdwZxazHau27F8YtkM4dU3t
	 /pVP3a2P7DyDjKzS9khDHCUThMNdp9RV+eyCMec/o+nd1phHcxUPRg+Yg1RY+vSmXWiEH
	 SYKJVnLJ7VkKStmtIj8JSK+rCZ+hWkU7eRU34ow4OZJrl+k4aozzWJ3scnqZuwACy4jQU
	 p1FuspTeVFlld8ipEJSvSoFK08KICntck0myZbO9adF+kNBlZcSpxp/5i8/YZGXA9Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854986;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QPooVHjRzwP/LrK6ncNmi+I5oOkKP83AaGZ5/x7eAEg=;
	b=HPik1ccM7wc+22vmKgIRMsv2/TeUmMvPKo8acU0BsaABcfb7Nk6+txtFrGOUyv12skwY
	 kY1m//5oLfGv+DLuEwgzFC2SThK1kL8JZJYR61T2CniJAfFEJg5rP4I/hi1d5oQb46jIS
	 0gm5oiPOSWQeyb927T9RN4Dcd2/wlQTCeicoV/ldpnz/9TMQRVjocyUuHOHv4NLYQ8IAV
	 1vnr2y6QQorfDL193xKleJ7nopRSXcnnfufyHhf+vS3t6ObOUe/VsUc0bK7gDBaiTEtzd
	 nNow9hYcQerdKKwtRSciL76I8Nbs7YtZdsWIv3inph9y7s6b2rdb16n6sZg3pUv4oSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvyKRf4W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430B0606A339;
	Mon, 21 Dec 2026 12:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvyKRf4W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797854985;
	b=HEgLtAnaI/MmGgx8/kTpXuaV70cStKSKaRERWO/3D9MGzYlrIlSpaYiyGilfh1C1ndMg
	 lE7mNnmhFSLtdBI2gcKvEqOoo7J35vZZ5Vh+IkYzBe+zLCtcebzC5x6nNO0X9lLkZOgZg
	 DRa8ogn0SVKBQA5q58IB13lnQExK2j89XUuRcwlIkVlXBUmt6yVjLo18UbNN2E4LYQgbq
	 icqEOIw7eDhNFSpalbUWGf8g6xTeescBj2Tg3EWgSi6keAtE2FfZvpKNP8yXAVINZBhao
	 k51wvPQcFVeWNYpe6h+DwWzwmj7NcsLKFDMPTxA7PrETCHKX+dUoavpmSP8qUPcIqgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797854985;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QPooVHjRzwP/LrK6ncNmi+I5oOkKP83AaGZ5/x7eAEg=;
	b=c5iaTBJvzkOIhtegPlxJIp02RQEcc+EB6r5zG2AfdmBdYAXV+BVOehEgmK7RiDV603ra
	 k6ekZlJQmVhFs9VyvLinWJuY/+PX9YScyA9k8M+qkbEi/MBuOcmepsL83AMHR//pXzRVt
	 xR5BS1jCni1wsywArDmdmoNIGR3WGo5PxiDUVmRr9I5f1tJaS9qXAkuxmVRdX0JcAn+GM
	 qUn68rqOxyCAww4OwzS4zYfZ9CqfRaRSrw+M2/YsLD+6pBW2BBSuNl8H4+a08Ur/zYilL
	 wSyMAEE6UGG2wk/Dr51Ya8Up2BEbL3HsbMuaf+40ewOHm++Ae+BBMbkyhwmALUlPb5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56E041F000DB;
	Mon, 21 Dec 2026 12:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854985;
	bh=QPooVHjRzwP/LrK6ncNmi+I5oOkKP83AaGZ5/x7eAEg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gvyKRf4WxsFj5/8A3hmYKJut+tdBxCu4YB4cpP+sjar/8QjHgYFbos1A++eam3XVB
	 gjfo3LtkeYJ5eCWzfmfedJJmJh5zoXkM1L5F2jtj2g8eAYhKV6C263Ggubse5MEb7w
	 cK4oG/iBhCUBDsLQgmgKD/kzlQwDMiZHFoAfyf5isUAQl+C2BrtuXRHVxKvVKkr0OK
	 I+8icYj1W5KDE/P8bKGJs6JJbGbNzrkHF+am4Wxg6APXV+QXUKiwRXJDDsVaafRlmu
	 hLHVPO7Eski4VBCOcFyA/rfVxK7cwZ+GxM0ZqhKLsjX0Sv/ueyLxg7BJ4bX/n1uRvn
	 LKmQkKhB3Gpzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5B5756222;
	Mon, 21 Dec 2026 12:09:44 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Mon, 21 Dec 2026 15:00:11 +0300
Subject: [PATCH v4 2/2] media: i2c: imx258: Add reset-gpio support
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
Message-Id: <20261221-imx258-add-reset-gpio-patch-v4-2-9ca08107e0f5@mainlining.org>
References: <20261221-imx258-add-reset-gpio-patch-v4-0-9ca08107e0f5@mainlining.org>
In-Reply-To: <20261221-imx258-add-reset-gpio-patch-v4-0-9ca08107e0f5@mainlining.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>, linux-media@vger.kernel.org, 
 phone-devel@vger.kernel.org, Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Rudraksha Gupta <guptarud@gmail.com>, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854982; l=2379;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=QV4Q/uZ8BQP+bqDFG0HHfRsPgr5fxWo+aFVtKvhfxjQ=;
 b=VmcgMyPhtZygc86AN8ZANbAh6YtjAi0bEp+V/aIdy5rpcpKcc2ycoGyPbv/CvnVpeCOIWW7sS
 p9HPhERG2FUCZ+bmuG3gV5FYsUiisYuuRkYJITqdtrHlfUxJUSHY++S
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

reset-gpio is already documented in dt-bindings but not implemented
in the driver.

Tested-by: Rudraksha Gupta <guptarud@gmail.com>
Reviewed-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/i2c/imx258.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/imx258.c b/drivers/media/i2c/imx258.c
index 81b1e14320e7..79ebf38c9228 100644
--- a/drivers/media/i2c/imx258.c
+++ b/drivers/media/i2c/imx258.c
@@ -9,6 +9,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/unaligned.h>
+#include <linux/gpio/consumer.h>
 
 #include <media/v4l2-cci.h>
 #include <media/v4l2-ctrls.h>
@@ -681,6 +682,7 @@ struct imx258 {
 
 	struct clk *clk;
 	struct regulator_bulk_data supplies[IMX258_NUM_SUPPLIES];
+	struct gpio_desc *reset_gpio;
 };
 
 static inline struct imx258 *to_imx258(struct v4l2_subdev *_sd)
@@ -1129,10 +1131,23 @@ static int imx258_power_on(struct device *dev)
 	ret = clk_prepare_enable(imx258->clk);
 	if (ret) {
 		dev_err(dev, "failed to enable clock\n");
-		regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
+		goto err_disable_regulators;
+	}
+
+	ret = gpiod_set_value_cansleep(imx258->reset_gpio, 0);
+	if (ret) {
+		dev_err(dev, "failed to deassert reset\n");
+		goto err_disable_clk;
 	}
 	fsleep(400);
 
+	return ret;
+
+err_disable_clk:
+	clk_disable_unprepare(imx258->clk);
+err_disable_regulators:
+	regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
+
 	return ret;
 }
 
@@ -1142,6 +1157,7 @@ static int imx258_power_off(struct device *dev)
 	struct imx258 *imx258 = to_imx258(sd);
 
 	clk_disable_unprepare(imx258->clk);
+	gpiod_set_value_cansleep(imx258->reset_gpio, 1);
 	regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
 
 	return 0;
@@ -1385,6 +1401,12 @@ static int imx258_probe(struct i2c_client *client)
 		return ret;
 	}
 
+	imx258->reset_gpio = devm_gpiod_get_optional(imx258->dev, "reset",
+						     GPIOD_OUT_HIGH);
+	if (IS_ERR(imx258->reset_gpio))
+		return dev_err_probe(imx258->dev, PTR_ERR(imx258->reset_gpio),
+				     "Failed to get reset-gpios\n");
+
 	ret = imx258_get_regulators(imx258);
 	if (ret)
 		return dev_err_probe(imx258->dev, ret,

-- 
2.56.1


